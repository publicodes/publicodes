open Ast
open Parse
open Utils
open Utils.Output

let file = File.std

let%test_unit "parse scalar" =
  let str = "scalar" in
  let output = parse file str in
  match result output with
  | Some yaml ->
      [%test_eq: yaml] yaml
        (Mark.mk_pos
           ~pos:
             { start_pos= {index= 0; line= 1; column= 1}
             ; end_pos= {index= 5; line= 1; column= 6}
             ; file }
           (`Scalar {value= "scalar"; style= `Plain}) )
  | None ->
      print_logs output ;
      assert false

let%test_unit "parse obj" =
  let str = {|
  ma règle:
  b:
    2
  |} in
  let output = parse file str in
  match result output with
  | Some yaml ->
      [%test_eq: yaml] yaml
        (Mark.mk_pos
           ~pos:
             { start_pos= {index= 3; line= 2; column= 3}
             ; end_pos= {index= 22; line= 4; column= 5}
             ; file }
           (`O
              [ (* Key *)
                ( Mark.mk_pos
                    ~pos:
                      { start_pos= {index= 3; line= 2; column= 3}
                      ; end_pos= {index= 10; line= 2; column= 10}
                      ; file }
                    {value= "ma règle"; style= `Plain}
                , (* Value *)
                  Mark.mk_pos
                    ~pos:
                      { start_pos= {index= 12; line= 2; column= 12}
                      ; end_pos= {index= 11; line= 2; column= 11}
                      ; file }
                    (`Scalar {value= ""; style= `Plain}) )
              ; (* Key *)
                ( Mark.mk_pos
                    ~pos:
                      { start_pos= {index= 15; line= 3; column= 3}
                      ; end_pos= {index= 15; line= 3; column= 3}
                      ; file }
                    {value= "b"; style= `Plain}
                , (* Value *)
                  Mark.mk_pos
                    ~pos:
                      { start_pos= {index= 22; line= 4; column= 5}
                      ; end_pos= {index= 22; line= 4; column= 5}
                      ; file }
                    (`Scalar {value= "2"; style= `Plain}) ) ] ) )
  | None ->
      print_logs output ;
      assert false

let%test_unit "parse array" =
  let str = "[a, 'a . b',1.4]" in
  let output = parse file str in
  match result output with
  | Some yaml ->
      [%test_eq: yaml] yaml
        (Mark.mk_pos
           ~pos:
             { start_pos= {index= 1; line= 1; column= 2}
             ; end_pos= {index= 15; line= 1; column= 16}
             ; file }
           (`A
              [ Mark.mk_pos
                  ~pos:
                    { start_pos= {index= 1; line= 1; column= 2}
                    ; end_pos= {index= 1; line= 1; column= 2}
                    ; file }
                  (`Scalar {value= "a"; style= `Plain})
              ; Mark.mk_pos
                  ~pos:
                    { start_pos= {index= 4; line= 1; column= 5}
                    ; end_pos= {index= 10; line= 1; column= 11}
                    ; file }
                  (`Scalar {value= "a . b"; style= `Single_quoted})
              ; Mark.mk_pos
                  ~pos:
                    { start_pos= {index= 12; line= 1; column= 13}
                    ; end_pos= {index= 14; line= 1; column= 15}
                    ; file }
                  (`Scalar {value= "1.4"; style= `Plain}) ] ) )
  | None ->
      print_logs output ;
      assert false
