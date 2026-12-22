open OUnit2
open Valentines_day

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | OUnitTest.OUnit_failure _ as e -> raise e
    | Failure message -> assert_failure message
    | e -> assert_failure (Base.Exn.to_string e)

let approval_name = function Yes -> "Yes" | No -> "No" | Maybe -> "Maybe"

let genre_name = function
  | Crime -> "Crime"
  | Horror -> "Horror"
  | Romance -> "Romance"
  | Thriller -> "Thriller"

let cuisine_name = function Korean -> "Korean" | Turkish -> "Turkish"

let activity_name = function
  | Board_game -> "Board_game"
  | Chill -> "Chill"
  | Movie genre -> "Movie " ^ genre_name genre
  | Restaurant cuisine -> "Restaurant " ^ cuisine_name cuisine
  | Walk distance -> "Walk " ^ string_of_int distance

let assert_string = assert_equal ~printer:(Printf.sprintf "%S")

let assert_approval = assert_equal ~printer:approval_name

let assert_activity = assert_equal ~printer:activity_name

let tests = [
  test "answer to yes @ task 1" (fun () ->
    assert_string "Yes, please!" (answer Yes));
  test "answer to no @ task 1" (fun () ->
    assert_string "No, thank you." (answer No));
  test "answer to maybe @ task 1" (fun () ->
    assert_string "Let me think about it." (answer Maybe));

  test "rate a board game @ task 2" (fun () ->
    assert_approval No (rate_activity Board_game));
  test "rate chilling out @ task 2" (fun () ->
    assert_approval No (rate_activity Chill));
  test "rate a crime movie @ task 2" (fun () ->
    assert_approval No (rate_activity (Movie Crime)));
  test "rate a horror movie @ task 2" (fun () ->
    assert_approval No (rate_activity (Movie Horror)));
  test "rate a romance movie @ task 2" (fun () ->
    assert_approval Yes (rate_activity (Movie Romance)));
  test "rate a thriller @ task 2" (fun () ->
    assert_approval No (rate_activity (Movie Thriller)));
  test "rate a Korean restaurant @ task 2" (fun () ->
    assert_approval Yes (rate_activity (Restaurant Korean)));
  test "rate a Turkish restaurant @ task 2" (fun () ->
    assert_approval Maybe (rate_activity (Restaurant Turkish)));
  test "rate a walk of 2 km @ task 2" (fun () ->
    assert_approval Yes (rate_activity (Walk 2)));
  test "rate a walk of 3 km @ task 2" (fun () ->
    assert_approval Maybe (rate_activity (Walk 3)));
  test "rate a walk of 4 km @ task 2" (fun () ->
    assert_approval Maybe (rate_activity (Walk 4)));
  test "rate a walk of 5 km @ task 2" (fun () ->
    assert_approval No (rate_activity (Walk 5)));

  test "describe a board game @ task 3" (fun () ->
    assert_string "Play a board game" (describe_activity Board_game));
  test "describe chilling out @ task 3" (fun () ->
    assert_string "Chill out" (describe_activity Chill));
  test "describe a crime movie @ task 3" (fun () ->
    assert_string "Watch a crime movie" (describe_activity (Movie Crime)));
  test "describe a horror movie @ task 3" (fun () ->
    assert_string "Watch a horror movie" (describe_activity (Movie Horror)));
  test "describe a romance movie @ task 3" (fun () ->
    assert_string "Watch a romance movie" (describe_activity (Movie Romance)));
  test "describe a thriller @ task 3" (fun () ->
    assert_string "Watch a thriller movie"
      (describe_activity (Movie Thriller)));
  test "describe a Korean restaurant @ task 3" (fun () ->
    assert_string "Eat Korean food" (describe_activity (Restaurant Korean)));
  test "describe a Turkish restaurant @ task 3" (fun () ->
    assert_string "Eat Turkish food" (describe_activity (Restaurant Turkish)));
  test "describe a walk @ task 3" (fun () ->
    assert_string "Walk 12 km" (describe_activity (Walk 12)));

  test "instead of a board game @ task 4" (fun () ->
    assert_activity (Walk 2) (suggest_instead Board_game));
  test "instead of chilling out @ task 4" (fun () ->
    assert_activity (Walk 2) (suggest_instead Chill));
  test "instead of a horror movie @ task 4" (fun () ->
    assert_activity (Movie Romance) (suggest_instead (Movie Horror)));
  test "instead of a crime movie @ task 4" (fun () ->
    assert_activity (Movie Romance) (suggest_instead (Movie Crime)));
  test "instead of a romance @ task 4" (fun () ->
    assert_activity (Movie Romance) (suggest_instead (Movie Romance)));
  test "instead of a Turkish restaurant @ task 4" (fun () ->
    assert_activity (Restaurant Korean)
      (suggest_instead (Restaurant Turkish)));
  test "instead of a Korean restaurant @ task 4" (fun () ->
    assert_activity (Restaurant Korean)
      (suggest_instead (Restaurant Korean)));
  test "instead of a long walk @ task 4" (fun () ->
    assert_activity (Walk 5) (suggest_instead (Walk 10)));
  test "instead of a walk of an odd length @ task 4" (fun () ->
    assert_activity (Walk 3) (suggest_instead (Walk 7)));
]

let () =
  run_test_tt_main ("valentines day tests" >::: tests)
