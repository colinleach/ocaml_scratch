open OUnit2
open Lillys_lasagna_leftovers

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

let assert_string = assert_equal ~printer:(Printf.sprintf "%S")

let tests = [
  test "preparation time without layers @ task 1" (fun () ->
    assert_int 0 (preparation_time []));
  test "preparation time of three layers @ task 1" (fun () ->
    assert_int 57 (preparation_time ["sauce"; "cheese"; "macaroni"]));
  test "preparation time with quick layers @ task 1" (fun () ->
    assert_int 10
      (preparation_time ~minutes_per_layer:5 ["sauce"; "cheese"]));

  test "minutes in the oven without a style @ task 2" (fun () ->
    assert_int 337 (expected_minutes_in_oven ()));
  test "minutes in the oven for the normal style @ task 2" (fun () ->
    assert_int 337 (expected_minutes_in_oven ~style:Normal ()));
  test "minutes in the oven for the very short style @ task 2" (fun () ->
    assert_int 137 (expected_minutes_in_oven ~style:Very_short ()));
  test "minutes in the oven for the shorter style @ task 2" (fun () ->
    assert_int 237 (expected_minutes_in_oven ~style:Shorter ()));
  test "minutes in the oven for the longer style @ task 2" (fun () ->
    assert_int 437 (expected_minutes_in_oven ~style:Longer ()));
  test "minutes in the oven for the very long style @ task 2" (fun () ->
    assert_int 537 (expected_minutes_in_oven ~style:Very_long ()));

  test "remaining minutes without a style @ task 3" (fun () ->
    assert_int 237 (remaining_minutes_in_oven 100));
  test "remaining minutes for the longer style @ task 3" (fun () ->
    assert_int 337 (remaining_minutes_in_oven ~style:Longer 100));
  test "remaining minutes for the very short style @ task 3" (fun () ->
    assert_int 0 (remaining_minutes_in_oven ~style:Very_short 137));

  test "split with both numbers of containers @ task 4" (fun () ->
    assert_int 5 (split_leftovers ~human:10 ~alien:5 20));
  test "split with the numbers in another order @ task 4" (fun () ->
    assert_int 8 (split_leftovers 20 ~alien:9 ~human:3));
  test "split with only the human's containers @ task 4" (fun () ->
    assert_int 6 (split_leftovers ~human:4 20));
  test "split with only the alien's containers @ task 4" (fun () ->
    assert_int 9 (split_leftovers ~alien:1 20));
  test "split without numbers of containers @ task 4" (fun () ->
    assert_int 0 (split_leftovers 20));

  test "describe leftovers without a weight @ task 5" (fun () ->
    assert_string "Just split it" (describe_leftovers ()));
  test "describe leftovers with containers, but without a weight @ task 5"
    (fun () ->
    assert_string "Just split it" (describe_leftovers ~human:5 ~alien:5 ()));
  test "describe no leftovers @ task 5" (fun () ->
    assert_string "Someone was hungry" (describe_leftovers ~weight:0 ()));
  test "describe leftovers with all numbers @ task 5" (fun () ->
    assert_string "13 left over"
      (describe_leftovers ~human:5 ~alien:2 ~weight:20 ()));
  test "describe leftovers with only a weight @ task 5" (fun () ->
    assert_string "5 left over" (describe_leftovers ~weight:25 ()));
  test "describe leftovers without the alien's containers @ task 5" (fun () ->
    assert_string "7 left over" (describe_leftovers ~human:3 ~weight:20 ()));
]

let () =
  run_test_tt_main ("lillys lasagna leftovers tests" >::: tests)
