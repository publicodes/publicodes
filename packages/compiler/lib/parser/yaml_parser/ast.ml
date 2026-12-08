open Base
open Utils
(* A simpler YAML tree with position information *)

type scalar_style =
  [`Any | `Plain | `Single_quoted | `Double_quoted | `Literal | `Folded]
[@@deriving equal, compare, sexp]

type naked_yaml = [`Scalar of scalar | `A of sequence | `O of mapping]
[@@deriving equal, compare, sexp]

and yaml = naked_yaml Mark.pos [@@deriving equal, compare, sexp]

and scalar = {value: string; style: scalar_style}
[@@deriving equal, compare, sexp]

and sequence = yaml list [@@deriving equal, compare, sexp]

and mapping = (scalar Mark.pos * yaml) list [@@deriving equal, compare, sexp]

type t = yaml [@@deriving equal, compare, sexp]

let get_value : scalar -> string = fun {value; _} -> value
