open Sedlexing
open Base
open Tokens
open Utils
open Utils.Output

type lexing_context = Reference | Expression [@@deriving show]

let code_buffer : Buffer.t option ref = ref None
(*
let start_pos : (Lexing.position * Lexing.position) ref =
  ref (Lexing.dummy_pos, Lexing.dummy_pos) *)

(* Spaces *)
let space_plus = [%sedlex.regexp? Plus white_space]

let eol = [%sedlex.regexp? Opt '\r', '\n']

let hspace = [%sedlex.regexp? Sub (white_space, Chars "\n\r")]

(* Chars *)
let digit = [%sedlex.regexp? '0' .. '9']

let letter = [%sedlex.regexp? 'a' .. 'z' | 'A' .. 'Z' | 0x00C0 .. 0x017F]

(* a ,°$%²_\ *)

let symbol = [%sedlex.regexp? Utf8 (Chars ",°$%²_\"«»'" | Chars "€")]

let char = [%sedlex.regexp? letter | symbol | digit]

let any_char = [%sedlex.regexp? Utf8 (char | Chars "+-#.,")]

(* Number *)
let number =
  [%sedlex.regexp? ('0' | '1' .. '9', Star digit), Opt ('.', Plus digit)]

let unit_symbol =
  [%sedlex.regexp? Utf8 ('$' | sc (* Currencies *) | Chars "°%")]

let unit_identifier =
  [%sedlex.regexp? letter, Star any_char, Star (hspace, char, Star any_char)]

let with_unit =
  [%sedlex.regexp?
    ( Opt hspace
    , (unit_symbol | '/', unit_identifier | unit_identifier)
    , Star (Opt hspace, Chars "./", unit_identifier) )]

let number_with_unit = [%sedlex.regexp? number, with_unit]

let scientific = [%sedlex.regexp? '1' .. '9', Chars "eE", Opt '-', Plus digit]

let scientific_with_unit = [%sedlex.regexp? scientific, with_unit]

let underscore =
  [%sedlex.regexp? '1' .. '9', Rep (digit, 0 .. 2), Plus ('_', Rep (digit, 3))]

let underscore_with_unit = [%sedlex.regexp? underscore, with_unit]

(* RuleName *)
let rule_name =
  [%sedlex.regexp? letter, Star any_char, Star (hspace, char, Star any_char)]

let string = [%sedlex.regexp? '"', Star any, '"']

let symbol = [%sedlex.regexp? '\'', Star any, '\'']

let date =
  [%sedlex.regexp?
    Opt (Rep (digit, 2), '/'), Rep (digit, 2), '/', Rep (digit, 4)]

exception Invalid_token of string

let split_number_unit ?(underscore = false) lexeme =
  let number_part =
    lexeme |> String.to_list
    |> List.take_while ~f:(fun c ->
        Char.is_digit c || Char.equal c '.' || (underscore && Char.equal c '_') )
    |> String.of_list
  in
  let unit_part =
    let with_space = String.drop_prefix lexeme (String.length number_part) in
    if String.is_prefix with_space ~prefix:" " then
      String.drop_prefix with_space 1
    else with_space
  in
  (number_part, unit_part)

let update_acc (lexbuf : lexbuf) : unit =
  let _ = Utf8.lexeme lexbuf in
  ()

(* match !code_buffer with
  | None -> failwith "Lexer update outside of a lexing context"
  | Some buf -> Buffer.add_string buf (Utf8.lexeme lexbuf) *)

(** [lex_one lexbuf] tokenizes the input [lexbuf] and returns the next token.
    This function recursively processes the input stream, skipping whitespace
    and recognizing patterns for numbers, strings, operators, keywords, dates,
    and rule names.

    @param lexbuf The lexing buffer to tokenize
    @return The next token in the input stream
    @raise Invalid_token if an unrecognized or malformed token is encountered *)
