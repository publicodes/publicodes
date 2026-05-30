open Base

let path value = File.of_string_exn value

let intern = Option.map ~f:File.to_intern

let%test_unit "split_publicodes_path on Unix" =
  [%test_eq: string list]
    (File.split_publicodes_path ~win32:false "vendor:node_modules")
    ["vendor"; "node_modules"] ;
  [%test_eq: string list]
    (File.split_publicodes_path ~win32:false ":vendor::node_modules:")
    ["vendor"; "node_modules"] ;
  [%test_eq: string list] (File.split_publicodes_path ~win32:false "") [] ;
  [%test_eq: string list] (File.split_publicodes_path ~win32:false ":::") [] ;
  [%test_eq: string list]
    (File.split_publicodes_path ~win32:false "vendor;node_modules")
    ["vendor;node_modules"]

let%test_unit "split_publicodes_path on Windows" =
  [%test_eq: string list]
    (File.split_publicodes_path ~win32:true "C:\\vendor;node_modules")
    ["C:\\vendor"; "node_modules"] ;
  [%test_eq: string list]
    (File.split_publicodes_path ~win32:true ";C:\\vendor;;D:\\packages;")
    ["C:\\vendor"; "D:\\packages"] ;
  [%test_eq: string list]
    (File.split_publicodes_path ~win32:true "vendor:node_modules")
    ["vendor:node_modules"] ;
  [%test_eq: string list] (File.split_publicodes_path ~win32:true "") [] ;
  [%test_eq: string list] (File.split_publicodes_path ~win32:true ";;;") []

let%test_unit "dirname" =
  let dirname_str value = path value |> File.dirname |> File.to_intern in
  [%test_eq: string] (dirname_str "foo/bar/toot.publicodes") "foo/bar" ;
  [%test_eq: string] (dirname_str "foo/bar/") "foo/bar" ;
  [%test_eq: string] (dirname_str "foo") "./" ;
  [%test_eq: string] (dirname_str "/foo/bar/toot.publicodes") "/foo/bar"

let%test_unit "relativize" =
  let current_package = path "packages/current" in
  [%test_eq: string option]
    (intern (File.relativize current_package (path "./vendor")))
    (Some "packages/current/vendor") ;
  [%test_eq: string option]
    (intern (File.relativize current_package (path ".")))
    (Some "packages/current") ;
  [%test_eq: string option]
    (intern (File.relativize current_package (path "vendor")))
    None ;
  [%test_eq: string option]
    (intern (File.relativize current_package (path "/vendor")))
    None

let%test_unit "is_valid_import" =
  [%test_eq: bool] (File.is_valid_import_str "model/rule") true ;
  [%test_eq: bool] (File.is_valid_import (path "./model/rule")) false ;
  [%test_eq: bool] (File.is_valid_import (path "model/../rule")) false ;
  [%test_eq: bool] (File.is_valid_import (path ".")) false
