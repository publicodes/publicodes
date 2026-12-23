open Units
open Base

let%test_unit "of_list accumulates powers and removes zero-power factors" =
  [%test_eq: Units.t]
    (Units.of_list [("m", 1); ("m", 1); ("s", -1); ("s", 1)])
    (Units.of_list [("m", 2)])

let%test_unit "parse €/an" =
  [%test_eq: Units.t] (parse_unit "€/an") (Units.of_list [("€", 1); ("an", -1)])

let%test_unit "parse /s" =
  [%test_eq: Units.t] (parse_unit "/s") (Units.of_list [("s", -1)])

let%test_unit "parse kW.h/personne" =
  [%test_eq: Units.t]
    (parse_unit "kW.h/personne")
    (Units.of_list [("kW", 1); ("h", 1); ("personne", -1)])

let%test_unit "parse kW.h/panneau/m.m" =
  [%test_eq: Units.t]
    (parse_unit "kW.h/panneau/m.m")
    (Units.of_list [("kW", 1); ("h", 1); ("panneau", -1); ("m", -2)])

let%test_unit "parse trims factors and separators" =
  [%test_eq: Units.t]
    (parse_unit " kW . h / personne ")
    (Units.of_list [("kW", 1); ("h", 1); ("personne", -1)])

let%test_unit "parse factor name ending in a digit" =
  [%test_eq: Units.t] (parse_unit "m2") (Units.of_list [("m2", 1)])

let assert_invalid_unit text =
  match parse_unit text with
  | _ ->
      failwith ("Expected Invalid_argument for unit: " ^ text)
  | exception Invalid_argument _ ->
      ()

let%test_unit "parse rejects empty expressions and factors" =
  List.iter [""; " "; "m/"; "m..s"; "m. /s"; "m//s"] ~f:assert_invalid_unit

let%test_unit "equal" =
  [%test_result: bool]
    (Units.equal (parse_unit "%") (parse_unit "%"))
    ~expect:true

let%test_unit "simplify only percent positive factor" =
  [%test_eq: Units.t] (Units.simplify (Units.of_list [("%", 2)])) Units.percent

let%test_unit "simplify removes percent alongside positive factor" =
  [%test_eq: Units.t] (Units.simplify (parse_unit "m.%")) (parse_unit "m")

let%test_unit "pp dimensionless" =
  [%test_result: string]
    (Stdlib.Format.asprintf "%a" Units.pp Units.empty)
    ~expect:"ratio"

let%test_unit "pp m/s^2" =
  [%test_result: string]
    (Stdlib.Format.asprintf "%a" Units.pp
       (Units.of_list [("m", 1); ("s", -2)]) )
    ~expect:"m/s^2"
