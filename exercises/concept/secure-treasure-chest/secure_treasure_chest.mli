type password

val create_password : string -> password option
(** [create_password text] is a password, if the text has at least 8
    characters. *)

type 'a chest

val create_chest : password -> 'a -> 'a chest
(** [create_chest password treasure] is a chest with this treasure inside. *)

val get_treasure : 'a chest -> string -> 'a option
(** [get_treasure chest attempt] is the treasure, if the attempt is the
    password. *)

val replace_treasure : 'a chest -> string -> 'a -> 'a chest option
(** [replace_treasure chest attempt treasure] is the chest with another
    treasure, if the attempt is the password. *)

val change_password : 'a chest -> string -> string -> 'a chest option
(** [change_password chest attempt text] is the chest with [text] as its new
    password, if the attempt is the old password, and the new one is long
    enough. *)
