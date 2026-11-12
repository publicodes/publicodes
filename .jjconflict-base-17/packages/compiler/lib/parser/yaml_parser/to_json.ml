open Ast

let rec to_json (yaml : Ast.t) : Yojson.Safe.t =
  match yaml with
  | `Scalar scalar, _ ->
      `String scalar.value
  | `A sequence, _ ->
      `List (List.map to_json sequence)
  | `O mapping, _ ->
      `Assoc
        (List.map (fun ((key, _), yaml) -> (key.value, to_json yaml)) mapping)
