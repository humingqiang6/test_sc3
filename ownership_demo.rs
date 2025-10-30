// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移示例
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1; // 所有权从s1转移到s2，s1现在无效
    
    // 下面这行会报错，因为s1的所有权已经被转移
    // println!("s1: {}", s1); // 编译错误！
    println!("s2: {}", s2);

    // 2. 函数所有权转移示例
    println!("\n=== 函数所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3的所有权转移到函数内部
    
    // 下面这行会报错，因为s3的所有权已经被转移
    // println!("s3: {}", s3); // 编译错误！
    
    let x = 5;
    make_copy(x); // x是Copy类型，不会转移所有权
    println!("x is still available: {}", x); // 这行可以正常执行

    // 3. 返回值所有权示例
    println!("\n=== 返回值所有权 ===");
    let s4 = String::from("hello");
    let (s5, len) = calculate_length_with_return(s4);
    println!("The length of '{}' is {}.", s5, len);

    // 4. 引用和借用示例
    println!("\n=== 引用和借用 ===");
    let s6 = String::from("hello");
    let len_ref = calculate_length_with_reference(&s6); // 传递引用而不是转移所有权
    println!("The length of '{}' is {}.", s6, len_ref); // s6仍然有效

    // 5. 可变引用示例
    println!("\n=== 可变引用 ===");
    let mut s7 = String::from("hello");
    println!("Before change: {}", s7);
    change(&mut s7); // 传递可变引用
    println!("After change: {}", s7);

    // 6. 垂直作用域示例
    println!("\n=== 垂直作用域 ===");
    let s8 = String::from("hello"); // s8进入作用域
    
    { // 新作用域开始
        let s9 = String::from("world"); // s9进入作用域
        println!("Inside scope: {} {}", s8, s9);
    } // s9离开作用域，被丢弃
    
    println!("Outside scope: {}", s8); // s8仍然有效
} // s8离开作用域，被丢弃

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域并被丢弃
}

// 函数接收Copy类型，不会转移所有权
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer是Copy类型，所以不会转移所有权
}

// 函数返回所有权
fn calculate_length_with_return(s: String) -> (String, usize) {
    let length = s.len(); // len()返回字符串的长度
    (s, length) // 返回所有权和长度
}

// 函数借用引用（不获取所有权）
fn calculate_length_with_reference(s: &String) -> usize { // s是一个引用
    s.len() // 返回字符串长度，但不获取所有权
    // 引用s离开作用域，但因为它不拥有引用的值，所以不会被丢弃
}

// 修改通过可变引用传入的值
fn change(some_string: &mut String) {
    some_string.push_str(", world"); // 使用push_str()在字符串末尾追加文本
}