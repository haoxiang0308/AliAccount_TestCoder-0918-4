// Rust所有权概念演示

fn main() {
    // 1. 基本的所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1);  // 这行会报错，因为s1的所有权已经转移
    println!("s2 = {}", s2);

    // 2. 函数参数的所有权转移
    println!("\n=== 函数参数的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这行会报错
    
    let x = 5;  // 整数类型实现了Copy trait，不会转移所有权
    make_copy(x);  // 值被复制而不是移动
    println!("x = {} (仍然可以使用)", x);  // 这行可以正常执行

    // 3. 函数返回值的所有权转移
    println!("\n=== 函数返回值的所有权转移 ===");
    let s4 = gives_ownership();  // 函数返回值的所有权转移给s4
    println!("s4 = {}", s4);
    
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5);  // s5的所有权转移给函数，然后返回值的所有权转移给s6
    println!("s6 = {}", s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 使用引用，不转移所有权
    println!("字符串 '{}' 的长度是 {}，s7 仍然有效", s7, len);

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("修改前: {}", s8);
    change(&mut s8);  // 传递可变引用
    println!("修改后: {}", s8);

    // 6. 悬垂引用演示（注释掉以避免编译错误）
    // let reference_to_nothing = dangle();  // 这会导致编译错误
    let reference_to_something = no_dangle();
    println!("安全返回的字符串: {}", reference_to_something);
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("接收的字符串: {}", some_string);
    // some_string在这里离开作用域，值被丢弃
}

// 对于Copy类型的值，会被复制而不是移动
fn make_copy(some_integer: i32) {
    println!("复制的整数值: {}", some_integer);
    // some_integer在这里离开作用域，但因为是Copy类型，所以不会发生任何特殊事情
}

// 函数返回值的所有权转移
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string  // 返回值的所有权转移给调用者
}

fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回值的所有权转移给调用者
}

// 使用引用（借用）计算长度，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // 通过引用访问值，不获取所有权
}  // 引用在这里离开作用域，但不释放引用指向的值

// 使用可变引用修改字符串
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}

// 演示悬垂引用问题
// fn dangle() -> &String {  // 这会导致编译错误
//     let s = String::from("hello");
//     &s  // 尝试返回局部变量的引用，s将在函数结束时离开作用域
// }  // 这会导致悬垂引用

// 正确的版本：返回所有权而不是引用
fn no_dangle() -> String {
    let s = String::from("hello");
    s  // 返回值的所有权转移给调用者
}