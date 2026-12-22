val total_bird_count : int array -> int
(** [total_bird_count birds] is the number of birds on all days together. *)

val birds_in_week : int array -> int -> int
(** [birds_in_week birds week] is the number of birds in this week, where the
    first week is 1. *)

val fix_bird_count_log : int array -> unit
(** [fix_bird_count_log birds] adds one bird to every second day, starting with
    the first. *)

val days_to_reach : int array -> int -> int option
(** [days_to_reach birds goal] is how many days it took to count this many birds
    in total, if there were enough. *)

val last_day_without_birds : int array -> int option
(** [last_day_without_birds birds] is the position of the last day without any
    birds, if there was one. *)
