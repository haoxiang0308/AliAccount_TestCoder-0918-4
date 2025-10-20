(* OCaml数学函数模块 *)
module Math = struct
  (* 基本算术运算 *)
  let add x y = x + y
  let subtract x y = x - y
  let multiply x y = x * y
  let divide x y = 
    if y = 0 then failwith "Division by zero"
    else x / y
  
  (* 幂运算 *)
  let power base exp =
    let rec pow acc n =
      if n <= 0 then acc
      else pow (acc * base) (n - 1)
    in pow 1 exp
  
  (* 绝对值 *)
  let abs x = if x < 0 then -x else x
  
  (* 最大值和最小值 *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y
  
  (* 平方根 - 使用牛顿法 *)
  let sqrt x =
    if x < 0 then failwith "Square root of negative number"
    else
      let rec sqrt_iter guess =
        let new_guess = (guess +. x /. guess) /. 2.0 in
        if abs_float (new_guess -. guess) < 0.0001 then new_guess
        else sqrt_iter new_guess
      in sqrt_iter 1.0
  
  (* 阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then failwith "Factorial of negative number"
    else fact 1 n
  
  (* 模运算 *)
  let modulo x y = x mod y
  
  (* 指数函数 *)
  let exp base exp =
    let rec exp_iter acc n =
      if n = 0 then acc
      else if n > 0 then exp_iter (acc * base) (n - 1)
      else exp_iter (acc / base) (n + 1)
    in exp_iter 1 exp
end

(* 使用示例 *)
let () =
  print_endline "OCaml数学模块示例：";
  print_int (Math.add 5 3); print_endline "";
  print_int (Math.multiply 4 6); print_endline "";
  print_int (Math.factorial 5); print_endline "";
  print_float (Math.sqrt 16.0); print_endline ""