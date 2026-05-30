(**

  This module provides a pre-processor to define constants based on
  compile time environment variables.

  {1 Example}

    let foo = [%comptime_env_opt "FOO"]

  Expands as an {!string Option.t}.

 *)
