open OUnit2
open Annalyns_infiltration

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let assert_bool = assert_equal ~printer:string_of_bool

let tests = [
  test "no fast attack while the knight is awake @ task 1" (fun () ->
    assert_bool false (can_fast_attack true));
  test "fast attack while the knight sleeps @ task 1" (fun () ->
    assert_bool true (can_fast_attack false));

  test "spy with nobody awake @ task 2" (fun () ->
    assert_bool false (can_spy false false false));
  test "spy with prisoner awake @ task 2" (fun () ->
    assert_bool true (can_spy false false true));
  test "spy with archer awake @ task 2" (fun () ->
    assert_bool true (can_spy false true false));
  test "spy with archer and prisoner awake @ task 2" (fun () ->
    assert_bool true (can_spy false true true));
  test "spy with knight awake @ task 2" (fun () ->
    assert_bool true (can_spy true false false));
  test "spy with knight and prisoner awake @ task 2" (fun () ->
    assert_bool true (can_spy true false true));
  test "spy with knight and archer awake @ task 2" (fun () ->
    assert_bool true (can_spy true true false));
  test "spy with knight, archer and prisoner awake @ task 2" (fun () ->
    assert_bool true (can_spy true true true));

  test "signal with nobody awake @ task 3" (fun () ->
    assert_bool false (can_signal_prisoner false false));
  test "signal with prisoner awake @ task 3" (fun () ->
    assert_bool true (can_signal_prisoner false true));
  test "signal with archer awake @ task 3" (fun () ->
    assert_bool false (can_signal_prisoner true false));
  test "signal with archer and prisoner awake @ task 3" (fun () ->
    assert_bool false (can_signal_prisoner true true));

  test "free without the dog, nobody awake @ task 4" (fun () ->
    assert_bool false (can_free_prisoner false false false false));
  test "free without the dog, prisoner awake @ task 4" (fun () ->
    assert_bool true (can_free_prisoner false false true false));
  test "free without the dog, archer awake @ task 4" (fun () ->
    assert_bool false (can_free_prisoner false true false false));
  test "free without the dog, archer and prisoner awake @ task 4" (fun () ->
    assert_bool false (can_free_prisoner false true true false));
  test "free without the dog, knight awake @ task 4" (fun () ->
    assert_bool false (can_free_prisoner true false false false));
  test "free without the dog, knight and prisoner awake @ task 4" (fun () ->
    assert_bool false (can_free_prisoner true false true false));
  test "free without the dog, knight and archer awake @ task 4" (fun () ->
    assert_bool false (can_free_prisoner true true false false));
  test "free without the dog, knight, archer and prisoner awake @ task 4" (fun () ->
    assert_bool false (can_free_prisoner true true true false));
  test "free with the dog, nobody awake @ task 4" (fun () ->
    assert_bool true (can_free_prisoner false false false true));
  test "free with the dog, prisoner awake @ task 4" (fun () ->
    assert_bool true (can_free_prisoner false false true true));
  test "free with the dog, archer awake @ task 4" (fun () ->
    assert_bool false (can_free_prisoner false true false true));
  test "free with the dog, archer and prisoner awake @ task 4" (fun () ->
    assert_bool false (can_free_prisoner false true true true));
  test "free with the dog, knight awake @ task 4" (fun () ->
    assert_bool true (can_free_prisoner true false false true));
  test "free with the dog, knight and prisoner awake @ task 4" (fun () ->
    assert_bool true (can_free_prisoner true false true true));
  test "free with the dog, knight and archer awake @ task 4" (fun () ->
    assert_bool false (can_free_prisoner true true false true));
  test "free with the dog, knight, archer and prisoner awake @ task 4" (fun () ->
    assert_bool false (can_free_prisoner true true true true));
]

let () =
  run_test_tt_main ("annalyns infiltration tests" >::: tests)
