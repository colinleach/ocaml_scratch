val my_languages : string list
(** The languages that you know already. *)

val add_language : string -> string list -> string list
(** [add_language language languages] is the list with the language added at the
    front. *)

val count_languages : string list -> int
(** [count_languages languages] is the number of languages in the list. *)

val reverse_list : string list -> string list
(** [reverse_list languages] is the list in the opposite order. *)

val last_language : string list -> string option
(** [last_language languages] is the last language in the list, if there is
    one. *)

val is_exciting : string list -> bool
(** [is_exciting languages] is whether the list of languages is exciting. *)
