(** Unit expressions used while inferring the type of numeric values.

    A [t] combines concrete units from {!Shared.Units} with fresh unit
    variables. Products and quotients preserve these expressions for later
    unification; they do not necessarily have a concrete value until enough
    context has been inferred.

    The empty expression {!none} represents the dimensionless unit. It is
    distinct from {!any}, which represents a unit variable whose value is not
    yet known. *)

open Base
open Utils

(** An algebraic unit expression, normalized when inspected or compared. *)
type t

(** {2 Constructors} *)

val concrete : Shared.Units.t -> t
(** [concrete unit] creates a unit expression containing the known [unit]. *)

val any : unit -> t
(** [any ()] creates a fresh, unconstrained unit variable. *)

val none : t
(** [none] is the explicitly dimensionless, or empty, unit. *)

(** {2 Operations} *)

val to_concrete : t -> Shared.Units.t
(** [to_concrete unit] returns the concrete component of [unit], discarding any
    unresolved variables. *)

val multiply : t -> t -> t
(** [multiply left right] is the product of [left] and [right]. *)

val divide : t -> t -> t
(** [divide numerator denominator] is [numerator] divided by [denominator]. *)

val unify :
     ?allow_percent:bool
  -> pos1:Utils.Pos.t
  -> pos2:Pos.t
  -> t
  -> t
  -> unit Output.t
(** [unify ?allow_percent ~pos1 ~pos2 left right] attempts to unify [left] and [right].

    If [allow_percent] is [true], then the unification will succeed even if one
    of the units is a percentage and the other is not. Otherwise, unifying a
    percentage with a non-percentage unit will fail.

    [pos1] and [pos2] locate the expressions whose units are being unified and
    are used when reporting incompatible concrete units. *)

val to_string : t -> String.t
(** [to_string unit] formats [unit] in human-readable form, using generated names
    for unresolved variables. *)

val equal : t -> t -> bool
(** [equal left right] tests structural unit equality after normalization. *)

val compare : t -> t -> int
(** [compare left right] compares the normalized string representations of
    [left] and [right]. *)

val is_any : t -> bool
(** [is_any unit] is true when [unit] contains an unconstrained unit variable. *)

val is_none : t -> bool
(** [is_none unit] is true when [unit] is exactly the dimensionless unit
    expression ({!Shared.Units.ratio}). *)

val is_percent : t -> bool
(** [is_percent_unit unit] is true when [unit] is exactly the {!Shared.Units.percent} unit. *)
