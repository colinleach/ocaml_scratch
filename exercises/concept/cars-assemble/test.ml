open OUnit2
open Cars_assemble

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let assert_int = assert_equal ~printer:string_of_int

let assert_float =
  assert_equal ~cmp:(cmp_float ~epsilon:1e-9) ~printer:string_of_float

let tests = [
  test "success rate at speed 0 @ task 1" (fun () ->
    assert_float 0. (success_rate 0));
  test "success rate at speed 1 @ task 1" (fun () ->
    assert_float 1. (success_rate 1));
  test "success rate at speed 4 @ task 1" (fun () ->
    assert_float 1. (success_rate 4));
  test "success rate at speed 5 @ task 1" (fun () ->
    assert_float 0.9 (success_rate 5));
  test "success rate at speed 8 @ task 1" (fun () ->
    assert_float 0.9 (success_rate 8));
  test "success rate at speed 9 @ task 1" (fun () ->
    assert_float 0.8 (success_rate 9));
  test "success rate at speed 10 @ task 1" (fun () ->
    assert_float 0.77 (success_rate 10));

  test "production rate at speed 0 @ task 2" (fun () ->
    assert_float 0. (production_rate_per_hour 0));
  test "production rate at speed 1 @ task 2" (fun () ->
    assert_float 221. (production_rate_per_hour 1));
  test "production rate at speed 4 @ task 2" (fun () ->
    assert_float 884. (production_rate_per_hour 4));
  test "production rate at speed 6 @ task 2" (fun () ->
    assert_float 1193.4 (production_rate_per_hour 6));
  test "production rate at speed 8 @ task 2" (fun () ->
    assert_float 1591.2 (production_rate_per_hour 8));
  test "production rate at speed 9 @ task 2" (fun () ->
    assert_float 1591.2 (production_rate_per_hour 9));
  test "production rate at speed 10 @ task 2" (fun () ->
    assert_float 1701.7 (production_rate_per_hour 10));

  test "working items at speed 0 @ task 3" (fun () ->
    assert_int 0 (working_items_per_minute 0));
  test "working items at speed 1 @ task 3" (fun () ->
    assert_int 3 (working_items_per_minute 1));
  test "working items at speed 4 @ task 3" (fun () ->
    assert_int 14 (working_items_per_minute 4));
  test "working items at speed 5 @ task 3" (fun () ->
    assert_int 16 (working_items_per_minute 5));
  test "working items at speed 6 @ task 3" (fun () ->
    assert_int 19 (working_items_per_minute 6));
  test "working items at speed 8 @ task 3" (fun () ->
    assert_int 26 (working_items_per_minute 8));
  test "working items at speed 9 @ task 3" (fun () ->
    assert_int 26 (working_items_per_minute 9));
  test "working items at speed 10 @ task 3" (fun () ->
    assert_int 28 (working_items_per_minute 10));
]

let () =
  run_test_tt_main ("cars assemble tests" >::: tests)
