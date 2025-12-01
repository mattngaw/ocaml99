let () =
  let open Ocaml99 in

  let puzzles : (string * (unit -> unit)) list =
    [
      ("P01", P01.run_tests);
      ("P02", P02.run_tests);
    ]
  in

  let run_one (name, f) =
    try
      f ();
      Printf.printf "%s: OK\n%!" name
    with exn ->
      Printf.printf "%s: FAILED (%s)\n%!" name (Printexc.to_string exn)
  in

  List.iter run_one puzzles
