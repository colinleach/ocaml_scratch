val balance : int -> int list -> int
(** [balance opening entries] is what the reader owes after all the entries. *)

val protected_balance : int -> int list -> int
(** [protected_balance opening entries] is the same, but the balance never goes
    below 0. *)

val largest_entry : int list -> int option
(** [largest_entry entries] is the largest entry, if there is one. *)

val highest_balance : int -> int list -> int
(** [highest_balance opening entries] is the most that the reader ever owed. *)

val running_balance : int -> int list -> int list
(** [running_balance opening entries] is the balance after each entry. *)
