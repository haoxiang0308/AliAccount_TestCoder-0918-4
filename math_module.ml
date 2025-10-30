(* 数学函数模块 *)
module MathFunctions = struct
  (* 基本算术运算 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y

  (* 幂运算 *)
  let power base exponent = base ** exponent

  (* 开方运算 *)
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else sqrt x

  (* 绝对值 *)
  let abs x = if x >= 0.0 then x else -. x

  (* 最大值和最小值 *)
  let max x y = if x >= y then x else y
  let min x y = if x <= y then x else y

  (* 三角函数 *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x

  (* 对数函数 *)
  let log x = 
    if x <= 0.0 then failwith "Logarithm of non-positive number"
    else log x
  let log10 x = 
    if x <= 0.0 then failwith "Log10 of non-positive number"
    else log10 x

  (* 圆周率 *)
  let pi = 3.14159265358979323846

  (* 计算圆的面积 *)
  let circle_area radius = pi *. radius *. radius

  (* 计算圆的周长 *)
  let circle_circumference radius = 2.0 *. pi *. radius

  (* 计算两点间距离 *)
  let distance x1 y1 x2 y2 = 
    sqrt ((x2 -. x1) ** 2.0 +. (y2 -. y1) ** 2.0)

  (* 阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then failwith "Factorial of negative number"
    else fact 1 n
end

(* 使用示例 *)
let () =
  Printf.printf "Testing MathFunctions module:\n";
  Printf.printf "Addition: 5.0 + 3.0 = %f\n" (MathFunctions.add 5.0 3.0);
  Printf.printf "Subtraction: 5.0 - 3.0 = %f\n" (MathFunctions.subtract 5.0 3.0);
  Printf.printf "Multiplication: 5.0 * 3.0 = %f\n" (MathFunctions.multiply 5.0 3.0);
  Printf.printf "Division: 10.0 / 2.0 = %f\n" (MathFunctions.divide 10.0 2.0);
  Printf.printf "Power: 2.0^3 = %f\n" (MathFunctions.power 2.0 3.0);
  Printf.printf "Square root of 16: %f\n" (MathFunctions.sqrt 16.0);
  Printf.printf "Absolute value of -5: %f\n" (MathFunctions.abs (-5.0));
  Printf.printf "Max of 10 and 7: %f\n" (MathFunctions.max 10.0 7.0);
  Printf.printf "Sin of PI/2: %f\n" (MathFunctions.sin (MathFunctions.pi /. 2.0));
  Printf.printf "Circle area with radius 5: %f\n" (MathFunctions.circle_area 5.0);
  Printf.printf "Distance between (0,0) and (3,4): %f\n" (MathFunctions.distance 0.0 0.0 3.0 4.0);
  Printf.printf "Factorial of 5: %d\n" (MathFunctions.factorial 5)