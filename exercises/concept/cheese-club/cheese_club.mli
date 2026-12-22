val read_ratings : string list -> int list
(** [read_ratings answers] is the ratings among the answers. *)

val is_emphatic : int list -> bool
(** [is_emphatic ratings] is whether every rating is either 1 or 5. *)

val emphatics : int list list -> int list list
(** [emphatics customers] is the customers who are emphatic. *)

val to_binary : int list -> int list
(** [to_binary ratings] is the ratings of an emphatic customer, with 0 for each
    1, and 1 for each 5. *)

val to_binary_matrix : int list list -> int list list
(** [to_binary_matrix customers] is the ratings of several emphatic customers,
    changed to binary. *)

val cheese_score : int list list -> int -> int
(** [cheese_score matrix position] is how many customers liked the cheese at
    this position. *)
