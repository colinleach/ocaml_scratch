open OUnit2
open Gotta_snatch_em_all

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let print_cards cards =
  "[" ^ String.concat "; " (List.map (Printf.sprintf "%S") cards) ^ "]"

let assert_cards = assert_equal ~printer:print_cards

(* Collections are compared as sorted lists of cards. *)
let assert_collection expected actual =
  assert_cards expected (Base.Set.to_list actual)

let assert_int = assert_equal ~printer:string_of_int

let assert_added expected actual =
  let print (is_new, cards) =
    Printf.sprintf "(%b, %s)" is_new (print_cards cards)
  in
  let is_new, collection = actual in
  assert_equal ~printer:print expected (is_new, Base.Set.to_list collection)

let assert_trade expected actual =
  let print = function
    | None -> "None"
    | Some cards -> "Some " ^ print_cards cards
  in
  assert_equal ~printer:print expected (Option.map Base.Set.to_list actual)

let assert_split =
  assert_equal ~printer:(fun (shiny, others) ->
    Printf.sprintf "(%s, %s)" (print_cards shiny) (print_cards others))

let set cards = Base.Set.of_list (module Base.String) cards

let tests = [
  test "new collection without cards @ task 1" (fun () ->
    assert_collection [] (new_collection []));
  test "new collection with one card @ task 1" (fun () ->
    assert_collection ["Newthree"] (new_collection ["Newthree"]));
  test "new collection with duplicate cards @ task 1" (fun () ->
    assert_collection ["Newthree"; "Scientuna"]
      (new_collection ["Scientuna"; "Newthree"; "Scientuna"]));

  test "add a new card @ task 2" (fun () ->
    assert_added (true, ["Newthree"; "Scientuna"])
      (add_card (set ["Newthree"]) "Scientuna"));
  test "add a card that is there already @ task 2" (fun () ->
    assert_added (false, ["Newthree"; "Scientuna"])
      (add_card (set ["Newthree"; "Scientuna"]) "Newthree"));

  test "a good trade @ task 3" (fun () ->
    assert_trade (Some ["Newthree"; "Phiery"])
      (trade_card (set ["Phiery"; "Scientuna"]) "Scientuna" "Newthree"));
  test "a trade without the card to give away @ task 3" (fun () ->
    assert_trade None (trade_card (set ["Phiery"]) "Scientuna" "Newthree"));
  test "a trade for a card that is there already @ task 3" (fun () ->
    assert_trade None
      (trade_card (set ["Newthree"; "Scientuna"]) "Scientuna" "Newthree"));
  test "a trade that is wrong in both ways @ task 3" (fun () ->
    assert_trade None (trade_card (set ["Newthree"]) "Scientuna" "Newthree"));

  test "some extra cards @ task 4" (fun () ->
    assert_int 2
      (extra_cards
         (set ["Newthree"; "Phiery"; "Scientuna"])
         (set ["Garilord"; "Scientuna"])));
  test "no extra cards @ task 4" (fun () ->
    assert_int 0
      (extra_cards (set ["Scientuna"]) (set ["Newthree"; "Scientuna"])));
  test "only extra cards @ task 4" (fun () ->
    assert_int 1 (extra_cards (set ["Scientuna"]) (set [])));

  test "boring cards of two collections @ task 5" (fun () ->
    assert_cards ["Newthree"; "Scientuna"]
      (boring_cards
         (set ["Newthree"; "Phiery"; "Scientuna"])
         [set ["Garilord"; "Newthree"; "Scientuna"]]));
  test "boring cards of three collections @ task 5" (fun () ->
    assert_cards ["Scientuna"]
      (boring_cards
         (set ["Newthree"; "Scientuna"])
         [set ["Newthree"; "Scientuna"]; set ["Phiery"; "Scientuna"]]));
  test "no boring cards @ task 5" (fun () ->
    assert_cards []
      (boring_cards (set ["Newthree"]) [set ["Scientuna"]; set ["Newthree"]]));
  test "boring cards without friends @ task 5" (fun () ->
    assert_cards ["Newthree"; "Phiery"]
      (boring_cards (set ["Phiery"; "Newthree"]) []));

  test "total cards of no collections @ task 6" (fun () ->
    assert_int 0 (total_cards []));
  test "total cards of one collection @ task 6" (fun () ->
    assert_int 2 (total_cards [set ["Newthree"; "Scientuna"]]));
  test "total cards of three collections @ task 6" (fun () ->
    assert_int 4
      (total_cards
         [
           set ["Newthree"; "Scientuna"];
           set ["Garilord"; "Scientuna"];
           set ["Newthree"; "Phiery"];
         ]));

  test "split a collection @ task 7" (fun () ->
    assert_split
      (["Shiny Newthree"; "Shiny Scientuna"], ["Newthree"; "Phiery"])
      (split_shiny_cards
         (set ["Phiery"; "Shiny Scientuna"; "Newthree"; "Shiny Newthree"])));
  test "split a collection without shiny cards @ task 7" (fun () ->
    assert_split ([], ["Newthree"; "Shinyray"])
      (split_shiny_cards (set ["Newthree"; "Shinyray"])));
]

let () =
  run_test_tt_main ("gotta snatch em all tests" >::: tests)
