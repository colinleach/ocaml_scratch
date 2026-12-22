type rule =
  | Too_short
  | No_uppercase_letter
  | No_lowercase_letter
  | No_digit
  | No_symbol

val check_length : string -> (string, rule) Result.t
(** [check_length password] is the password, or [Too_short] if it is too
    short. *)

val check_password : string -> (string, rule) Result.t
(** [check_password password] is the password, or the first rule that it
    breaks. *)

val hide_password : (string, rule) Result.t -> (string, rule) Result.t
(** [hide_password result] has an asterisk in place of each character of the
    password. *)

val explain_rule : (string, rule) Result.t -> (string, string) Result.t
(** [explain_rule result] has a text in place of the broken rule. *)

val status_message : string -> string
(** [status_message password] is what to tell the user about the password. *)
