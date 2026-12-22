val can_fast_attack : bool -> bool
(** [can_fast_attack knight_is_awake] is whether Annalyn can make a fast
    attack. *)

val can_spy : bool -> bool -> bool -> bool
(** [can_spy knight_is_awake archer_is_awake prisoner_is_awake] is whether it is
    worth spying on the group. *)

val can_signal_prisoner : bool -> bool -> bool
(** [can_signal_prisoner archer_is_awake prisoner_is_awake] is whether Annalyn
    can signal to the prisoner. *)

val can_free_prisoner : bool -> bool -> bool -> bool -> bool
(** [can_free_prisoner knight_is_awake archer_is_awake prisoner_is_awake
    pet_dog_is_present] is whether Annalyn can free the prisoner. *)
