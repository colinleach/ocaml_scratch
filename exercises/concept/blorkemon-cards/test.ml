open OUnit2
open Blorkemon_cards

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let print_card card =
  Printf.sprintf "{ monster = %S; power = %d; shiny = %b }" card.monster
    card.power card.shiny

let print_cards cards =
  "[" ^ String.concat "; " (List.map print_card cards) ^ "]"

let print_option = function
  | None -> "None"
  | Some card -> "Some " ^ print_card card

let print_sign sign =
  if sign < 0 then "a negative number"
  else if sign > 0 then "a positive number"
  else "0"

let same_sign a b = compare a 0 = compare b 0

let assert_sign = assert_equal ~cmp:same_sign ~printer:print_sign

let assert_option = assert_equal ~printer:print_option

let assert_cards = assert_equal ~printer:print_cards

let assert_string = assert_equal ~printer:(Printf.sprintf "%S")

let newthree = { monster = "Newthree"; power = 120; shiny = false }

let scientuna = { monster = "Scientuna"; power = 6; shiny = true }

let bitterfree = { monster = "Bitterfree"; power = 12; shiny = false }

let scientuna2 = { monster = "Scientuna"; power = 12; shiny = true }

let newthree2 = { monster = "Newthree"; power = 12; shiny = true }

let phoenix = { monster = "Phoenix"; power = 80; shiny = true }

let tests = [
  test "more power @ task 1" (fun () ->
    assert_sign 1 (compare_power newthree scientuna));
  test "less power @ task 1" (fun () ->
    assert_sign (-1) (compare_power scientuna bitterfree));
  test "the same power @ task 1" (fun () ->
    assert_sign 0 (compare_power bitterfree scientuna2));

  test "strongest of no cards @ task 2" (fun () ->
    assert_option None (strongest_card []));
  test "strongest of one card @ task 2" (fun () ->
    assert_option (Some scientuna) (strongest_card [scientuna]));
  test "strongest of several cards @ task 2" (fun () ->
    assert_option (Some newthree)
      (strongest_card [scientuna; bitterfree; newthree; phoenix]));

  test "sort no cards by monster @ task 3" (fun () ->
    assert_cards [] (sort_by_monster []));
  test "sort two cards by monster @ task 3" (fun () ->
    assert_cards [newthree; scientuna] (sort_by_monster [scientuna; newthree]));
  test "sort several cards by monster @ task 3" (fun () ->
    assert_cards [bitterfree; newthree; phoenix; scientuna]
      (sort_by_monster [newthree; scientuna; phoenix; bitterfree]));

  test "shiny cards are cooler @ task 4" (fun () ->
    assert_cards [scientuna; newthree]
      (sort_by_coolness [newthree; scientuna]));
  test "shiny cards with more power are cooler @ task 4" (fun () ->
    assert_cards [phoenix; scientuna2; scientuna]
      (sort_by_coolness [scientuna; phoenix; scientuna2]));
  test "sort shiny cards and others by coolness @ task 4" (fun () ->
    assert_cards [phoenix; scientuna; newthree; bitterfree]
      (sort_by_coolness [bitterfree; scientuna; newthree; phoenix]));

  test "more shiny power through power @ task 5" (fun () ->
    assert_sign 1 (compare_shiny_power newthree scientuna));
  test "more shiny power through shininess @ task 5" (fun () ->
    assert_sign 1 (compare_shiny_power scientuna2 bitterfree));
  test "less shiny power through power @ task 5" (fun () ->
    assert_sign (-1) (compare_shiny_power scientuna bitterfree));
  test "less shiny power through shininess @ task 5" (fun () ->
    assert_sign (-1) (compare_shiny_power bitterfree scientuna2));
  test "the same shiny power @ task 5" (fun () ->
    assert_sign 0 (compare_shiny_power scientuna2 newthree2));

  test "the first monster wins @ task 6" (fun () ->
    assert_string "Newthree" (expected_winner newthree phoenix));
  test "the second monster wins @ task 6" (fun () ->
    assert_string "Phoenix" (expected_winner scientuna phoenix));
  test "a shiny monster wins @ task 6" (fun () ->
    assert_string "Scientuna" (expected_winner bitterfree scientuna2));
  test "too close to call @ task 6" (fun () ->
    assert_string "too close to call" (expected_winner scientuna2 newthree2));
]

let () =
  run_test_tt_main ("blorkemon cards tests" >::: tests)
