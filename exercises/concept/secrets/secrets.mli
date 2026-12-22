val shift_back : int -> int -> int
(** [shift_back value places] is the value with its bits moved to the right. *)

val set_bits : int -> int -> int
(** [set_bits value mask] is the value with the bits chosen by the mask set
    to 1. *)

val flip_bits : int -> int -> int
(** [flip_bits value mask] is the value with the bits chosen by the mask turned
    over. *)

val clear_bits : int -> int -> int
(** [clear_bits value mask] is the value with the bits chosen by the mask set
    to 0. *)

val is_bit_set : int -> int -> bool
(** [is_bit_set value position] is whether the bit at that position is 1,
    counting from 0 on the right. *)
