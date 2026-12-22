val card_value : string -> int
(** [card_value card] is the value of the card, or 0 if there is no such
    card. *)

val hand_name : int -> string
(** [hand_name total] describes the total value of two cards. *)

val first_turn : string -> string -> string -> string
(** [first_turn card1 card2 dealer_card] is the option to choose: ["S"], ["H"],
    ["P"] or ["W"]. *)
