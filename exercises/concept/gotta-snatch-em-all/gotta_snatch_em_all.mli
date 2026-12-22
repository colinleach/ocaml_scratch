open Base

type collection = Set.M(String).t

val new_collection : string list -> collection
(** [new_collection cards] is a collection with these cards. *)

val add_card : collection -> string -> bool * collection
(** [add_card collection card] is whether the card is new, and the collection
    with the card. *)

val trade_card : collection -> string -> string -> collection option
(** [trade_card collection mine theirs] is the collection after giving away
    [mine] for [theirs], if this is possible and worth doing. *)

val extra_cards : collection -> collection -> int
(** [extra_cards mine theirs] is how many cards are only in [mine]. *)

val boring_cards : collection -> collection list -> string list
(** [boring_cards mine others] is the cards that are in all the collections, in
    alphabetical order. *)

val total_cards : collection list -> int
(** [total_cards collections] is how many different cards there are. *)

val split_shiny_cards : collection -> string list * string list
(** [split_shiny_cards collection] is the shiny cards and the others, both in
    alphabetical order. *)
