open OUnit2
open Lucas_numbers

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let print_numbers numbers =
  "[" ^ String.concat "; " (List.map string_of_int numbers) ^ "]"

let assert_numbers = assert_equal ~printer:print_numbers

let assert_int = assert_equal ~printer:string_of_int

let take count sequence =
  Base.Sequence.to_list (Base.Sequence.take sequence count)

let tests = [
  test "sequence that starts with 2 and 1 @ task 1" (fun () ->
    assert_numbers [2; 1; 3; 4; 7; 11] (take 6 (make_sequence 2 1)));
  test "sequence that starts with 0 and 1 @ task 1" (fun () ->
    assert_numbers [0; 1; 1; 2; 3; 5; 8; 13] (take 8 (make_sequence 0 1)));
  test "sequence that starts with 5 and -3 @ task 1" (fun () ->
    assert_numbers [5; -3; 2; -1; 1; 0; 1] (take 7 (make_sequence 5 (-3))));

  test "no Lucas numbers @ task 2" (fun () ->
    assert_numbers [] (first_lucas_numbers 0));
  test "one Lucas number @ task 2" (fun () ->
    assert_numbers [2] (first_lucas_numbers 1));
  test "ten Lucas numbers @ task 2" (fun () ->
    assert_numbers [2; 1; 3; 4; 7; 11; 18; 29; 47; 76]
      (first_lucas_numbers 10));

  test "Lucas number at position 0 @ task 3" (fun () ->
    assert_int 2 (lucas_number 0));
  test "Lucas number at position 5 @ task 3" (fun () ->
    assert_int 11 (lucas_number 5));
  test "Lucas number at position 50 @ task 3" (fun () ->
    assert_int 28143753123 (lucas_number 50));

  test "Lucas numbers below 3 @ task 4" (fun () ->
    assert_numbers [2; 1] (lucas_numbers_below 3));
  test "Lucas numbers below 29 @ task 4" (fun () ->
    assert_numbers [2; 1; 3; 4; 7; 11; 18] (lucas_numbers_below 29));
  test "Lucas numbers below 30 @ task 4" (fun () ->
    assert_numbers [2; 1; 3; 4; 7; 11; 18; 29] (lucas_numbers_below 30));

  test "no even Lucas numbers @ task 5" (fun () ->
    assert_numbers [] (even_lucas_numbers 0));
  test "three even Lucas numbers @ task 5" (fun () ->
    assert_numbers [2; 4; 18] (even_lucas_numbers 3));
  test "six even Lucas numbers @ task 5" (fun () ->
    assert_numbers [2; 4; 18; 76; 322; 1364] (even_lucas_numbers 6));
]

let () =
  run_test_tt_main ("lucas numbers tests" >::: tests)
