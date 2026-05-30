open Base
open Cmdliner
open Utils
open Cmdliner.Term.Syntax

let verbose =
  let doc = "Show verbose output, including environment variables." in
  Arg.(value & flag & info ["v"; "verbose"] ~doc)

let cmd =
  let doc = "Show version and environment information." in
  let exits =
    Cmd.Exit.info Cli.exit_parsing_err ~doc:"on parsing error"
    :: Cmd.Exit.defaults
  in
  Cmd.v (Cmd.info "version" ~doc ~exits)
  @@
  let+ verbose = verbose in
  Stdlib.Printf.printf "publicodes %s\n%!" Version.version ;
  if verbose then
    Stdlib.Printf.printf "PUBLICODESPATH: %s\n%!"
      (Option.value File.publicodes_path ~default:"<not defined>")
  else () ;
  Cmd.Exit.ok
