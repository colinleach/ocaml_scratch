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

val ( let* ) :
  ('a, 'e) Result.t -> ('a -> ('b, 'e) Result.t) -> ('b, 'e) Result.t
(** [let* x = result in body] goes on with [body] if the result is [Ok x], and
    stops with the error otherwise. ['a], ['b] and ['e] stand for any type. *)

val apply_two_rules : game -> rule -> rule -> (game, string) Result.t
(** [apply_two_rules game rule1 rule2] is the game after both rules, or the
    first error. *)

val change_player : game -> game
(** [change_player game] is the game with the other player. *)

val try_move :
  game -> rule -> (game -> game) -> rule -> rule -> (game, string) Result.t
(** [try_move game one_stone capture liberty ko] is the game after all the
    rules, with the other player, or the first error. *)

val play : game -> rule -> (game -> game) -> rule -> rule -> game
(** [play game one_stone capture liberty ko] is the game after the move, or the
    old game with the error. *)