let rec lex_one (lexbuf : lexbuf) : Tokens.t Mark.pos =
  let with_pos token =
    let start_pos, end_pos = Sedlexing.lexing_positions lexbuf in
    (* Asserts it has a valid filename. *)
    let file = File.of_string_exn start_pos.pos_fname in
    let pos =
      Pos.
        { file
        ; start_pos= Pos.Point.of_position start_pos
        ; end_pos= Pos.Point.of_position end_pos }
    in
    Mark.mk_pos ~pos token
  in
  match%sedlex lexbuf with
  | space_plus ->
      update_acc lexbuf ; lex_one lexbuf
  | "+" ->
      update_acc lexbuf ; with_pos ADD
  | "-" ->
      update_acc lexbuf ; with_pos SUB
  | "*" ->
      update_acc lexbuf ; with_pos MUL
  | "/" ->
      update_acc lexbuf ; with_pos DIV
  | "//" ->
      update_acc lexbuf ; with_pos FLOORDIV
  | "/%" ->
      update_acc lexbuf ; with_pos MOD
  | "**" ->
      update_acc lexbuf ; with_pos POW
  | ">" ->
      update_acc lexbuf ; with_pos GT
  | "<" ->
      update_acc lexbuf ; with_pos LT
  | ">=" ->
      update_acc lexbuf ; with_pos GTE
  | "<=" ->
      update_acc lexbuf ; with_pos LTE
  | "=" ->
      update_acc lexbuf ; with_pos EQ
  | "!=" ->
      update_acc lexbuf ; with_pos NEQ
  | "(" ->
      update_acc lexbuf ; with_pos LPAREN
  | ")" ->
      update_acc lexbuf ; with_pos RPAREN
  | " . " ->
      update_acc lexbuf ; with_pos DOT
  | "oui" ->
      update_acc lexbuf ; with_pos (BOOLEAN true)
  | "non" ->
      update_acc lexbuf ; with_pos (BOOLEAN false)
  | date -> (
      update_acc lexbuf ;
      lexbuf |> Utf8.lexeme |> String.split ~on:'/'
      |> function
      | [mm; yyyy] ->
          with_pos (DATE_LITERAL (`Month (Int.of_string mm, Int.of_string yyyy)))
      | [dd; mm; yyyy] ->
          with_pos
            (DATE_LITERAL
               (`Day (Int.of_string dd, Int.of_string mm, Int.of_string yyyy))
            )
      | _ ->
          raise (Invalid_token "Invalid date Stdlib.Format") )
  | scientific ->
      update_acc lexbuf ;
      let lexeme = lexbuf |> Utf8.lexeme in
      let number, exp =
        String.lsplit2 lexeme ~on:'E'
        |> Option.value_or_thunk ~default:(fun () ->
            String.lsplit2_exn lexeme ~on:'e' )
      in
      let (neg, exp) : bool * string =
        if String.is_prefix exp ~prefix:"-" then (true, String.drop_prefix exp 1)
        else (false, exp)
      in
      let number = number |> Float.of_string in
      let exp = exp |> Float.of_string in
      let number =
        if neg then number /. (10. **. exp) else number *. (10. **. exp)
      in
      with_pos (NUMBER (number, None))
  | scientific_with_unit ->
      update_acc lexbuf ;
      let lexeme = lexbuf |> Utf8.lexeme in
      let number, rest =
        String.lsplit2 lexeme ~on:'E'
        |> Option.value_or_thunk ~default:(fun () ->
            String.lsplit2_exn lexeme ~on:'e' )
      in
      let (neg, rest) : bool * string =
        if String.is_prefix rest ~prefix:"-" then
          (true, String.drop_prefix rest 1)
        else (false, rest)
      in
      let exp, unit = split_number_unit rest in
      let number = number |> Float.of_string in
      let exp = exp |> Float.of_string in
      let number =
        if neg then number /. (10. **. exp) else number *. (10. **. exp)
      in
      with_pos (NUMBER (number, Some unit))
  | underscore ->
      update_acc lexbuf ;
      let lexeme = lexbuf |> Utf8.lexeme in
      let number =
        String.split lexeme ~on:'_' |> String.concat |> Float.of_string
      in
      with_pos (NUMBER (number, None))
  | underscore_with_unit ->
      update_acc lexbuf ;
      let lexeme = lexbuf |> Utf8.lexeme in
      let number, unit = split_number_unit ~underscore:true lexeme in
      let number =
        String.split number ~on:'_' |> String.concat |> Float.of_string
      in
      with_pos (NUMBER (number, Some unit))
  | number_with_unit ->
      update_acc lexbuf ;
      let str = Utf8.lexeme lexbuf in
      let number_part, unit_part = split_number_unit str in
      let number = Float.of_string number_part in
      with_pos (NUMBER (number, Some unit_part))
  | number ->
      update_acc lexbuf ;
      let number = lexbuf |> Utf8.lexeme |> Float.of_string in
      with_pos (NUMBER (number, None))
  | string ->
      update_acc lexbuf ;
      let str =
        String.drop_suffix (String.drop_prefix (Utf8.lexeme lexbuf) 1) 1
      in
      with_pos (STRING str)
  | symbol ->
      update_acc lexbuf ;
      let str =
        String.drop_suffix (String.drop_prefix (Utf8.lexeme lexbuf) 1) 1
      in
      with_pos (SYMBOL str)
  | rule_name ->
      update_acc lexbuf ;
      with_pos (RULE_NAME (Utf8.lexeme lexbuf))
  | eof ->
      update_acc lexbuf ; with_pos EOF
  | _ ->
      raise (Invalid_token (Utf8.lexeme lexbuf))

let lex (source : string Mark.pos) : Tokens.t Mark.pos list Output.t =
  let publicodes = Mark.remove source in
  let pos = Mark.pos source in
  let lexbuf = Utf8.from_string publicodes in
  let point = Pos.Point.to_position ~file:pos.file pos.start_pos in
  Sedlexing.set_position lexbuf point ;
  Sedlexing.set_filename lexbuf point.pos_fname ;
  let rec lex_loop acc =
    try
      let token = lex_one lexbuf in
      match Mark.remove token with
      | EOF ->
          return (List.rev (token :: acc))
      | _ ->
          lex_loop (token :: acc)
    with Invalid_token _ ->
      let token_pos =
        let start_pos, end_pos = Sedlexing.lexing_positions lexbuf in
        Pos.
          { file= pos.file
          ; start_pos= Pos.Point.of_position start_pos
          ; end_pos= Pos.Point.of_position end_pos }
      in
      let code, message = Err.expr_lex_invalid_expression in
      fatal_error ~pos:token_pos ~kind:`Lex ~code message
  in
  lex_loop []
