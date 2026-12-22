open OUnit2
open Bandwagoner

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let print_coach (coach : coach) =
  Printf.sprintf "{ name = %S; former_player = %b }" coach.name
    coach.former_player

let print_stats stats =
  Printf.sprintf "{ wins = %d; losses = %d }" stats.wins stats.losses

let print_team team =
  Printf.sprintf "{ name = %S; coach = %s; stats = %s }" team.name
    (print_coach team.coach) (print_stats team.stats)

let assert_coach = assert_equal ~printer:print_coach

let assert_stats = assert_equal ~printer:print_stats

let assert_team = assert_equal ~printer:print_team

let assert_bool = assert_equal ~printer:string_of_bool

let pacers =
  { name = "Indiana Pacers";
    coach = { name = "Larry Bird"; former_player = true };
    stats = { wins = 58; losses = 24 } }

let lakers =
  { name = "LA Lakers";
    coach = { name = "Del Harris"; former_player = false };
    stats = { wins = 59; losses = 23 } }

let tests = [
  test "coach who was a player @ task 1" (fun () ->
    assert_coach
      { name = "Steve Kerr"; former_player = true }
      (create_coach "Steve Kerr" true));
  test "coach who was not a player @ task 1" (fun () ->
    assert_coach
      { name = "Erik Spoelstra"; former_player = false }
      (create_coach "Erik Spoelstra" false));

  test "stats of a good season @ task 2" (fun () ->
    assert_stats { wins = 55; losses = 27 } (create_stats 55 27));
  test "stats before the season @ task 2" (fun () ->
    assert_stats { wins = 0; losses = 0 } (create_stats 0 0));

  test "create the Indiana Pacers @ task 3" (fun () ->
    assert_team pacers
      (create_team "Indiana Pacers"
         { name = "Larry Bird"; former_player = true }
         { wins = 58; losses = 24 }));
  test "create the LA Lakers @ task 3" (fun () ->
    assert_team lakers
      (create_team "LA Lakers"
         { name = "Del Harris"; former_player = false }
         { wins = 59; losses = 23 }));

  test "replace the coach @ task 4" (fun () ->
    assert_team
      { name = "Indiana Pacers";
        coach = { name = "Isiah Thomas"; former_player = true };
        stats = { wins = 58; losses = 24 } }
      (replace_coach pacers { name = "Isiah Thomas"; former_player = true }));
  test "replace the coach by one who was not a player @ task 4" (fun () ->
    assert_team
      { name = "LA Lakers";
        coach = { name = "Frank Vogel"; former_player = false };
        stats = { wins = 59; losses = 23 } }
      (replace_coach lakers { name = "Frank Vogel"; former_player = false }));

  test "add a win @ task 5" (fun () ->
    assert_team
      { name = "Indiana Pacers";
        coach = { name = "Larry Bird"; former_player = true };
        stats = { wins = 59; losses = 24 } }
      (add_win pacers));
  test "add two wins @ task 5" (fun () ->
    assert_team
      { name = "LA Lakers";
        coach = { name = "Del Harris"; former_player = false };
        stats = { wins = 61; losses = 23 } }
      (add_win (add_win lakers)));

  test "same team @ task 6" (fun () ->
    assert_bool true
      (is_same_team pacers
         { name = "Indiana Pacers";
           coach = { name = "Larry Bird"; former_player = true };
           stats = { wins = 58; losses = 24 } }));
  test "different teams @ task 6" (fun () ->
    assert_bool false (is_same_team pacers lakers));
  test "different team names @ task 6" (fun () ->
    assert_bool false (is_same_team pacers { pacers with name = "Pacers" }));
  test "different coach names @ task 6" (fun () ->
    assert_bool false
      (is_same_team pacers
         { pacers with
           coach = { name = "Isiah Thomas"; former_player = true } }));
  test "coaches with different careers @ task 6" (fun () ->
    assert_bool false
      (is_same_team pacers
         { pacers with
           coach = { name = "Larry Bird"; former_player = false } }));
  test "different numbers of wins @ task 6" (fun () ->
    assert_bool false
      (is_same_team pacers { pacers with stats = { wins = 57; losses = 24 } }));
  test "different numbers of losses @ task 6" (fun () ->
    assert_bool false
      (is_same_team pacers { pacers with stats = { wins = 58; losses = 25 } }));

  test "root for the favorite coach @ task 7" (fun () ->
    assert_bool true
      (root_for_team
         { name = "San Antonio Spurs";
           coach = { name = "Gregg Popovich"; former_player = false };
           stats = { wins = 56; losses = 26 } }));
  test "root for a coach who was a player @ task 7" (fun () ->
    assert_bool true (root_for_team pacers));
  test "root for the favorite team @ task 7" (fun () ->
    assert_bool true (root_for_team { lakers with name = "Chicago Bulls" }));
  test "root for a team with 60 wins @ task 7" (fun () ->
    assert_bool true
      (root_for_team { lakers with stats = { wins = 60; losses = 22 } }));
  test "root for a team with more losses than wins @ task 7" (fun () ->
    assert_bool true
      (root_for_team { lakers with stats = { wins = 40; losses = 42 } }));
  test "do not root for a team with 59 wins @ task 7" (fun () ->
    assert_bool false (root_for_team lakers));
  test "do not root for a team with as many losses as wins @ task 7" (fun () ->
    assert_bool false
      (root_for_team { lakers with stats = { wins = 41; losses = 41 } }));
]

let () =
  run_test_tt_main ("bandwagoner tests" >::: tests)
