val success_rate : int -> float
(** [success_rate speed] is the fraction of cars without faults, from 0. to
    1. *)

val production_rate_per_hour : int -> float
(** [production_rate_per_hour speed] is the number of working cars produced each
    hour. *)

val working_items_per_minute : int -> int
(** [working_items_per_minute speed] is the number of working cars finished each
    minute. *)
