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

let ( let* ) _ _ = failwith "'let*' is missing"

let apply_two_rules _ _ _ = failwith "'apply_two_rules' is missing"

let change_player _ = failwith "'change_player' is missing"

let try_move _ _ _ _ _ = failwith "'try_move' is missing"

let play _ _ _ _ _ = failwith "'play' is missing"
