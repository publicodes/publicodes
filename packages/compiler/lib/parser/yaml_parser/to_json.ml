let rec to_json (yaml : Ast.t) : Yojson.Safe.t =
  match yaml with
  | `Scalar scalar, _ ->
      `String (Ast.get_value scalar)
  | `A sequence, _ ->
      `List (List.map to_json sequence)
  | `O mapping, _ ->
      `Assoc
        (List.map
           (fun ((key, _), yaml) -> (Ast.get_value key, to_json yaml))
           mapping )
