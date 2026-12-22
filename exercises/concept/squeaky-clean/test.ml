open OUnit2
open Squeaky_clean

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | OUnitTest.OUnit_failure _ as e -> raise e
    | Failure message -> assert_failure message
    | e -> assert_failure (Base.Exn.to_string e)

let assert_string = assert_equal ~printer:(Printf.sprintf "%S")

let assert_bool = assert_equal ~printer:string_of_bool

let tests = [
  test "replace one hyphen @ task 1" (fun () ->
    assert_string "user_name" (replace_hyphens "user-name"));
  test "replace several hyphens @ task 1" (fun () ->
    assert_string "_a__b_" (replace_hyphens "-a--b-"));
  test "no hyphens to replace @ task 1" (fun () ->
    assert_string "name 1" (replace_hyphens "name 1"));
  test "replace hyphens in an empty string @ task 1" (fun () ->
    assert_string "" (replace_hyphens ""));

  test "remove spaces @ task 2" (fun () ->
    assert_string "username" (remove_whitespace "  user name "));
  test "remove tabs and new lines @ task 2" (fun () ->
    assert_string "username" (remove_whitespace "user\t\nname\n"));
  test "no whitespace to remove @ task 2" (fun () ->
    assert_string "user_name" (remove_whitespace "user_name"));

  test "one capital letter @ task 3" (fun () ->
    assert_string "user_name" (camel_to_snake "userName"));
  test "several capital letters @ task 3" (fun () ->
    assert_string "first_user_name" (camel_to_snake "firstUserName"));
  test "capital letters next to each other @ task 3" (fun () ->
    assert_string "user_i_d" (camel_to_snake "userID"));
  test "capital letter at the start @ task 3" (fun () ->
    assert_string "_user_name" (camel_to_snake "UserName"));
  test "no capital letters @ task 3" (fun () ->
    assert_string "user1" (camel_to_snake "user1"));

  test "the first and last small letters are allowed @ task 4" (fun () ->
    assert_bool true (is_allowed 'a' && is_allowed 'z'));
  test "a small letter is allowed @ task 4" (fun () ->
    assert_bool true (is_allowed 'm'));
  test "an underscore is allowed @ task 4" (fun () ->
    assert_bool true (is_allowed '_'));
  test "a question mark is allowed @ task 4" (fun () ->
    assert_bool true (is_allowed '?'));
  test "a digit is not allowed @ task 4" (fun () ->
    assert_bool false (is_allowed '7'));
  test "a capital letter is not allowed @ task 4" (fun () ->
    assert_bool false (is_allowed 'B'));
  test "other punctuation is not allowed @ task 4" (fun () ->
    assert_bool false (is_allowed '!' || is_allowed '-' || is_allowed ' '));

  test "clean a name that is clean @ task 5" (fun () ->
    assert_string "is_empty?" (clean "is_empty?"));
  test "clean an empty string @ task 5" (fun () -> assert_string "" (clean ""));
  test "clean a name with digits @ task 5" (fun () ->
    assert_string "user_name" (clean "1user2_name3"));
  test "clean a name with everything @ task 5" (fun () ->
    assert_string "ab_cd_" (clean "  a2b Cd-! "));
  test "clean a name with nothing allowed @ task 5" (fun () ->
    assert_string "" (clean " 42! "));
]

let () =
  run_test_tt_main ("squeaky clean tests" >::: tests)
