open Yaml.Stream

let starts_with = String.starts_with

open Utils
open Base
open Ast
open Output.Let_syntax

(*
This module will parse YAML content and produce YAML AST with position information.

We are parsing the following grammar:
  stream ::= STREAM-START document* STREAM-END
  document ::= DOCUMENT-START node DOCUMENT-END
  node ::= ALIAS | SCALAR | sequence | mapping
  sequence ::= SEQUENCE-START node* SEQUENCE-END
  mapping ::= MAPPING-START (node node)* MAPPING-END

Cf https://ocaml.org/p/yaml/3.2.0/doc/Yaml/Stream/Event/index.html
*)

(* Better error message *)
let message_traduction =
  [ ( "error calling parser: mapping values are not allowed in this context"
    , ("impossible de déclarer un objet à cet endroit", []) )
  ; ( "error calling parser: did not find expected ',' or ']'"
    , ( "le tableau n'est pas fermé"
      , ["il manque  `]` pour le fermer, ou `,` pour ajouter un élément"] ) )
  ; ( "error calling parser: did not find expected ',' or '}'"
    , ( "l'objet n'est pas fermé"
      , ["il manque  `}` pour le fermer, ou `,` pour ajouter un élément"] ) )
  ; ( "error calling parser: found unexpected end of stream character"
    , ( "fin de fichier inattendue (il manque un caractère)"
      , ["Par exemple, `\"`, `\'`, ou `]`"] ) )
  ; ( "error calling parser: found unexpected ':'"
    , ("caractère `:` non valide à cet endroit", []) ) ]

let make_scalar (scalar : Yaml.scalar) =
  Ast.{value= scalar.value; style= scalar.style}

let print_token =
  let open Event in
  function
  | Alias _ ->
      "Alias"
  | Scalar _ ->
      "Scalar"
  | Stream_start _ ->
      "Stream_start"
  | Document_start _ ->
      "Document_start"
  | Document_end _ ->
      "Document_end"
  | Mapping_start _ ->
      "Mapping_start"
  | Mapping_end ->
      "Mapping_end"
  | Stream_end ->
      "Stream_end"
  | Sequence_start _ ->
      "Sequence_start"
  | Sequence_end ->
      "Sequence_end"
  | Nothing ->
      "Nothing"

(** [byte_index_of_char_index content target] returns the byte index of
    the character at the given [target] code point index in the [content] UTF-8
    string.

    @example [byte_index_of_char_index "éa" 1] returns 2, because the character
    at code point index 1 is 'a', which starts at byte index 2 in the UTF-8
    encoding of "éa". *)
let byte_index_of_char_index content target =
  let byte_index = ref 0 in
  let content_utf8 = String.Utf8.of_string content in
  for _i = 0 to target - 1 do
    let decoded = String.Utf8.get content_utf8 ~byte_pos:!byte_index in
    byte_index := !byte_index + Uchar.Utf8.byte_length decoded
  done ;
  !byte_index

