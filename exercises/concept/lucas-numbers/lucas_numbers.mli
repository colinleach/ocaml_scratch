open Base

val make_sequence : int -> int -> int Sequence.t
(** [make_sequence first second] is the infinite sequence that starts with
    these two numbers, and in which every other number is the sum of the two
    before it. *)

val first_lucas_numbers : int -> int list
(** [first_lucas_numbers count] is this many numbers from the start. *)

val lucas_number : int -> int
(** [lucas_number position] is the number at this position, counted from 0. *)

val lucas_numbers_below : int -> int list
(** [lucas_numbers_below limit] is all the numbers that are less than the
    limit, which is at least 3. *)

val even_lucas_numbers : int -> int list
(** [even_lucas_numbers count] is the first even numbers, this many of them. *)
