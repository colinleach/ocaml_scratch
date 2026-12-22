val get_card : int array -> int -> int
(** [get_card stack position] is the card at this position. *)

val set_card : int array -> int -> int -> unit
(** [set_card stack position card] puts another card at this position. *)

val make_stack : int -> int -> int array
(** [make_stack card count] is a new stack with this many copies of the card. *)

val enchant : int array -> int array
(** [enchant stack] is a new stack, in which each card has twice the value. *)

val swap_top_and_bottom : int array -> unit
(** [swap_top_and_bottom stack] exchanges the first card and the last one. *)

val find_card : int array -> int -> int option
(** [find_card stack card] is the first position of the card, if it is in the
    stack. *)

val stack_total : int array -> int
(** [stack_total stack] is the sum of all the cards. *)

val swap_cards : int array -> int -> int -> bool
(** [swap_cards stack card1 card2] exchanges the two cards, if both are in the
    stack, and is whether they are. *)
