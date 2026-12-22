open OUnit2
open High_school_sweetheart

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let assert_string = assert_equal ~printer:(Printf.sprintf "%S")

let assert_heart = assert_equal ~printer:(fun heart -> "\n" ^ heart ^ "\n")

let heart1 =
  {|     ******       ******
   **      **   **      **
 **         ** **         **
**            *            **
**                         **
**     B. M.  +  R. L.     **
 **                       **
   **                   **
     **               **
       **           **
         **       **
           **   **
             ***
              *|}

let heart2 =
  {|     ******       ******
   **      **   **      **
 **         ** **         **
**            *            **
**                         **
**     A. B.  +  C. D.     **
 **                       **
   **                   **
     **               **
       **           **
         **       **
           **   **
             ***
              *|}

let tests = [
  test "first letter of a name @ task 1" (fun () ->
    assert_string "J" (first_letter "Jane"));
  test "first letter of a name in small letters @ task 1" (fun () ->
    assert_string "r" (first_letter "robert"));
  test "first letter of a name with spaces around it @ task 1" (fun () ->
    assert_string "M" (first_letter "  Mary "));

  test "initial of a name @ task 2" (fun () ->
    assert_string "R." (initial "Robert"));
  test "initial of a name in small letters @ task 2" (fun () ->
    assert_string "J." (initial "jane"));
  test "initial of a name with spaces around it @ task 2" (fun () ->
    assert_string "M." (initial " mary  "));

  test "initials of a full name @ task 3" (fun () ->
    assert_string "L. G." (initials "Lance Green"));
  test "initials of a full name in small letters @ task 3" (fun () ->
    assert_string "A. B." (initials "ada brown"));

  test "one heart @ task 4" (fun () ->
    assert_heart heart1 (pair "Blake Miller" "Riley Lewis"));
  test "another heart @ task 4" (fun () ->
    assert_heart heart2 (pair "avery bryant" "charlie dixon"));
]

let () =
  run_test_tt_main ("high school sweetheart tests" >::: tests)
