open OUnit2
open Elyses_enchantments

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | OUnitTest.OUnit_failure _ as e -> raise e
    | Failure message -> assert_failure message
    | e -> assert_failure (Base.Exn.to_string e)

let print_stack stack =
  "[|"
  ^ String.concat "; " (List.map string_of_int (Array.to_list stack))
  ^ "|]"

let print_option = function
  | None -> "None"
  | Some number -> "Some " ^ string_of_int number

let assert_int = assert_equal ~printer:string_of_int

let assert_bool = assert_equal ~printer:string_of_bool

let assert_option = assert_equal ~printer:print_option

let assert_stack = assert_equal ~printer:print_stack

let tests = [
  test "get the card at the bottom @ task 1" (fun () ->
    assert_int 5 (get_card [|5; 2; 4; 1|] 0));
  test "get a card in the middle @ task 1" (fun () ->
    assert_int 4 (get_card [|5; 2; 4; 1|] 2));
  test "get the card at the top @ task 1" (fun () ->
    assert_int 1 (get_card [|5; 2; 4; 1|] 3));

  test "set the card at the bottom @ task 2" (fun () ->
    let stack = [|1; 2; 4; 1|] in
    set_card stack 0 7;
    assert_stack [|7; 2; 4; 1|] stack);
  test "set a card in the middle @ task 2" (fun () ->
    let stack = [|1; 2; 4; 1|] in
    set_card stack 2 6;
    assert_stack [|1; 2; 6; 1|] stack);
  test "set the card at the top @ task 2" (fun () ->
    let stack = [|1; 2; 4; 1|] in
    set_card stack 3 9;
    assert_stack [|1; 2; 4; 9|] stack);

  test "make a stack of three cards @ task 3" (fun () ->
    assert_stack [|7; 7; 7|] (make_stack 7 3));
  test "make an empty stack @ task 3" (fun () ->
    assert_stack [||] (make_stack 7 0));

  test "enchant a stack @ task 4" (fun () ->
    assert_stack [|2; 4; 8; 2|] (enchant [|1; 2; 4; 1|]));
  test "enchant an empty stack @ task 4" (fun () ->
    assert_stack [||] (enchant [||]));
  test "enchanting does not change the old stack @ task 4" (fun () ->
    let stack = [|3; 5|] in
    assert_stack [|6; 10|] (enchant stack);
    assert_stack [|3; 5|] stack);

  test "swap the top and the bottom @ task 5" (fun () ->
    let stack = [|5; 9; 7; 1|] in
    swap_top_and_bottom stack;
    assert_stack [|1; 9; 7; 5|] stack);
  test "swap two cards @ task 5" (fun () ->
    let stack = [|2; 8|] in
    swap_top_and_bottom stack;
    assert_stack [|8; 2|] stack);
  test "swap a single card @ task 5" (fun () ->
    let stack = [|6|] in
    swap_top_and_bottom stack;
    assert_stack [|6|] stack);

  test "find a card @ task 6" (fun () ->
    assert_option (Some 2) (find_card [|5; 9; 7; 1|] 7));
  test "find a card at the bottom @ task 6" (fun () ->
    assert_option (Some 0) (find_card [|5; 9; 7; 1|] 5));
  test "find a card that is there twice @ task 6" (fun () ->
    assert_option (Some 1) (find_card [|5; 9; 7; 9|] 9));
  test "find a card that is not there @ task 6" (fun () ->
    assert_option None (find_card [|5; 9; 7; 1|] 10));

  test "total of a stack @ task 7" (fun () ->
    assert_int 8 (stack_total [|1; 2; 4; 1|]));
  test "total of an empty stack @ task 7" (fun () ->
    assert_int 0 (stack_total [||]));

  test "swap two cards by their values @ task 8" (fun () ->
    let stack = [|5; 9; 7; 1|] in
    assert_bool true (swap_cards stack 9 1);
    assert_stack [|5; 1; 7; 9|] stack);
  test "swap cards that are there twice @ task 8" (fun () ->
    let stack = [|5; 9; 5; 9|] in
    assert_bool true (swap_cards stack 9 5);
    assert_stack [|9; 5; 5; 9|] stack);
  test "swap when the first card is not there @ task 8" (fun () ->
    let stack = [|5; 9; 7; 1|] in
    assert_bool false (swap_cards stack 10 5);
    assert_stack [|5; 9; 7; 1|] stack);
  test "swap when the second card is not there @ task 8" (fun () ->
    let stack = [|5; 9; 7; 1|] in
    assert_bool false (swap_cards stack 5 10);
    assert_stack [|5; 9; 7; 1|] stack);
]

let () =
  run_test_tt_main ("elyses enchantments tests" >::: tests)
