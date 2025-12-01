(* 
 * Write a function [last : 'a list -> 'a option] that returns the last element
 * of a list.
 *)

let rec last : 'a list -> 'a option = function
    | [] -> None
    | [x] -> Some x
    | _::xs -> last xs

let run_tests () =
  assert (last [] = None);
  assert (last [1] = Some 1);
  assert (last [1; 2; 3; 4; 5] = Some 5);
