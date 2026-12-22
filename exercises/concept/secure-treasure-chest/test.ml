open OUnit2
open Secure_treasure_chest

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let print_option print = function
  | None -> "None"
  | Some value -> "Some " ^ print value

let assert_string_option =
  assert_equal ~printer:(print_option (Printf.sprintf "%S"))

let assert_int_option = assert_equal ~printer:(print_option string_of_int)

let is_some = function
  | Some _ -> true
  | None -> false

let assert_accepted option =
  assert_bool "expected Some, but got None" (is_some option)

let assert_refused option =
  assert_bool "expected None, but got Some" (not (is_some option))

let get_some = function
  | Some value -> value
  | None -> assert_failure "expected Some, but got None"

let chest password treasure =
  create_chest (get_some (create_password password)) treasure

let tests = [
  test "long password @ task 1" (fun () ->
    assert_accepted (create_password "correct horse"));
  test "password with 8 characters @ task 1" (fun () ->
    assert_accepted (create_password "12345678"));
  test "password with 7 characters @ task 1" (fun () ->
    assert_refused (create_password "1234567"));
  test "empty password @ task 1" (fun () ->
    assert_refused (create_password ""));

  test "create chests with different treasures @ task 2" (fun () ->
    ignore (chest "open sesame" "ruby");
    ignore (chest "open sesame" 100));

  test "open a chest with a string @ task 3" (fun () ->
    assert_string_option (Some "ruby")
      (get_treasure (chest "open sesame" "ruby") "open sesame"));
  test "open a chest with a number @ task 3" (fun () ->
    assert_int_option (Some 100)
      (get_treasure (chest "open sesame" 100) "open sesame"));
  test "open a chest with the wrong password @ task 3" (fun () ->
    assert_int_option None
      (get_treasure (chest "open sesame" 100) "open sesami"));

  test "replace a treasure @ task 4" (fun () ->
    let new_chest =
      get_some
        (replace_treasure (chest "open sesame" "ruby") "open sesame" "opal")
    in
    assert_string_option (Some "opal") (get_treasure new_chest "open sesame"));
  test "replace a treasure with the wrong password @ task 4" (fun () ->
    assert_refused
      (replace_treasure (chest "open sesame" "ruby") "12345678" "opal"));

  test "change a password @ task 5" (fun () ->
    let new_chest =
      get_some
        (change_password (chest "open sesame" "ruby") "open sesame" "12345678")
    in
    assert_string_option (Some "ruby") (get_treasure new_chest "12345678");
    assert_string_option None (get_treasure new_chest "open sesame"));
  test "change a password with the wrong one @ task 5" (fun () ->
    assert_refused
      (change_password (chest "open sesame" "ruby") "12345678" "12345678"));
  test "change a password to one that is too short @ task 5" (fun () ->
    assert_refused
      (change_password (chest "open sesame" "ruby") "open sesame" "1234567"));
]

let () =
  run_test_tt_main ("secure treasure chest tests" >::: tests)
