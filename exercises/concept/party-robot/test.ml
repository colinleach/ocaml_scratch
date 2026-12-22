open OUnit2
open Party_robot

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

let tests = [
  test "welcome Christiane @ task 1" (fun () ->
    assert_string "Welcome to my party, Christiane!" (welcome "Christiane"));
  test "welcome a guest with two names @ task 1" (fun () ->
    assert_string "Welcome to my party, Xuân Jing!" (welcome "Xuân Jing"));

  test "birthday of a grown-up @ task 2" (fun () ->
    assert_string "Happy birthday Frank! You are now 58 years old!"
      (happy_birthday "Frank" 58));
  test "birthday of a child @ task 2" (fun () ->
    assert_string "Happy birthday Qwerty! You are now 9 years old!"
      (happy_birthday "Qwerty" 9));

  test "short name and small table number @ task 3" (fun () ->
    assert_string "Frank       |  27" (guest_line "Frank" 27));
  test "table number of one digit @ task 3" (fun () ->
    assert_string "Christiane  |   4" (guest_line "Christiane" 4));
  test "name and number that fill their columns @ task 3" (fun () ->
    assert_string "Maximilianus|1234" (guest_line "Maximilianus" 1234));

  test "directions to a table with two digits @ task 4" (fun () ->
    assert_string
      "Welcome to my party, Christiane!\n\
       You have been assigned to table 027. \
       Your table is on the left, exactly 23.8 meters from here.\n\
       You will be sitting next to Frank."
      (assign_table "Christiane" 27 "Frank" "on the left" 23.7834298));
  test "directions to a table with one digit @ task 4" (fun () ->
    assert_string
      "Welcome to my party, Xuân Jing!\n\
       You have been assigned to table 004. \
       Your table is by the window, exactly 9.0 meters from here.\n\
       You will be sitting next to Renée."
      (assign_table "Xuân Jing" 4 "Renée" "by the window" 9.));
  test "directions to a table with three digits @ task 4" (fun () ->
    assert_string
      "Welcome to my party, Paula!\n\
       You have been assigned to table 101. \
       Your table is straight ahead, exactly 100.1 meters from here.\n\
       You will be sitting next to Chioma."
      (assign_table "Paula" 101 "Chioma" "straight ahead" 100.123456));
]

let () =
  run_test_tt_main ("party robot tests" >::: tests)
