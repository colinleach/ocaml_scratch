val first_letter : string -> string
(** [first_letter name] is the first letter of the name, without any spaces
    around it. *)

val initial : string -> string
(** [initial name] is the first letter of the name as a capital, with a dot. *)

val initials : string -> string
(** [initials full_name] is the initials of a first name and a last name. *)

val pair : string -> string -> string
(** [pair full_name1 full_name2] is a heart with the initials of both people. *)
