val factorial : int -> int
(** [factorial n] is [n!], the product of the numbers from 1 to [n]. *)

val double_factorial : int -> int
(** [double_factorial n] is [n!!], the product of every second number from [n]
    down. *)

val pipers_pi : int -> float
(** [pipers_pi limit] is an approximation of pi, from the terms from 0 to
    [limit]. *)

val approximations : int -> float list
(** [approximations limit] is the approximation for each limit from 0 to
    [limit]. *)
