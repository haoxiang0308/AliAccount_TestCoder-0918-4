(* OCaml模块：封装数学函数 *)
module MathFunctions = struct
  (* 基本运算 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y

  (* 幂运算和根 *)
  let power x y = x ** y
  let square x = x *. x
  let cube x = x *. x *. x
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else Stdlib.sqrt x

  (* 三角函数 *)
  let sin = Stdlib.sin
  let cos = Stdlib.cos
  let tan = Stdlib.tan
  let asin = Stdlib.asin
  let acos = Stdlib.acos
  let atan = Stdlib.atan
  let atan2 y x = Stdlib.atan2 y x

  (* 指数和对数 *)
  let exp = Stdlib.exp
  let log = Stdlib.log
  let log10 = Stdlib.log10
  let log_base base x = log x /. log base

  (* 其他数学函数 *)
  let abs = Stdlib.abs_float
  let ceil = Stdlib.ceil
  let floor = Stdlib.floor
  let round x = floor (x +. 0.5)
  let max = Stdlib.max
  let min = Stdlib.min

  (* 数学常数 *)
  let pi = Stdlib.pi
  let e = exp 1.0

  (* 阶乘函数 *)
  let factorial n =
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* 最大公约数 *)
  let gcd a b =
    let rec gcd' a b =
      if b = 0 then a
      else gcd' b (a mod b)
    in
    gcd' (abs a) (abs b)

  (* 最小公倍数 *)
  let lcm a b =
    if a = 0 || b = 0 then 0
    else abs (a * b) / gcd a b
end