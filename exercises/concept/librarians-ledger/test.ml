open OUnit2
open Librarians_ledger

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let print_list numbers =
  "[" ^ String.concat "; " (List.map string_of_int numbers) ^ "]"

let print_option = function
  | None -> "None"
  | Some number -> "Some " ^ string_of_int number

let assert_int = assert_equal ~printer:string_of_int

let assert_option = assert_equal ~printer:print_option

let assert_list = assert_equal ~printer:print_list

let tests = [
  test "balance without entries @ task 1" (fun () ->
    assert_int 70 (balance 70 []));
  test "balance after fines @ task 1" (fun () ->
    assert_int 100 (balance 50 [20; 30]));
  test "balance after fines and payments @ task 1" (fun () ->
    assert_int 40 (balance 100 [50; -200; 90]));
  test "balance below zero @ task 1" (fun () ->
    assert_int (-30) (balance 0 [20; -50]));

  test "protected balance without entries @ task 2" (fun () ->
    assert_int 70 (protected_balance 70 []));
  test "protected balance that stays above zero @ task 2" (fun () ->
    assert_int 40 (protected_balance 100 [50; -110]));
  test "payment that is too large at the end @ task 2" (fun () ->
    assert_int 0 (protected_balance 500 [100; -300; -450]));
  test "payment that is too large in the middle @ task 2" (fun () ->
    assert_int 30 (protected_balance 100 [50; -200; 30]));
  test "payment that is too large at the start @ task 2" (fun () ->
    assert_int 50 (protected_balance 0 [-10; 50]));

  test "largest entry of none @ task 3" (fun () ->
    assert_option None (largest_entry []));
  test "largest entry of one @ task 3" (fun () ->
    assert_option (Some 25) (largest_entry [25]));
  test "largest entry of several @ task 3" (fun () ->
    assert_option (Some 80) (largest_entry [20; -90; 80; 35]));
  test "largest entry when all are payments @ task 3" (fun () ->
    assert_option (Some (-10)) (largest_entry [-20; -10; -40]));

  test "highest balance without entries @ task 4" (fun () ->
    assert_int 70 (highest_balance 70 []));
  test "highest balance in the middle @ task 4" (fun () ->
    assert_int 110 (highest_balance 50 [-30; 90; -20]));
  test "highest balance at the start @ task 4" (fun () ->
    assert_int 50 (highest_balance 50 [-30; 10]));
  test "highest balance at the end @ task 4" (fun () ->
    assert_int 100 (highest_balance 0 [50; -30; 80]));

  test "running balance without entries @ task 5" (fun () ->
    assert_list [] (running_balance 70 []));
  test "running balance from zero @ task 5" (fun () ->
    assert_list [50; 20; 0; 100] (running_balance 0 [50; -30; -20; 100]));
  test "running balance from another amount @ task 5" (fun () ->
    assert_list [15; 35; 5] (running_balance 10 [5; 20; -30]));
]

let () =
  run_test_tt_main ("librarians ledger tests" >::: tests)
