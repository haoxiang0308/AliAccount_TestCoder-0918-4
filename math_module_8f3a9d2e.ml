(* OCaml Math Module *)
module Math = struct
  (* Basic arithmetic operations *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y
  
  (* Power function *)
  let power base exp = base ** exp
  
  (* Square root *)
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else Stdlib.sqrt x
  
  (* Absolute value *)
  let abs x = if x >= 0.0 then x else -. x
  
  (* Trigonometric functions *)
  let sin x = Stdlib.sin x
  let cos x = Stdlib.cos x
  let tan x = Stdlib.tan x
  let asin x = Stdlib.asin x
  let acos x = Stdlib.acos x
  let atan x = Stdlib.atan x
  let atan2 y x = Stdlib.atan2 y x
  
  (* Exponential and logarithmic functions *)
  let exp x = Stdlib.exp x
  let log x = Stdlib.log x  (* Natural logarithm *)
  let log10 x = Stdlib.log10 x  (* Base 10 logarithm *)
  
  (* Constants *)
  let pi = Stdlib.pi
  let e = exp 1.0
  
  (* Minimum and maximum *)
  let min x y = if x < y then x else y
  let max x y = if x > y then x else y
  
  (* Round functions *)
  let round x = 
    let f = floor (abs x) in
    let c = ceil (abs x) in
    if (abs x) -. f < 0.5 then
      if x >= 0.0 then f else -. f
    else 
      if x >= 0.0 then c else -. c
  
  let floor = Stdlib.floor
  let ceil = Stdlib.ceil
  
  (* Factorial *)
  let factorial n = 
    if n < 0 then failwith "Factorial of negative number"
    else 
      let rec fact acc i = 
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in fact 1 n
  
  (* Greatest Common Divisor *)
  let rec gcd a b = 
    if b = 0 then abs a
    else gcd b (a mod b)
  
  (* Least Common Multiple *)
  let lcm a b = 
    if a = 0 || b = 0 then 0
    else abs (a * b) / (gcd a b)
end

(* Example usage *)
let () = 
  Printf.printf "Pi = %f\n" Math.pi;
  Printf.printf "E = %f\n" Math.e;
  Printf.printf "Square root of 16 = %f\n" (Math.sqrt 16.0);
  Printf.printf "2^3 = %f\n" (Math.power 2.0 3.0);
  Printf.printf "Sin of Pi/2 = %f\n" (Math.sin (Math.pi /. 2.0));
  Printf.printf "Factorial of 5 = %d\n" (Math.factorial 5);
  Printf.printf "GCD of 12 and 8 = %d\n" (Math.gcd 12 8);
  Printf.printf "LCM of 12 and 8 = %d\n" (Math.lcm 12 8)