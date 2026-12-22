open OUnit2
open Treasure_chest

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let print_chest print chest =
  Printf.sprintf "{ password = %S; treasure = %s }" chest.password
    (print chest.treasure)

let print_option print = function
  | None -> "None"
  | Some value -> "Some " ^ print value

let print_list print values =
  "[" ^ String.concat "; " (List.map print values) ^ "]"

let quote = Printf.sprintf "%S"

let print_pair (number, text) = Printf.sprintf "(%d, %S)" number text

let numbers = { password = "123"; treasure = [1; 2; 3] }

let ruby = { password = "abc"; treasure = "ruby" }

let coins = { password = "abc"; treasure = 100 }

let tests = [
  test "make a chest with a string @ task 1" (fun () ->
    assert_equal ~printer:(print_chest quote) ruby (make_chest "abc" "ruby"));
  test "make a chest with a number @ task 1" (fun () ->
    assert_equal ~printer:(print_chest string_of_int) coins
      (make_chest "abc" 100));

  test "open a chest with a string @ task 2" (fun () ->
    assert_equal ~printer:(print_option quote) (Some "ruby")
      (get_treasure ruby "abc"));
  test "open a chest with a list @ task 2" (fun () ->
    assert_equal
      ~printer:(print_option (print_list string_of_int))
      (Some [1; 2; 3])
      (get_treasure numbers "123"));
  test "open a chest with the wrong password @ task 2" (fun () ->
    assert_equal ~printer:(print_option string_of_int) None
      (get_treasure coins "ABC"));

  test "change a treasure @ task 3" (fun () ->
    assert_equal ~printer:(print_chest string_of_int)
      { password = "abc"; treasure = 200 }
      (change_treasure coins (fun number -> 2 * number)));
  test "change a treasure into another type @ task 3" (fun () ->
    assert_equal ~printer:(print_chest string_of_int)
      { password = "123"; treasure = 3 }
      (change_treasure numbers List.length));
  test "multiply a treasure @ task 3" (fun () ->
    assert_equal
      ~printer:(print_chest (print_list quote))
      { password = "abc"; treasure = ["ruby"; "ruby"] }
      (change_treasure ruby (fun gem -> [gem; gem])));

  test "swap treasures of the same type @ task 4" (fun () ->
    let chest1, chest2 =
      swap_treasures ruby { password = "xyz"; treasure = "opal" }
    in
    assert_equal ~printer:(print_chest quote)
      { password = "abc"; treasure = "opal" }
      chest1;
    assert_equal ~printer:(print_chest quote)
      { password = "xyz"; treasure = "ruby" }
      chest2);
  test "swap treasures of different types @ task 4" (fun () ->
    let chest1, chest2 = swap_treasures numbers ruby in
    assert_equal ~printer:(print_chest quote)
      { password = "123"; treasure = "ruby" }
      chest1;
    assert_equal
      ~printer:(print_chest (print_list string_of_int))
      { password = "abc"; treasure = [1; 2; 3] }
      chest2);

  test "combine chests with the same password @ task 5" (fun () ->
    assert_equal
      ~printer:(print_option (print_chest print_pair))
      (Some { password = "abc"; treasure = (100, "ruby") })
      (combine_chests coins ruby));
  test "combine chests with different passwords @ task 5" (fun () ->
    assert_equal
      ~printer:(print_option (print_chest print_pair))
      None
      (combine_chests { coins with password = "xyz" } ruby));

  test "open several chests @ task 6" (fun () ->
    assert_equal ~printer:(print_list quote) ["ruby"; "opal"]
      (open_all
         [
           ruby;
           { password = "xyz"; treasure = "pearl" };
           { password = "abc"; treasure = "opal" };
         ]
         "abc"));
  test "open several chests with the wrong password @ task 6" (fun () ->
    assert_equal ~printer:(print_list string_of_int) []
      (open_all [coins; coins] "xyz"));
  test "open no chests @ task 6" (fun () ->
    assert_equal ~printer:(print_list quote) [] (open_all [] "abc"));
]

let () =
  run_test_tt_main ("treasure chest tests" >::: tests)
