open! Base
open Base
open Sedlexing
open Tokens
open Utils.Output
open Lexer
open Utils

let lexstr str =
  let lexbuf = str |> Utf8.from_string in
  let filename = File.std |> File.to_intern in
  (* Must have a valid filename. *)
  Sedlexing.set_filename lexbuf filename ;
  lex_one lexbuf

let%test_unit "Lex '+'" = [%test_eq: Tokens.t] ADD (Mark.remove (lexstr "+"))

let%test_unit "Lex '>='" = [%test_eq: Tokens.t] GTE (Mark.remove (lexstr ">="))

let%test_unit "Lex ' . '" =
  [%test_eq: Tokens.t] DOT (Mark.remove (lexstr " . "))

let%test_unit "Lex Date" =
  [%test_eq: Tokens.t]
    (DATE_LITERAL (`Day (31, 12, 2024)))
    (Mark.remove (lexstr "31/12/2024")) ;
  [%test_eq: Tokens.t]
    (DATE_LITERAL (`Month (12, 1998)))
    (Mark.remove (lexstr "12/1998"))

let%test_unit "Lex Number" =
  [%test_eq: Tokens.t] (NUMBER (1239., None)) (Mark.remove (lexstr "1239")) ;
  [%test_eq: Tokens.t] (NUMBER (12.098, None)) (Mark.remove (lexstr "12.098")) ;
  [%test_eq: Tokens.t] (NUMBER (12.8, Some "€")) (Mark.remove (lexstr "12.80€")) ;
  [%test_eq: Tokens.t] (NUMBER (42., Some "£")) (Mark.remove (lexstr "42 £")) ;
  [%test_eq: Tokens.t] (NUMBER (0.4, Some "%")) (Mark.remove (lexstr "0.4%")) ;
  [%test_eq: Tokens.t]
    (NUMBER (42., Some "% /an"))
    (Mark.remove (lexstr "42 % /an")) ;
  [%test_eq: Tokens.t]
    (NUMBER (312., Some "€/an"))
    (Mark.remove (lexstr "312 €/an")) ;
  [%test_eq: Tokens.t]
    (NUMBER (1., Some "$ /employé /mois"))
    (Mark.remove (lexstr "1 $ /employé /mois")) ;
  [%test_eq: Tokens.t] (NUMBER (10., Some "%")) (Mark.remove (lexstr "10 %")) ;
  [%test_eq: Tokens.t]
    (NUMBER (42., Some "kW.h/an.personne"))
    (Mark.remove (lexstr "42 kW.h/an.personne")) ;
  [%test_eq: Tokens.t] (NUMBER (2., None)) (Mark.remove (lexstr "2E0")) ;
  [%test_eq: Tokens.t] (NUMBER (300., None)) (Mark.remove (lexstr "3e2")) ;
  [%test_eq: Tokens.t] (NUMBER (0.2, None)) (Mark.remove (lexstr "2E-1")) ;
  [%test_eq: Tokens.t] (NUMBER (0.002, None)) (Mark.remove (lexstr "2e-3")) ;
  [%test_eq: Tokens.t] (NUMBER (1200., None)) (Mark.remove (lexstr "12e2")) ;
  [%test_eq: Tokens.t] (NUMBER (120., None)) (Mark.remove (lexstr "1.2e2")) ;
  [%test_eq: Tokens.t]
    (NUMBER (50000000000., None))
    (Mark.remove (lexstr "5e10")) ;
  [%test_eq: Tokens.t]
    (NUMBER (2., Some "€/an"))
    (Mark.remove (lexstr "2E0 €/an")) ;
  [%test_eq: Tokens.t]
    (NUMBER (300., Some "€/an"))
    (Mark.remove (lexstr "3E2 €/an")) ;
  [%test_eq: Tokens.t]
    (NUMBER (0.03, Some "€/an"))
    (Mark.remove (lexstr "3E-2 €/an")) ;
  [%test_eq: Tokens.t] (NUMBER (2000., None)) (Mark.remove (lexstr "2_000")) ;
  [%test_eq: Tokens.t] (NUMBER (23000., None)) (Mark.remove (lexstr "23_000")) ;
  [%test_eq: Tokens.t] (NUMBER (234000., None)) (Mark.remove (lexstr "234_000")) ;
  [%test_eq: Tokens.t]
    (NUMBER (1234567., None))
    (Mark.remove (lexstr "1_234_567")) ;
  [%test_eq: Tokens.t]
    (NUMBER (2000., Some "€/an"))
    (Mark.remove (lexstr "2_000 €/an")) ;
  [%test_eq: Tokens.t]
    (NUMBER (1234567., Some "€/an"))
    (Mark.remove (lexstr "1_234_567 €/an")) ;
  [%test_eq: Tokens.t]
    (NUMBER (123.456789, Some "€/an"))
    (Mark.remove (lexstr "123.456_789 €/an")) ;
  [%test_eq: Tokens.t]
    (NUMBER (1234000., Some "€/an"))
    (Mark.remove (lexstr "1_234E3 €/an")) ;
  [%test_eq: Tokens.t]
    (NUMBER (1234200., Some "€/an"))
    (Mark.remove (lexstr "1_234.2E3 €/an")) ;
  [%test_eq: Tokens.t] (NUMBER (100., Some "E3")) (Mark.remove (lexstr "1E2E3"))

