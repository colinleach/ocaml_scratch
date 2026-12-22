open Base

type goals = int Map.M(String).t

val add_goal : goals -> string -> goals
(** [add_goal goals player] is the goals with one more for this player. *)

val count_goals : string list -> goals
(** [count_goals scorers] is how many times each player is in the list. *)

val top_scorers : goals -> int -> goals
(** [top_scorers goals threshold] is the players with at least this many
    goals. *)

val format_player : goals -> string -> string
(** [format_player goals player] is the name and the number of goals. *)

val format_players : goals -> string
(** [format_players goals] is all the names and numbers, in the order of the
    names. *)

val combine_games : goals -> goals -> goals
(** [combine_games goals1 goals2] is the goals of both games together. *)
