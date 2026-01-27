(* Функция проверки четности числа *)
let is_even n =
  n mod 2 = 0

(* Пример использования *)
let () =
  let test_numbers = [1; 2; 3; 4; 5; 10; 15; 20] in
  List.iter (fun n ->
    Printf.printf "%d is even: %b\n" n (is_even n)
  ) test_numbers