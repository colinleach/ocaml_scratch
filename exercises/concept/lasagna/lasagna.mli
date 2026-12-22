val expected_minutes_in_oven : int
(** How many minutes the lasagna should be in the oven. *)

val remaining_minutes_in_oven : int -> int
(** [remaining_minutes_in_oven actual_minutes_in_oven] is how many more minutes
    the lasagna needs. *)

val preparation_time_in_minutes : int -> int
(** [preparation_time_in_minutes layers] is how many minutes it takes to prepare
    that many layers. *)

val total_time_in_minutes : int -> int -> int
(** [total_time_in_minutes layers actual_minutes_in_oven] is how many minutes
    you have spent cooking: the preparation time plus the time in the oven. *)
