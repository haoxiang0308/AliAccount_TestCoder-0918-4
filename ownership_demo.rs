// Rust 所有权概念演示

fn main() {
    // 1. 基本所有权转移
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1);  // 这行会报错，因为s1的所有权已被转移
    println!("s2: {}", s2);

    // 2. 函数参数的所有权转移
    let s3 = String::from("world");
    takes_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这行会报错，因为s3的所有权已被转移

    // 3. 返回值的所有权转移
    let s4 = gives_ownership();
    println!("s4: {}", s4);

    let s5 = String::from("rust");
    let s6 = takes_and_gives_back(s5);  // s5的所有权转移给函数，然后返回给s6
    println!("s6: {}", s6);

    // 4. 借用（引用）
    let s7 = String::from("borrowing");
    let len = calculate_length(&s7);  // 传递s7的引用而不是所有权
    println!("The length of '{}' is {}", s7, len);  // s7仍然有效

    // 5. 可变借用
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8);  // 传递可变引用
    println!("After change: {}", s8);

    // 6. 悬垂引用演示（注释掉，因为这会产生编译错误）
    // let reference_to_nothing = dangle();
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received: {}", some_string);
} // some_string在这里离开作用域并被丢弃

// 函数返回所有权
fn gives_ownership() -> String {
    let some_string = String::from("yours");
    some_string  // 返回所有权给调用者
}

// 函数接收所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回所有权给调用者
}

// 使用引用（借用）而不是获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // 不会获取所有权，只是借用
} // 引用s离开作用域，但不释放引用的数据

// 修改可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}

// 演示悬垂引用（这将导致编译错误，所以函数注释掉）
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s  // 尝试返回指向s的引用，但s在函数结束时被丢弃
// }

// 正确的方式是返回所有权而不是引用
fn no_dangle() -> String {
    let s = String::from("hello");
    s  // 返回所有权而不是引用
}