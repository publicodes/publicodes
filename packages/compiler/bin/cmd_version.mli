(** Version subcommand to provide information about the compiler version and env
    variables. *)

open Cmdliner

val cmd : Cmd.Exit.code Cmd.t
