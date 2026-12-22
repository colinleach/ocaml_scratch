val replace_hyphens : string -> string
(** [replace_hyphens name] is the name with underscores in place of hyphens. *)

val remove_whitespace : string -> string
(** [remove_whitespace name] is the name without any whitespace. *)

val camel_to_snake : string -> string
(** [camel_to_snake name] is the name with an underscore and a small letter in
    place of each capital letter. *)

val is_allowed : char -> bool
(** [is_allowed character] is whether a clean name can contain the
    character. *)

val clean : string -> string
(** [clean name] is the clean name. *)
