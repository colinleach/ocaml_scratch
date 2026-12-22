open OUnit2
open Blackjack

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

let tests = [
  test "value of ace @ task 1" (fun () ->
    assert_int 11 (card_value "ace"));
  test "value of two @ task 1" (fun () ->
    assert_int 2 (card_value "two"));
  test "value of three @ task 1" (fun () ->
    assert_int 3 (card_value "three"));
  test "value of four @ task 1" (fun () ->
    assert_int 4 (card_value "four"));
  test "value of five @ task 1" (fun () ->
    assert_int 5 (card_value "five"));
  test "value of six @ task 1" (fun () ->
    assert_int 6 (card_value "six"));
  test "value of seven @ task 1" (fun () ->
    assert_int 7 (card_value "seven"));
  test "value of eight @ task 1" (fun () ->
    assert_int 8 (card_value "eight"));
  test "value of nine @ task 1" (fun () ->
    assert_int 9 (card_value "nine"));
  test "value of ten @ task 1" (fun () ->
    assert_int 10 (card_value "ten"));
  test "value of jack @ task 1" (fun () ->
    assert_int 10 (card_value "jack"));
  test "value of queen @ task 1" (fun () ->
    assert_int 10 (card_value "queen"));
  test "value of king @ task 1" (fun () ->
    assert_int 10 (card_value "king"));
  test "value of an unknown card @ task 1" (fun () ->
    assert_int 0 (card_value "joker"));

  test "name of a hand worth 22 @ task 2" (fun () ->
    assert_string "pair of aces" (hand_name 22));
  test "name of a hand worth 21 @ task 2" (fun () ->
    assert_string "blackjack" (hand_name 21));
  test "name of a hand worth 20 @ task 2" (fun () ->
    assert_string "strong" (hand_name 20));
  test "name of a hand worth 17 @ task 2" (fun () ->
    assert_string "strong" (hand_name 17));
  test "name of a hand worth 16 @ task 2" (fun () ->
    assert_string "medium" (hand_name 16));
  test "name of a hand worth 12 @ task 2" (fun () ->
    assert_string "medium" (hand_name 12));
  test "name of a hand worth 11 @ task 2" (fun () ->
    assert_string "weak" (hand_name 11));
  test "name of a hand worth 4 @ task 2" (fun () ->
    assert_string "weak" (hand_name 4));

  test "pair of aces @ task 3" (fun () ->
    assert_string "P" (first_turn "ace" "ace" "jack"));
  test "pair of aces against an ace @ task 3" (fun () ->
    assert_string "P" (first_turn "ace" "ace" "ace"));
  test "blackjack against a five @ task 3" (fun () ->
    assert_string "W" (first_turn "ace" "king" "five"));
  test "blackjack against a nine @ task 3" (fun () ->
    assert_string "W" (first_turn "queen" "ace" "nine"));
  test "blackjack against a ten @ task 3" (fun () ->
    assert_string "S" (first_turn "ace" "ten" "ten"));
  test "blackjack against a king @ task 3" (fun () ->
    assert_string "S" (first_turn "ace" "jack" "king"));
  test "blackjack against an ace @ task 3" (fun () ->
    assert_string "S" (first_turn "king" "ace" "ace"));
  test "twenty against an ace @ task 3" (fun () ->
    assert_string "S" (first_turn "ten" "king" "ace"));
  test "seventeen against a nine @ task 3" (fun () ->
    assert_string "S" (first_turn "ten" "seven" "nine"));
  test "ace and six against a two @ task 3" (fun () ->
    assert_string "S" (first_turn "ace" "six" "two"));
  test "sixteen against a six @ task 3" (fun () ->
    assert_string "S" (first_turn "ten" "six" "six"));
  test "sixteen against a seven @ task 3" (fun () ->
    assert_string "H" (first_turn "ten" "six" "seven"));
  test "twelve against a two @ task 3" (fun () ->
    assert_string "S" (first_turn "ten" "two" "two"));
  test "twelve against an ace @ task 3" (fun () ->
    assert_string "H" (first_turn "eight" "four" "ace"));
  test "fifteen against an ace @ task 3" (fun () ->
    assert_string "H" (first_turn "five" "queen" "ace"));
  test "eleven against a six @ task 3" (fun () ->
    assert_string "H" (first_turn "eight" "three" "six"));
  test "eleven against an ace @ task 3" (fun () ->
    assert_string "H" (first_turn "five" "six" "ace"));
  test "four against a five @ task 3" (fun () ->
    assert_string "H" (first_turn "two" "two" "five"));
]

let () =
  run_test_tt_main ("blackjack tests" >::: tests)
