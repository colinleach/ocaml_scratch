open OUnit2
open Pipers_pie

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let print_list floats =
  "[" ^ String.concat "; " (List.map string_of_float floats) ^ "]"

let equal_float = cmp_float ~epsilon:1e-9

let assert_int = assert_equal ~printer:string_of_int

let assert_float = assert_equal ~cmp:equal_float ~printer:string_of_float

let assert_floats =
  assert_equal ~cmp:(List.equal equal_float) ~printer:print_list

let tests = [
  test "factorial of 0 @ task 1" (fun () -> assert_int 1 (factorial 0));
  test "factorial of 1 @ task 1" (fun () -> assert_int 1 (factorial 1));
  test "factorial of 4 @ task 1" (fun () -> assert_int 24 (factorial 4));
  test "factorial of 20 @ task 1" (fun () ->
    assert_int 2432902008176640000 (factorial 20));

  test "double factorial of 0 @ task 2" (fun () ->
    assert_int 1 (double_factorial 0));
  test "double factorial of 1 @ task 2" (fun () ->
    assert_int 1 (double_factorial 1));
  test "double factorial of 2 @ task 2" (fun () ->
    assert_int 2 (double_factorial 2));
  test "double factorial of 5 @ task 2" (fun () ->
    assert_int 15 (double_factorial 5));
  test "double factorial of 6 @ task 2" (fun () ->
    assert_int 48 (double_factorial 6));
  test "double factorial of 31 @ task 2" (fun () ->
    assert_int 191898783962510625 (double_factorial 31));

  test "limit of 0 @ task 3" (fun () -> assert_float 2. (pipers_pi 0));
  test "limit of 1 @ task 3" (fun () ->
    assert_float 2.6666666666666665 (pipers_pi 1));
  test "limit of 5 @ task 3" (fun () ->
    assert_float 3.1215007215007216 (pipers_pi 5));
  test "limit of 15 @ task 3" (fun () ->
    assert_float 3.1415797881375958 (pipers_pi 15));

  test "approximations for a limit of 0 @ task 4" (fun () ->
    assert_floats [2.] (approximations 0));
  test "approximations for a limit of 3 @ task 4" (fun () ->
    assert_floats
      [2.; 2.6666666666666665; 2.933333333333333; 3.0476190476190474]
      (approximations 3));
]

let () =
  run_test_tt_main ("pipers pie tests" >::: tests)
