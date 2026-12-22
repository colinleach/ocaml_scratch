open OUnit2
open Bird_count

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

let assert_option = assert_equal ~printer:print_option

let assert_list = assert_equal ~printer:print_list

let assert_bool = assert_equal ~printer:string_of_bool

let assert_int = assert_equal ~printer:string_of_int

let tests = [
  test "today without any counts @ task 1" (fun () ->
    assert_option None (today []));
  test "today with one count @ task 1" (fun () ->
    assert_option (Some 7) (today [7]));
  test "today with several counts @ task 1" (fun () ->
    assert_option (Some 2) (today [2; 4; 11; 10; 6; 8]));

  test "first bird ever @ task 2" (fun () ->
    assert_list [1] (increment_day_count []));
  test "first bird today @ task 2" (fun () ->
    assert_list [1; 3; 5] (increment_day_count [0; 3; 5]));
  test "one more bird today @ task 2" (fun () ->
    assert_list [5; 2; 1; 0; 10] (increment_day_count [4; 2; 1; 0; 10]));

  test "day without birds when there are no counts @ task 3" (fun () ->
    assert_bool false (has_day_without_birds []));
  test "day without birds today @ task 3" (fun () ->
    assert_bool true (has_day_without_birds [0; 1; 3]));
  test "day without birds at the end @ task 3" (fun () ->
    assert_bool true (has_day_without_birds [4; 4; 0]));
  test "no day without birds @ task 3" (fun () ->
    assert_bool false (has_day_without_birds [3; 8; 1; 5]));

  test "total without any counts @ task 4" (fun () ->
    assert_int 0 (total []));
  test "total of one count @ task 4" (fun () -> assert_int 6 (total [6]));
  test "total of several counts @ task 4" (fun () ->
    assert_int 18 (total [4; 0; 9; 0; 5]));

  test "busy days without any counts @ task 5" (fun () ->
    assert_int 0 (busy_days []));
  test "no busy days @ task 5" (fun () ->
    assert_int 0 (busy_days [1; 4; 0]));
  test "five birds make a busy day @ task 5" (fun () ->
    assert_int 1 (busy_days [4; 5; 0]));
  test "several busy days @ task 5" (fun () ->
    assert_int 4 (busy_days [10; 6; 4; 0; 9; 5]));

  test "fix no counts @ task 6" (fun () -> assert_list [] (fix_counts []));
  test "fix one count @ task 6" (fun () -> assert_list [1] (fix_counts [0]));
  test "fix several counts @ task 6" (fun () ->
    assert_list [5; 1; 10] (fix_counts [4; 0; 9]));
]

let () =
  run_test_tt_main ("bird count tests" >::: tests)
