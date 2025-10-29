(* OCaml模块：封装常用数学函数 *)
module MathFunctions = struct
  (* 计算平方 *)
  let square x = x *. x
  
  (* 计算立方 *)
  let cube x = x *. x *. x
  
  (* 计算两个数的最大值 *)
  let max a b = if a > b then a else b
  
  (* 计算两个数的最小值 *)
  let min a b = if a < b then a else b
  
  (* 计算绝对值 *)
  let abs x = if x >= 0.0 then x else -.x
  
  (* 计算阶乘 - 仅适用于非负整数 *)
  let factorial n =
    if n < 0 then failwith "Factorial is not defined for negative numbers"
    else
      let rec aux acc i =
        if i <= 1 then acc
        else aux (acc * i) (i - 1)
      in aux 1 n
  
  (* 计算幂次方 *)
  let power base exp = base ** exp
  
  (* 计算两点之间的距离 *)
  let distance x1 y1 x2 y2 = 
    sqrt (((x2 -. x1) ** 2.0) +. ((y2 -. y1) ** 2.0))
  
  (* 计算圆的面积 *)
  let circle_area radius = 
    if radius < 0.0 then failwith "Radius cannot be negative"
    else 3.141592653589793 *. (radius ** 2.0)
  
  (* 判断一个数是否为质数 *)
  let is_prime n =
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else
      let rec check_divisor i =
        if i * i > n then true
        else if n mod i = 0 then false
        else check_divisor (i + 2)
      in
      check_divisor 3
end

(* 提供一些便捷函数，可以直接使用而无需模块前缀 *)
let square x = MathFunctions.square x
let cube x = MathFunctions.cube x
let max a b = MathFunctions.max a b
let min a b = MathFunctions.min a b
let abs x = MathFunctions.abs x
let factorial n = MathFunctions.factorial n
let power base exp = MathFunctions.power base exp
let distance x1 y1 x2 y2 = MathFunctions.distance x1 y1 x2 y2
let circle_area radius = MathFunctions.circle_area radius
let is_prime n = MathFunctions.is_prime n