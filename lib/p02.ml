(* 
 * Find the last two (last and penultimate) elements of a list. 
 *)

let rec last_two : 'a list -> ('a * 'a) option = function
  | [a; b] -> Some (a, b)
  | _::xs -> last_two xs
  | _ -> None

let run_tests () =
  assert (last_two ["a"; "b"; "c"; "d"] = Some ("c", "d"));
  assert (last_two ["a"] = None);
  assert (last_two [] = None);
