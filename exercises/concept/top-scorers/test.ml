open OUnit2
open Top_scorers

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let print_pair (player, count) = Printf.sprintf "(%S, %d)" player count

let print_goals pairs =
  "[" ^ String.concat "; " (List.map print_pair pairs) ^ "]"

(* Maps are compared as lists of players and goals, in the order of the
   names. *)
let assert_goals expected actual =
  assert_equal ~printer:print_goals expected (Base.Map.to_alist actual)

let assert_string = assert_equal ~printer:(Printf.sprintf "%S")

let goals pairs = Base.Map.of_alist_exn (module Base.String) pairs

let tests = [
  test "first goal of a game @ task 1" (fun () ->
    assert_goals [("Betty", 1)] (add_goal (goals []) "Betty"));
  test "first goal of a player @ task 1" (fun () ->
    assert_goals [("Betty", 2); ("Cedd", 1)]
      (add_goal (goals [("Betty", 2)]) "Cedd"));
  test "another goal of a player @ task 1" (fun () ->
    assert_goals [("Betty", 3); ("Cedd", 1)]
      (add_goal (goals [("Betty", 2); ("Cedd", 1)]) "Betty"));

  test "count no goals @ task 2" (fun () -> assert_goals [] (count_goals []));
  test "count the goals of one player @ task 2" (fun () ->
    assert_goals [("Betty", 3)] (count_goals ["Betty"; "Betty"; "Betty"]));
  test "count the goals of several players @ task 2" (fun () ->
    assert_goals [("Betty", 2); ("Cedd", 1); ("Mario", 1)]
      (count_goals ["Mario"; "Betty"; "Cedd"; "Betty"]));

  test "top scorers with one goal or more @ task 3" (fun () ->
    assert_goals [("Betty", 2); ("Cedd", 1)]
      (top_scorers (goals [("Betty", 2); ("Cedd", 1)]) 1));
  test "top scorers with two goals or more @ task 3" (fun () ->
    assert_goals [("Betty", 2); ("Mario", 5)]
      (top_scorers (goals [("Betty", 2); ("Cedd", 1); ("Mario", 5)]) 2));
  test "no top scorers @ task 3" (fun () ->
    assert_goals [] (top_scorers (goals [("Betty", 2); ("Cedd", 1)]) 3));

  test "format a player with goals @ task 4" (fun () ->
    assert_string "Betty: 2"
      (format_player (goals [("Betty", 2); ("Cedd", 1)]) "Betty"));
  test "format a player without goals @ task 4" (fun () ->
    assert_string "Mario: 0"
      (format_player (goals [("Betty", 2); ("Cedd", 1)]) "Mario"));

  test "format no players @ task 5" (fun () ->
    assert_string "" (format_players (goals [])));
  test "format one player @ task 5" (fun () ->
    assert_string "Cedd: 1" (format_players (goals [("Cedd", 1)])));
  test "format several players @ task 5" (fun () ->
    assert_string "Betty: 2, Cedd: 1, Mario: 3"
      (format_players (goals [("Mario", 3); ("Cedd", 1); ("Betty", 2)])));

  test "combine games with different players @ task 6" (fun () ->
    assert_goals [("Betty", 2); ("Mario", 3)]
      (combine_games (goals [("Mario", 3)]) (goals [("Betty", 2)])));
  test "combine games with some of the same players @ task 6" (fun () ->
    assert_goals [("Betty", 5); ("Cedd", 1); ("Mario", 4)]
      (combine_games
         (goals [("Betty", 2); ("Cedd", 1)])
         (goals [("Betty", 3); ("Mario", 4)])));
  test "combine a game with one without goals @ task 6" (fun () ->
    assert_goals [("Betty", 2)]
      (combine_games (goals [("Betty", 2)]) (goals [])));
]

let () =
  run_test_tt_main ("top scorers tests" >::: tests)
