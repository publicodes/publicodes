open Base
open Cmdliner
open Utils
open Cmdliner.Term.Syntax

let cmd =
  let doc = "Provides version information for the Publicodes environment." in
  let exits =
    Cmd.Exit.info Cli.exit_parsing_err ~doc:"on parsing error"
    :: Cmd.Exit.defaults
  in
  Cmd.v (Cmd.info "version" ~doc ~exits)
  @@ let+ _ = Term.const () in
     Stdlib.Printf.printf "Publicodes version \"%s\"\n" Version.version ;
     let publicodes_path =
       match File.publicodes_path with Some value -> value | None -> ""
     in
     Stdlib.Printf.printf "Environment PUBLICODESPATH \"%s\"\n" publicodes_path ;
     let publicodes_path =
       match File.default_publicodes_path with
       | Some value ->
           value
       | None ->
           ""
     in
     Stdlib.Printf.printf "Default PUBLICODESPATH \"%s\"\n" publicodes_path ;
     Cmd.Exit.ok
