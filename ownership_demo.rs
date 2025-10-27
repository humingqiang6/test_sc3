// Rust所有权概念演示

fn main() {
    // 1. 所有权的基本概念
    println!("=== 所有权基本概念 ===");
    
    // 创建一个字符串
    let s1 = String::from("hello");
    println!("s1: {}", s1);
    
    // 将s1的所有权移动给s2
    let s2 = s1; // 这里s1的所有权被移动到s2，s1不再有效
    // println!("s1: {}", s1); // 这行代码会报错，因为s1已经被移动
    
    println!("s2: {}", s2);
    
    // 2. 函数中的所有权
    println!("\n=== 函数中的所有权 ===");
    
    let s3 = String::from("world");
    takes_ownership(s3); // s3的所有权被转移到函数中
    
    // println!("{}", s3); // 这行会报错，因为s3的所有权已经被转移
    
    let x = 5;
    makes_copy(x); // x是Copy类型，所以这里不会转移所有权
    println!("x after function call: {}", x); // x仍然可用
    
    // 3. 返回值和所有权
    println!("\n=== 返回值和所有权 ===");
    
    let s4 = gives_ownership(); // 函数返回所有权
    println!("s4: {}", s4);
    
    let s5 = String::from("rust");
    let s6 = takes_and_gives_back(s5); // 传递所有权并返回
    println!("s6: {}", s6);
    
    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // 使用引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len);
    
    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // 使用可变引用
    println!("After change: {}", s8);
    
    // 6. 悬垂引用示例（注释掉，因为这会导致编译错误）
    // println!("\n=== 悬垂引用 ===");
    // let reference_to_nothing = dangle(); // 这会报错
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，其值被丢弃
}

// 函数接收Copy类型的值（不会转移所有权）
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为i32实现了Copy，所以不会有任何变化
}

// 函数返回所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // 返回字符串的所有权
}

// 函数接收并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回所有权
}

// 使用引用计算长度（不获取所有权）
fn calculate_length(s: &String) -> usize {
    s.len() // s是引用，不获取所有权，所以s不会在函数结束时被丢弃
}

// 使用可变引用修改字符串
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}

// 尝试创建悬垂引用（这会导致编译错误）
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s // 返回对局部变量的引用，这会导致悬垂引用
//     // 编译器会阻止这种错误
// }