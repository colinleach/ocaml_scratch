open OUnit2
open Calculator_conundrum

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _
      | Missing_operation | Unknown_operation _) as e ->
      assert_failure (Printexc.to_string e)

let assert_int = assert_equal ~printer:string_of_int

let assert_string = assert_equal ~printer:(Printf.sprintf "%S")

let print_result = function
  | Ok text -> Printf.sprintf "Ok %S" text
  | Error text -> Printf.sprintf "Error %S" text

let assert_result = assert_equal ~printer:print_result

let tests = [
  test "average of one number @ task 1" (fun () ->
    assert_int 7 (average [7]));
  test "average of several numbers @ task 1" (fun () ->
    assert_int 5 (average [2; 4; 9]));
  test "average that is rounded @ task 1" (fun () ->
    assert_int 3 (average [3; 4]));
  test "average of no numbers @ task 1" (fun () ->
    assert_raises (Failure "no numbers") (fun () -> average []));

  test "evaluate an addition @ task 2" (fun () ->
    assert_int 67 (evaluate 16 51 "+"));
  test "evaluate a multiplication @ task 2" (fun () ->
    assert_int 192 (evaluate 32 6 "*"));
  test "evaluate a division @ task 2" (fun () ->
    assert_int 128 (evaluate 512 4 "/"));
  test "evaluate a missing operation @ task 2" (fun () ->
    assert_raises Missing_operation (fun () -> evaluate 8 2 ""));
  test "evaluate an unknown operation @ task 2" (fun () ->
    assert_raises (Unknown_operation "-") (fun () -> evaluate 100 10 "-"));
  test "evaluate another unknown operation @ task 2" (fun () ->
    assert_raises (Unknown_operation "**") (fun () -> evaluate 2 3 "**"));
  test "evaluate a division by zero @ task 2" (fun () ->
    assert_raises Division_by_zero (fun () -> evaluate 512 0 "/"));

  test "calculate an addition @ task 3" (fun () ->
    assert_string "16 + 51 = 67" (calculate 16 51 "+"));
  test "calculate a multiplication @ task 3" (fun () ->
    assert_string "32 * 6 = 192" (calculate 32 6 "*"));
  test "calculate a division @ task 3" (fun () ->
    assert_string "512 / 4 = 128" (calculate 512 4 "/"));
  test "calculate a division by zero @ task 3" (fun () ->
    assert_string "Division by zero is not allowed." (calculate 512 0 "/"));
  test "calculate a multiplication by zero @ task 3" (fun () ->
    assert_string "512 * 0 = 0" (calculate 512 0 "*"));
  test "calculate does not handle a missing operation @ task 3" (fun () ->
    assert_raises Missing_operation (fun () -> calculate 8 2 ""));
  test "calculate does not handle an unknown operation @ task 3" (fun () ->
    assert_raises (Unknown_operation "%") (fun () -> calculate 8 2 "%"));

  test "try a calculation that works @ task 4" (fun () ->
    assert_result (Ok "2 * 21 = 42") (try_calculate 2 21 "*"));
  test "try a division by zero @ task 4" (fun () ->
    assert_result (Ok "Division by zero is not allowed.")
      (try_calculate 1 0 "/"));
  test "try a missing operation @ task 4" (fun () ->
    assert_result (Error "Which operation?") (try_calculate 8 2 ""));
  test "try an unknown operation @ task 4" (fun () ->
    assert_result (Error "I do not know -") (try_calculate 8 2 "-"));
]

let () =
  run_test_tt_main ("calculator conundrum tests" >::: tests)
