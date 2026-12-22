type coach = { name : string; former_player : bool }
type stats = { wins : int; losses : int }
type team = { name : string; coach : coach; stats : stats }

val create_coach : string -> bool -> coach
(** [create_coach name former_player] is a new coach. *)

val create_stats : int -> int -> stats
(** [create_stats wins losses] is a new record of wins and losses. *)

val create_team : string -> coach -> stats -> team
(** [create_team name coach stats] is a new team. *)

val replace_coach : team -> coach -> team
(** [replace_coach team coach] is the team with another coach. *)

val add_win : team -> team
(** [add_win team] is the team with one more win. *)

val is_same_team : team -> team -> bool
(** [is_same_team team1 team2] is whether everything about the two teams is the
    same. *)

val root_for_team : team -> bool
(** [root_for_team team] is whether you should root for the team. *)