let%test_unit "Lex string" =
  [%test_eq: Tokens.t] (STRING {|abc|}) (Mark.remove (lexstr {|"abc"|})) ;
  [%test_eq: Tokens.t] (STRING {|1239|}) (Mark.remove (lexstr {|"1239"|})) ;
  [%test_eq: Tokens.t] (STRING {|abc|}) (Mark.remove (lexstr {|'abc'|})) ;
  [%test_eq: Tokens.t] (STRING {|1239|}) (Mark.remove (lexstr {|'1239'|})) ;
  [%test_eq: Tokens.t] (STRING {|12'39|}) (Mark.remove (lexstr {|'12''39'|})) ;
  [%test_eq: Tokens.t] (STRING {|12"39|}) (Mark.remove (lexstr {|"12\"39"|}))

let%test_unit "Lex Rule Name" =
  [%test_eq: Tokens.t] (RULE_NAME "rule_name")
    (Mark.remove (lexstr "rule_name")) ;
  [%test_eq: Tokens.t] (RULE_NAME "rule name")
    (Mark.remove (lexstr "rule name")) ;
  [%test_eq: Tokens.t] (RULE_NAME "rule « '$n+ame 12 mo#éè °")
    (Mark.remove (lexstr "rule « '$n+ame 12 mo#éè °")) ;
  [%test_eq: Tokens.t] (RULE_NAME "rule oui da")
    (Mark.remove (lexstr "rule oui da"))

let%test_unit "Lex Boolean" =
  [%test_eq: Tokens.t] (BOOLEAN true) (Mark.remove (lexstr "oui")) ;
  [%test_eq: Tokens.t] (BOOLEAN false) (Mark.remove (lexstr "non"))

let%test_unit "Lex EOF" = [%test_eq: Tokens.t] EOF (Mark.remove (lexstr ""))

let%test_unit "Lex Expressions" =
  let tokens =
    lex (Mark.mk_pos ~pos:Pos.dummy "12 € + 4.5€ * 10 % / règle") |> to_exn
  in
  [%test_eq: Tokens.t list]
    (List.map ~f:Mark.remove tokens)
    [ NUMBER (12., Some "€")
    ; ADD
    ; NUMBER (4.5, Some "€")
    ; MUL
    ; NUMBER (10., Some "%")
    ; DIV
    ; RULE_NAME "règle"
    ; EOF ]

let%test_unit "Lex Expressions with" =
  let tokens =
    lex (Mark.mk_pos ~pos:Pos.dummy "12 . az . mo / oui") |> to_exn
  in
  [%test_eq: Tokens.t list]
    (List.map ~f:Mark.remove tokens)
    [ NUMBER (12., None)
    ; DOT
    ; RULE_NAME "az"
    ; DOT
    ; RULE_NAME "mo"
    ; DIV
    ; BOOLEAN true
    ; EOF ]

let%test_unit "Lex Expressions division and remainder" =
  let tokens = lex (Mark.mk_pos ~pos:Pos.dummy "12 // 2 + 7 /% 2") |> to_exn in
  [%test_eq: Tokens.t list]
    (List.map ~f:Mark.remove tokens)
    [ NUMBER (12., None)
    ; FLOORDIV
    ; NUMBER (2., None)
    ; ADD
    ; NUMBER (7., None)
    ; MOD
    ; NUMBER (2., None)
    ; EOF ]

let%test_unit "Lex Expressions with texts" =
  let tokens input = lex (Mark.mk_pos ~pos:Pos.dummy input) |> to_exn in
  [%test_eq: Tokens.t list]
    (List.map ~f:Mark.remove (tokens {|10 + "foo" + "bar"|}))
    [NUMBER (10., None); ADD; STRING {|foo|}; ADD; STRING {|bar|}; EOF] ;
  [%test_eq: Tokens.t list]
    (List.map ~f:Mark.remove (tokens {|10 + 'foo' + 'bar'|}))
    [NUMBER (10., None); ADD; STRING {|foo|}; ADD; STRING {|bar|}; EOF] ;
  [%test_eq: Tokens.t list]
    (List.map ~f:Mark.remove (tokens {|10 + "foo\" + \"bar"|}))
    [NUMBER (10., None); ADD; STRING {|foo" + "bar|}; EOF] ;
  [%test_eq: Tokens.t list]
    (List.map ~f:Mark.remove (tokens {|10 + 'foo'' + ''bar'|}))
    [NUMBER (10., None); ADD; STRING {|foo' + 'bar|}; EOF] ;
  [%test_eq: Tokens.t list]
    (List.map ~f:Mark.remove (tokens {|foo ' bar|}))
    [RULE_NAME {|foo ' bar|}; EOF] ;
  [%test_eq: Tokens.t list]
    (List.map ~f:Mark.remove (tokens {|foo " bar|}))
    [RULE_NAME {|foo " bar|}; EOF] ;
  [%test_eq: Tokens.t list]
    (List.map ~f:Mark.remove (tokens {|"foo \" bar"|}))
    [STRING {|foo " bar|}; EOF] ;
  [%test_eq: Tokens.t list]
    (List.map ~f:Mark.remove (tokens {|'foo '' bar'|}))
    [STRING {|foo ' bar|}; EOF] ;
  ()