let parse (filename : File.t) (content : string) : yaml Output.t =
  let pos_from_mark Event.{start_mark; end_mark} =
    Pos.
      { file= filename
      ; start_pos=
          Pos.Point.
            { index= byte_index_of_char_index content start_mark.index
            ; line= start_mark.line + 1
            ; column= start_mark.column + 1 }
      ; end_pos=
          Pos.Point.
            { index= byte_index_of_char_index content (end_mark.index - 1)
            ; line= end_mark.line
            ; column= end_mark.column } }
  in
  let transform_error ?(pos = Pos.beginning_of_file filename) result =
    match result with
    | Ok result ->
        Output.return result
    | Error (`Msg err) ->
        let message, hints =
          List.find_map message_traduction ~f:(fun (prefix, value) ->
              if starts_with ~prefix err then Some value else None )
          |> Option.value ~default:(err, [])
        in
        Output.fatal_error message ~pos ~kind:`Yaml ~code:Err.Code.Yaml_parsing
          ~primary_label:message ~hints
  in
  let* parser = Yaml.Stream.parser content |> transform_error in
  let* first_token = Yaml.Stream.do_parse parser |> transform_error in
  let current_token = ref first_token in
  let prev_scalar_pos = ref Pos.dummy in
  (* Create an error message based on the position of the last parsed token *)
  let fatal_error_from_current_token (code, message) =
    let _, mark = !current_token in
    Output.fatal_error ~pos:(pos_from_mark mark) ~kind:`Yaml message ~code
  in
  let unexpected_token_error token expected =
    fatal_error_from_current_token
    @@ Err.yaml_unexpected_token ~actual:(print_token token) ~expected
  in
  (* Advance to the next token *)
  let next () =
    let* token =
      Yaml.Stream.do_parse parser
      |> transform_error ~pos:(pos_from_mark (snd !current_token))
    in
    current_token := token ;
    Output.return token
  in
  let rec parse_stream () =
    let stream_start, _ = !current_token in
    match stream_start with
    | Event.Stream_start _ -> (
        let* result = parse_document () in
        let* stream_end, _ = next () in
        match stream_end with
        | Event.Stream_end ->
            Output.return result
        | token ->
            unexpected_token_error token "the end of stream" )
    | _ ->
        fatal_error_from_current_token Err.no_rules
  and parse_document () =
    let* document_start, _ = next () in
    match document_start with
    | Event.Document_start _ -> (
        let* _ = next () in
        let* result = parse_node () in
        let* document_end, _ = next () in
        match document_end with
        | Event.Document_end _ ->
            Output.return result
        | token ->
            unexpected_token_error token "the end of file" )
    | _ ->
        fatal_error_from_current_token Err.no_rules
  and parse_node () =
    let event, pos = !current_token in
    match event with
    | Event.Scalar scalar ->
        let pos = pos_from_mark pos in
        prev_scalar_pos := pos ;
        Output.return (Mark.mk_pos ~pos (`Scalar (make_scalar scalar)))
    | Event.Sequence_start {style; _} ->
        parse_sequence ~start_pos:(pos_from_mark pos) ~style []
    | Event.Mapping_start _ ->
        parse_mapping []
    | Event.Alias _ ->
        fatal_error_from_current_token Err.yaml_alias_not_supported
    | Event.Nothing ->
        fatal_error_from_current_token Err.yaml_empty_file
    | _ ->
        failwith "Internal error"
  and parse_sequence ~start_pos ~style (seq : sequence) =
    let* event, pos = next () in
    match event with
    | Event.Sequence_end ->
        let pos =
          let end_pos =
            match style with
            | `Flow ->
                pos_from_mark pos
            | _ ->
                !prev_scalar_pos
          in
          Pos.merge start_pos end_pos
        in
        Output.return (Mark.mk_pos ~pos (`A (List.rev seq)))
    | _ ->
        let* node = parse_node () in
        parse_sequence ~start_pos ~style (node :: seq)
  and parse_mapping ?start_pos (mapping : mapping) =
    let* event, pos = next () in
    let start_pos =
      match start_pos with Some pos -> pos | None -> pos_from_mark pos
    in
    match event with
    | Event.Mapping_end ->
        let pos =
          let end_pos = !prev_scalar_pos in
          Pos.merge start_pos end_pos
        in
        Output.return (Mark.mk_pos ~pos (`O (List.rev mapping)))
    | _ ->
        let* key = parse_key () in
        let* _ = next () in
        let* value = parse_node () in
        parse_mapping ~start_pos ((key, value) :: mapping)
  and parse_key () =
    let event, pos = !current_token in
    match event with
    | Event.Scalar scalar ->
        let pos = pos_from_mark pos in
        prev_scalar_pos := pos ;
        Output.return (Mark.mk_pos ~pos (make_scalar scalar))
    | token ->
        unexpected_token_error token "une chaine de caractères"
  in
  parse_stream ()
