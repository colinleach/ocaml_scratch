open OUnit2
open Election_day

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

let assert_counters (expected1, expected2) (counter1, counter2) =
  assert_equal
    ~printer:(fun (votes1, votes2) -> Printf.sprintf "%d and %d" votes1 votes2)
    (expected1, expected2) (!counter1, !counter2)

let tests = [
  test "new counter without votes @ task 1" (fun () ->
    assert_int 0 !(new_vote_counter 0));
  test "new counter with votes @ task 1" (fun () ->
    assert_int 12 !(new_vote_counter 12));
  test "each new counter is a different one @ task 1" (fun () ->
    let counter1 = new_vote_counter 3 in
    let counter2 = new_vote_counter 3 in
    counter1 := 5;
    assert_int 3 !counter2);

  test "votes in a counter @ task 2" (fun () ->
    assert_int 7 (vote_count (Some (ref 7))));
  test "votes without a counter @ task 2" (fun () ->
    assert_int 0 (vote_count None));

  test "add votes to an empty counter @ task 3" (fun () ->
    let counter = ref 0 in
    add_votes counter 3;
    assert_int 3 !counter);
  test "add votes twice @ task 3" (fun () ->
    let counter = ref 3 in
    add_votes counter 2;
    add_votes counter 10;
    assert_int 15 !counter);

  test "move a vote @ task 4" (fun () ->
    let from = ref 5 in
    let into = ref 8 in
    move_vote from into;
    assert_counters (4, 9) (from, into));
  test "move the last vote @ task 4" (fun () ->
    let from = ref 1 in
    let into = ref 0 in
    move_vote from into;
    assert_counters (0, 1) (from, into));
  test "no vote to move @ task 4" (fun () ->
    let from = ref 0 in
    let into = ref 8 in
    move_vote from into;
    assert_counters (0, 8) (from, into));

  test "display a result @ task 5" (fun () ->
    assert_string "Mary (32)" (display_result "Mary" (ref 32)));
  test "display a result after another vote @ task 5" (fun () ->
    let counter = ref 9 in
    counter := 10;
    assert_string "Peter (10)" (display_result "Peter" counter));

  test "close a counter @ task 6" (fun () ->
    let counter = ref 42 in
    let votes = close_counter counter in
    assert_int 42 votes;
    assert_int 0 !counter);
  test "close a counter twice @ task 6" (fun () ->
    let counter = ref 42 in
    let first = close_counter counter in
    let second = close_counter counter in
    assert_int 42 first;
    assert_int 0 second);
]

let () =
  run_test_tt_main ("election day tests" >::: tests)
