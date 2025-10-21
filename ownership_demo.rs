// Rust所有权概念演示
fn main() {
    // 基本所有权示例
    println!("=== 基本所有权示例 ===");
    
    // 创建一个字符串
    let s1 = String::from("hello");
    println!("s1: {}", s1);
    
    // 将s1移动到s2 - 这里s1的所有权被转移给s2
    let s2 = s1;  // s1的所有权被移动到s2，s1现在无效
    // println!("s1: {}", s1);  // 如果取消注释这一行，会报错！因为s1不再有效
    println!("s2: {}", s2);
    
    // 函数所有权示例
    println!("\n=== 函数所有权示例 ===");
    let s3 = String::from("world");
    println!("s3 before function call: {}", s3);
    
    takes_ownership(s3);  // s3的所有权被移动到函数中
    // println!("s3 after function call: {}", s3);  // 这一行会报错，因为s3不再有效
    
    let x = 5;  // i32是Copy trait，所以不会转移所有权
    makes_copy(x);  // x被复制（而不是移动），所以x仍然有效
    println!("x after function call: {}", x);  // 这行代码可以正常运行
    
    // 返回值所有权示例
    println!("\n=== 返回值所有权示例 ===");
    let s4 = gives_ownership();  // 函数返回值的所有权被移动给s4
    println!("s4 after function return: {}", s4);
    
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5);  // s5的所有权被移动到函数，然后返回值的所有权移动给s6
    // s5在此处不再有效
    println!("s6 after function return: {}", s6);
    
    // 引用和借用示例
    println!("\n=== 引用和借用示例 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 传递s7的引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len);  // s7仍然有效
    
    // 可变引用示例
    println!("\n=== 可变引用示例 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8);  // 传递可变引用
    println!("After change: {}", s8);
    
    // 悬垂引用示例（注释掉，因为这会导致编译错误）
    println!("\n=== 悬垂引用示例（已注释） ===");
    // let reference_to_nothing = dangle();  // 这会导致编译错误
    let reference_to_something = no_dangle();
    println!("Reference to something: {}", reference_to_something);
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，调用drop函数，内存被释放
}

// 函数进行复制（对于实现了Copy trait的类型）
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为i32实现了Copy trait，所以不会发生任何特殊事情
}

// 函数返回值，转移所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string  // 返回some_string的所有权
}

// 函数接收所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回传入的字符串的所有权
}

// 计算字符串长度的函数，使用引用（借用）
fn calculate_length(s: &String) -> usize {
    s.len()  // s是引用，不拥有所有权，所以不会在离开作用域时被清理
}

// 修改字符串的函数，使用可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}

// 悬垂引用示例（会导致编译错误）
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s  // s离开作用域，字符串被删除，返回一个悬垂引用
// }

// 正确的版本：返回所有权而不是引用
fn no_dangle() -> String {
    let s = String::from("hello");
    s  // 返回String的所有权
}