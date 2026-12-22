open OUnit2
open Password_checker

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | OUnitTest.OUnit_failure _ as e -> raise e
    | Failure message -> assert_failure message
    | e -> assert_failure (Base.Exn.to_string e)

let rule_name = function
  | Too_short -> "Too_short"
  | No_uppercase_letter -> "No_uppercase_letter"
  | No_lowercase_letter -> "No_lowercase_letter"
  | No_digit -> "No_digit"
  | No_symbol -> "No_symbol"

let print_result print_error = function
  | Ok text -> Printf.sprintf "Ok %S" text
  | Error error -> "Error " ^ print_error error

let assert_rule = assert_equal ~printer:(print_result rule_name)

let assert_text = assert_equal ~printer:(print_result (Printf.sprintf "%S"))

let assert_string = assert_equal ~printer:(Printf.sprintf "%S")

let tests = [
  test "password of 12 characters @ task 1" (fun () ->
    assert_rule (Ok "abcdefghijkl") (check_length "abcdefghijkl"));
  test "password of 11 characters @ task 1" (fun () ->
    assert_rule (Error Too_short) (check_length "abcdefghijk"));
  test "empty password @ task 1" (fun () ->
    assert_rule (Error Too_short) (check_length ""));

  test "good password @ task 2" (fun () ->
    assert_rule (Ok "Abcdefghij5#") (check_password "Abcdefghij5#"));
  test "good password with another symbol @ task 2" (fun () ->
    assert_rule (Ok "7*sevenTimesSeven") (check_password "7*sevenTimesSeven"));
  test "good passwords with every symbol @ task 2" (fun () ->
    List.iter
      (fun symbol ->
        let password = "Abcdefghij5" ^ symbol in
        assert_rule (Ok password) (check_password password))
      ["!"; "@"; "#"; "$"; "%"; "^"; "&"; "*"]);
  test "password that is too short @ task 2" (fun () ->
    assert_rule (Error Too_short) (check_password "Abcdefgh5#"));
  test "password without an uppercase letter @ task 2" (fun () ->
    assert_rule (Error No_uppercase_letter) (check_password "abcdefghij5#"));
  test "password without a lowercase letter @ task 2" (fun () ->
    assert_rule (Error No_lowercase_letter) (check_password "ABCDEFGHIJ5#"));
  test "password without a digit @ task 2" (fun () ->
    assert_rule (Error No_digit) (check_password "Abcdefghijk#"));
  test "password without a symbol @ task 2" (fun () ->
    assert_rule (Error No_symbol) (check_password "Abcdefghijk5"));
  test "password with the wrong kind of symbol @ task 2" (fun () ->
    assert_rule (Error No_symbol) (check_password "Abcdefghij5?"));
  test "password that breaks several rules @ task 2" (fun () ->
    assert_rule (Error No_lowercase_letter) (check_password "ABCDEFGHIJKL"));
  test "short password that breaks other rules too @ task 2" (fun () ->
    assert_rule (Error Too_short) (check_password "secret"));
  test "password of digits only @ task 2" (fun () ->
    assert_rule (Error No_uppercase_letter) (check_password "123456789012"));

  test "hide a password @ task 3" (fun () ->
    assert_rule (Ok "******") (hide_password (Ok "Secret")));
  test "hide nothing when there is an error @ task 3" (fun () ->
    assert_rule (Error No_digit) (hide_password (Error No_digit)));

  test "explain nothing when there is a password @ task 4" (fun () ->
    assert_text (Ok "Secret") (explain_rule (Ok "Secret")));
  test "explain a short password @ task 4" (fun () ->
    assert_text (Error "needs at least 12 characters")
      (explain_rule (Error Too_short)));
  test "explain a missing uppercase letter @ task 4" (fun () ->
    assert_text (Error "needs an uppercase letter")
      (explain_rule (Error No_uppercase_letter)));
  test "explain a missing lowercase letter @ task 4" (fun () ->
    assert_text (Error "needs a lowercase letter")
      (explain_rule (Error No_lowercase_letter)));
  test "explain a missing digit @ task 4" (fun () ->
    assert_text (Error "needs a digit") (explain_rule (Error No_digit)));
  test "explain a missing symbol @ task 4" (fun () ->
    assert_text (Error "needs a symbol") (explain_rule (Error No_symbol)));

  test "message for a good password @ task 5" (fun () ->
    assert_string "Accepted: ************" (status_message "Abcdefghij5#"));
  test "message for a password that is too short @ task 5" (fun () ->
    assert_string "Rejected: needs at least 12 characters"
      (status_message "Abc5#"));
  test "message for a password without a digit @ task 5" (fun () ->
    assert_string "Rejected: needs a digit" (status_message "Abcdefghijk#"));
]

let () =
  run_test_tt_main ("password checker tests" >::: tests)
