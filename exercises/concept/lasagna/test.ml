open OUnit2
open Lasagna

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | OUnitTest.OUnit_failure _ as e -> raise e
    | Failure message -> assert_failure message
    | e -> assert_failure (Base.Exn.to_string e)

let assert_int = assert_equal ~printer:string_of_int

let tests = [
  test "expected minutes in oven @ task 1" (fun () ->
    assert_int 40 expected_minutes_in_oven);

  test "remaining minutes after 25 minutes @ task 2" (fun () ->
    assert_int 15 (remaining_minutes_in_oven 25));
  test "remaining minutes before baking starts @ task 2" (fun () ->
    assert_int 40 (remaining_minutes_in_oven 0));
  test "no remaining minutes when done @ task 2" (fun () ->
    assert_int 0 (remaining_minutes_in_oven 40));
  test "remaining minutes after 30 minutes @ task 2" (fun () ->
    assert_int 10 (remaining_minutes_in_oven 30));

  test "preparation time for one layer @ task 3" (fun () ->
    assert_int 2 (preparation_time_in_minutes 1));
  test "preparation time for two layers @ task 3" (fun () ->
    assert_int 4 (preparation_time_in_minutes 2));
  test "preparation time for four layers @ task 3" (fun () ->
    assert_int 8 (preparation_time_in_minutes 4));
  test "preparation time for no layers @ task 3" (fun () ->
    assert_int 0 (preparation_time_in_minutes 0));

  test "total time for one layer @ task 4" (fun () ->
    assert_int 32 (total_time_in_minutes 1 30));
  test "total time for three layers @ task 4" (fun () ->
    assert_int 26 (total_time_in_minutes 3 20));
  test "total time for four layers @ task 4" (fun () ->
    assert_int 16 (total_time_in_minutes 4 8));
  test "total time before baking starts @ task 4" (fun () ->
    assert_int 6 (total_time_in_minutes 3 0));
]

let () =
  run_test_tt_main ("lasagna tests" >::: tests)
