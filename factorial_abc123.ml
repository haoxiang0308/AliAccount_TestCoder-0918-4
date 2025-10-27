(* OCaml program to calculate factorial recursively *)

let rec factorial n =
  if n <= 1 then
    1
  else
    n * factorial (n - 1)

let () =
  print_endline "Factorial Calculator";
  print_endline (string_of_int (factorial 5));  (* Example: Calculate 5! *)
  print_endline (string_of_int (factorial 0));  (* Edge case: 0! = 1 *)
  print_endline (string_of_int (factorial 1));  (* Edge case: 1! = 1 *)
  print_endline (string_of_int (factorial 10)); (* Example: Calculate 10! *)