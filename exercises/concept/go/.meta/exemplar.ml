open Base

type player =
  | Black
  | White

type game = {
  white_captured_stones : int;
  black_captured_stones : int;
  player : player;
  error : string;
}

type rule = game -> (game, string) Result.t

let ( let* ) result f = Result.bind result ~f

let apply_two_rules game rule1 rule2 =
  let* game = rule1 game in
  rule2 game

let change_player game =
  match game.player with
  | Black -> { game with player = White }
  | White -> { game with player = Black }

let try_move game one_stone capture liberty ko =
  let* game = one_stone game in
  let game = capture game in
  let* game = apply_two_rules game liberty ko in
  Ok (change_player game)

let play game one_stone capture liberty ko =
  match try_move game one_stone capture liberty ko with
  | Ok new_game -> new_game
  | Error error -> { game with error }
