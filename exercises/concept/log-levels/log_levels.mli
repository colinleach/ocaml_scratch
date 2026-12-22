val log_level : string -> string
(** [log_level line] is the log level of the line, in upper case. *)

val message : string -> string
(** [message line] is the message of the line. *)

val reformat : string -> string
(** [reformat line] has the message first, then the log level in lower case, in
    parentheses. *)

val short_format : string -> string
(** [short_format line] is the line in the short format, which starts with a
    number for the log level. *)

val long_format : string -> string
(** [long_format short_line] is a line in the short format, turned back into the
    original format. *)
