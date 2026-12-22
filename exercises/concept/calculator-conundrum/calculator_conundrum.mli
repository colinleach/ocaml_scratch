exception Missing_operation
exception Unknown_operation of string

val average : int list -> int
(** [average numbers] is the average of the numbers, rounded towards 0. It
    raises [Failure "no numbers"] if there are none. *)

val evaluate : int -> int -> string -> int
(** [evaluate a b operation] is the result of the operation. It raises
    [Missing_operation], [Unknown_operation] or [Division_by_zero] if there is
    none. *)

val calculate : int -> int -> string -> string
(** [calculate a b operation] is the whole calculation, as a string. *)

val try_calculate : int -> int -> string -> (string, string) Result.t
(** [try_calculate a b operation] is the same, or a message if there is no such
    operation. *)
