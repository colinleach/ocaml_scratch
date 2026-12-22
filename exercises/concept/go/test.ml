open OUnit2
open Go

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | OUnitTest.OUnit_failure _ as e -> raise e
    | Failure message -> assert_failure message
    | e -> assert_failure (Base.Exn.to_string e)

let player_name = function Black -> "Black" | White -> "White"

let print_game game =
  Printf.sprintf
    "{ white_captured_stones = %d; black_captured_stones = %d; player = %s; \
     error = %S }"
    game.white_captured_stones game.black_captured_stones
    (player_name game.player) game.error

let print_result print = function
  | Ok value -> "Ok " ^ print value
  | Error message -> Printf.sprintf "Error %S" message

let assert_number =
  assert_equal ~printer:(print_result string_of_int)

let assert_game = assert_equal ~printer:print_game

let assert_result = assert_equal ~printer:(print_result print_game)

let game =
  { white_captured_stones = 3; black_captured_stones = 5; player = White;
    error = "" }

let pass game = Ok game

let break message _ = Error message

let capture game =
  { game with black_captured_stones = game.black_captured_stones + 1 }

let capture_white game =
  Ok { game with white_captured_stones = game.white_captured_stones * 2 }

let needs_six game =
  if game.black_captured_stones = 6 then Ok game else Error "not six"

let needs_five game =
  if game.black_captured_stones = 5 then Ok game else Error "not five"

let needs_white game =
  match game.player with
  | White -> Ok game
  | Black -> Error "not White"

let half n = if n mod 2 = 0 then Ok (n / 2) else Error "odd"

let tests = [
  test "one step that succeeds @ task 1" (fun () ->
    assert_number (Ok 3)
      (let* n = half 6 in
       Ok n));
  test "one step that fails @ task 1" (fun () ->
    assert_number (Error "odd")
      (let* n = half 7 in
       Ok n));
  test "two steps that succeed @ task 1" (fun () ->
    assert_number (Ok 2)
      (let* n = half 8 in
       half n));
  test "two steps, of which the second fails @ task 1" (fun () ->
    assert_number (Error "odd")
      (let* n = half 6 in
       half n));
  test "a step that changes the type @ task 1" (fun () ->
    assert_number (Ok 5)
      (let* text = Ok "hello" in
       Ok (String.length text)));

  test "both rules pass @ task 2" (fun () ->
    assert_result (Ok game) (apply_two_rules game pass pass));
  test "both rules change the game @ task 2" (fun () ->
    assert_result
      (Ok { game with white_captured_stones = 12 })
      (apply_two_rules game capture_white capture_white));
  test "the first rule fails @ task 2" (fun () ->
    assert_result (Error "first") (apply_two_rules game (break "first") pass));
  test "the second rule fails @ task 2" (fun () ->
    assert_result (Error "second")
      (apply_two_rules game pass (break "second")));
  test "both rules fail @ task 2" (fun () ->
    assert_result (Error "first")
      (apply_two_rules game (break "first") (break "second")));

  test "from White to Black @ task 3" (fun () ->
    assert_game { game with player = Black } (change_player game));
  test "from Black to White @ task 3" (fun () ->
    assert_game game (change_player { game with player = Black }));

  test "a move that follows all the rules @ task 4" (fun () ->
    assert_result
      (Ok { game with player = Black; black_captured_stones = 6 })
      (try_move game pass capture pass pass));
  test "each rule gets the game from the one before @ task 4" (fun () ->
    assert_result
      (Ok
         { game with player = Black; black_captured_stones = 6;
                     white_captured_stones = 12 })
      (try_move game capture_white capture needs_six capture_white));
  test "the first rule comes before the capture @ task 4" (fun () ->
    assert_result
      (Ok { game with player = Black; black_captured_stones = 6 })
      (try_move game needs_five capture pass pass));
  test "the player changes after all the rules @ task 4" (fun () ->
    assert_result
      (Ok { game with player = Black; black_captured_stones = 6 })
      (try_move game needs_white capture needs_white needs_white));
  test "a move that breaks the first rule @ task 4" (fun () ->
    assert_result (Error "There is a stone here already")
      (try_move game (break "There is a stone here already") capture pass
         pass));
  test "a move that breaks the liberty rule @ task 4" (fun () ->
    assert_result (Error "The stone would have no liberties")
      (try_move game pass capture (break "The stone would have no liberties")
         pass));
  test "a move that breaks the ko rule @ task 4" (fun () ->
    assert_result (Error "The board would be the same as before")
      (try_move game pass capture pass
         (break "The board would be the same as before")));
  test "a move that breaks two rules @ task 4" (fun () ->
    assert_result (Error "liberty")
      (try_move game pass capture (break "liberty") (break "ko")));

  test "play a move that follows all the rules @ task 5" (fun () ->
    assert_game
      { game with player = Black; black_captured_stones = 6 }
      (play game pass capture pass pass));
  test "play a move that breaks the first rule @ task 5" (fun () ->
    assert_game
      { game with error = "There is a stone here already" }
      (play game (break "There is a stone here already") capture pass pass));
  test "play a move that breaks a rule after a capture @ task 5" (fun () ->
    assert_game
      { game with error = "The board would be the same as before" }
      (play game capture_white capture pass
         (break "The board would be the same as before")));
]

let () =
  run_test_tt_main ("go tests" >::: tests)
