module Math = struct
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

  (* Trigonometric functions *)
  let sine x = sin x
  let cosine x = cos x
  let tangent x = tan x

  (* Logarithmic functions *)
  let natural_log x = log x
  let log_base base value = (log value) /. (log base)
  let log10 x = log10 x

  (* Absolute value *)
  let absolute x = abs_float x

  (* Maximum and minimum *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y

  (* Factorial function (for integers) *)
  let factorial n =
    if n < 0 then
      failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* Greatest Common Divisor *)
  let gcd a b =
    let rec gcd' a b =
      if b = 0 then a
      else gcd' b (a mod b)
    in
    gcd' (abs a) (abs b)

  (* Least Common Multiple *)
  let lcm a b =
    if a = 0 || b = 0 then 0
    else abs (a * b) / (gcd a b)
end