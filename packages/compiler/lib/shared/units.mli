open Base

(** Representation of units used by the Publicodes compiler.

    A unit {!t} is a product of named factors with integer powers. Positive
    powers are in the numerator and negative powers are in the denominator. For
    example, [m/s] consists of [m] with power [1] and [s] with power [-1].

    For now, unit names are not canonicalized and do not belong to a predefined
    system of physical units. Two names are distinct unless their strings are
    equal.

    There are three special factors:
    - [ratio] is the dimensionless factor.
    - [%] is the percent factor.
    - [décimales] is the decimal factor.
    *)

(** {1 Unit representation} *)

(** A concrete unit.

    The representation is normalized: a factor is present at most once and no
    factor has power zero. The {!empty} unit is dimensionless. *)
type t [@@deriving equal, compare, sexp]

(** {1 Construction} *)

val empty : t
(** [empty] is the dimensionless unit. *)

val of_list : (string * int) list -> t
(** [of_list factors] builds a unit from pairs of factor names and powers.
    Repeated names accumulate their powers, and factors whose resulting power is
    zero are omitted.

    For example, [of_list [("m", 1); ("s", -1)]] represents [m/s]. *)

val parse_unit : string -> t
(** [parse_unit text] parses a unit expression.

    A factor is a complete name: powers are not parsed from the end of a name.
    Thus, [parse_unit "m2"] represents the factor named ["m2"].

    @raise Invalid_argument if the expression is empty or contains an empty
    factor. A leading slash is the only exception. *)

val get_pow : t -> string -> int option
(** [get_pow unit factor] returns the power of [factor] in [unit], or [None] if
    it is absent. *)

val remove_factor : string -> t -> t
(** [remove_factor factor unit] returns [unit] without the given [factor]. *)

(** {1 Comparison} *)

val equal : t -> t -> bool
(** [equal left right] tests whether [left] and [right] are equal. *)

val ratio_name : string
(** The name used to display a dimensionless value resulting from a
    simplification (e.g. [10 € / 10 €]). *)

val ratio : t
(** [ratio] is the unit representing a dimensionless ratio. *)

val is_ratio : t -> bool
(** [is_ratio unit] tests whether [unit] is exactly {!ratio}. *)

(** {1 Operations} *)

val mul : t -> t -> t
(** [mul left right] is the product of [left] and [right]. *)

val inv : t -> t
(** [inv unit] is the reciprocal of [unit], with every power negated. *)

val simplify : t -> t
(** [simplify unit] returns the canonical unit of a computed value.

    Percentages express a rate only when the result contains no ordinary
    numerator unit. When combined with an ordinary unit, the percentage is a
    scale and does not belong to the resulting unit. *)

(** {1 Predicates and constants} *)

val percent : t
(** [percent] is the unit composed of the [%] factor. *)

val is_percent : t -> bool
(** [is_percent unit] tests whether [unit] is exactly {!percent}. *)

val decimal : t
(** [decimal] is the unit composed of the [décimales] factor. *)

val is_decimal : t -> bool
(** [is_decimal unit] tests whether [unit] is exactly {!decimal}. *)

(** {1 Formatting} *)

val pp : Stdlib.Format.formatter -> t -> unit
(** [pp formatter unit] prints [unit] in compact form.

    Positive factors are printed first, followed by negative factors, with ['.']
    between factors and ['/'] before the denominator. Powers whose absolute value
    differs from one are appended with [^]. The dimensionless unit is printed as
    [ratio].

    For example, [pp formatter (of_list [("m", 1); ("s", -2)])] prints
    [m/s^2]. *)
