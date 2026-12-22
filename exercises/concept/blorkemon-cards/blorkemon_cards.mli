type card = { monster : string; power : int; shiny : bool }

val compare_power : card -> card -> int
(** [compare_power card1 card2] compares the power of two cards. *)

val strongest_card : card list -> card option
(** [strongest_card cards] is the card with the most power, if there is one. *)

val sort_by_monster : card list -> card list
(** [sort_by_monster cards] is the cards, sorted by the names of the
    monsters. *)

val sort_by_coolness : card list -> card list
(** [sort_by_coolness cards] is the cards with the coolest first. *)

val compare_shiny_power : card -> card -> int
(** [compare_shiny_power card1 card2] compares the power of two cards, and then
    whether they are shiny. *)

val expected_winner : card -> card -> string
(** [expected_winner card1 card2] is the monster that is expected to win. *)
