// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移示例
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1);  // 这行会报错，因为s1的所有权已经转移
    println!("s2: {}", s2);

    // 2. 函数参数的所有权转移
    println!("\n=== 函数参数的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这行会报错，因为s3的所有权已经转移
    
    let x = 5;
    make_copy(x);  // x是Copy类型，值被复制而不是移动
    println!("x is still valid after make_copy: {}", x);  // x仍然有效

    // 3. 返回值的所有权
    println!("\n=== 返回值的所有权 ===");
    let s4 = gives_ownership();  // 函数返回值的所有权转移给s4
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5);  // s5的所有权转移给函数，然后返回值的所有权转移给s6
    // s5在这里不再有效
    println!("s4: {}, s6: {}", s4, s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 传递s7的引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len);  // s7仍然有效

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8);  // 传递可变引用
    println!("After change: {}", s8);

    // 6. 垂直作用域中的所有权
    println!("\n=== 垂直作用域中的所有权 ===");
    let s9 = String::from("hello");  // s9进入作用域
    println!("s9 in outer scope: {}", s9);
    
    {  // 开始新作用域
        let s10 = String::from("world");  // s10进入作用域
        println!("s10 in inner scope: {}", s10);
    }  // s10离开作用域，drop被调用，内存被释放
    
    println!("s9 still exists after inner scope: {}", s9);  // s9仍然有效
} // s9离开作用域，s4和s6也离开作用域，它们的内存被释放

// 函数获取String的所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，drop被调用，内存被释放
}

// 函数接收Copy类型的值（不会转移所有权）
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为i32实现了Copy trait，所以只是被复制
}

// 函数返回String的所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string  // 返回值的所有权转移给调用者
}

// 函数接收String的所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回传入的String的所有权给调用者
}

// 函数接收String的引用（借用），不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // 返回字符串长度，不获取所有权
    // s是引用，不拥有值，所以不会在离开作用域时drop值
}

// 函数修改可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world");  // 修改引用的值
}