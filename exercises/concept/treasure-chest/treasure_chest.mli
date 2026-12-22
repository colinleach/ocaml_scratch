type 'a chest = { password : string; treasure : 'a }

val make_chest : string -> 'a -> 'a chest
(** [make_chest password treasure] is a chest with this treasure inside. *)

val get_treasure : 'a chest -> string -> 'a option
(** [get_treasure chest password] is the treasure, if the password is right. *)

val change_treasure : 'a chest -> ('a -> 'b) -> 'b chest
(** [change_treasure chest spell] is the chest with the same password, after
    using the spell on the treasure. *)

val swap_treasures : 'a chest -> 'b chest -> 'b chest * 'a chest
(** [swap_treasures chest1 chest2] is both chests with their old passwords,
    each with the treasure of the other. *)

val combine_chests : 'a chest -> 'b chest -> ('a * 'b) chest option
(** [combine_chests chest1 chest2] is one chest with both treasures, if the two
    have the same password. *)

val open_all : 'a chest list -> string -> 'a list
(** [open_all chests password] is the treasures of all the chests that this
    password opens. *)
