(* OCaml module encapsulating mathematical functions *)
module MathFunctions = struct
  (* Basic arithmetic operations *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y

  (* Power and root functions *)
  let power base exponent = base ** exponent
  let square_root x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      sqrt x
  let cube_root x = 
    if x >= 0.0 then 
      x ** (1.0 /. 3.0)
    else 
      ~-.((~-.x) ** (1.0 /. 3.0))

  (* Trigonometric functions *)
  let sine x = sin x
  let cosine x = cos x
  let tangent x = tan x
  let arcsine x = 
    if x < -1.0 || x > 1.0 then
      failwith "Arcsine input must be between -1 and 1"
    else
      asin x
  let arccosine x = 
    if x < -1.0 || x > 1.0 then
      failwith "Arccosine input must be between -1 and 1"
    else
      acos x
  let arctangent x = atan x

  (* Logarithmic functions *)
  let natural_log x = 
    if x <= 0.0 then
      failwith "Logarithm undefined for non-positive numbers"
    else
      log x
  let log_base base x = 
    if x <= 0.0 || base <= 0.0 || base = 1.0 then
      failwith "Invalid input for logarithm"
    else
      log x /. log base
  let log10 x = 
    if x <= 0.0 then
      failwith "Logarithm undefined for non-positive numbers"
    else
      log10 x

  (* Absolute value and sign *)
  let absolute x = abs_float x
  let sign x = 
    if x > 0.0 then 1.0
    else if x < 0.0 then -1.0
    else 0.0

  (* Constants *)
  let pi = 3.14159265358979323846
  let e = 2.71828182845904523536
end

(* Example usage *)
let () =
  print_endline "Mathematical Functions Module Example:";
  let result = MathFunctions.add 5.0 3.0 in
  Printf.printf "5 + 3 = %f\n" result;
  
  let result = MathFunctions.power 2.0 8.0 in
  Printf.printf "2^8 = %f\n" result;
  
  let result = MathFunctions.square_root 16.0 in
  Printf.printf "sqrt(16) = %f\n" result;
  
  let result = MathFunctions.sine MathFunctions.pi /. 2.0 in
  Printf.printf "sin(pi/2) = %f\n" result;
  
  let result = MathFunctions.natural_log MathFunctions.e in
  Printf.printf "ln(e) = %f\n" result