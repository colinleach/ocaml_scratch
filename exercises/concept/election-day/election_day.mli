val new_vote_counter : int -> int ref
(** [new_vote_counter votes] is a new counter that starts with this number of
    votes. *)

val vote_count : int ref option -> int
(** [vote_count counter] is the number of votes in the counter, or 0 if there is
    no counter. *)

val add_votes : int ref -> int -> unit
(** [add_votes counter votes] adds the votes to the counter. *)

val move_vote : int ref -> int ref -> unit
(** [move_vote from into] moves one vote from one counter into the other, if
    there is one. *)

val display_result : string -> int ref -> string
(** [display_result name counter] is the name of the candidate and the number of
    votes. *)

val close_counter : int ref -> int
(** [close_counter counter] sets the counter to 0, and returns the number of
    votes that it had before. *)
