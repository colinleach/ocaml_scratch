val today : int list -> int option
(** [today birds] is the number of birds today, or [None] if there are no
    counts. *)

val increment_day_count : int list -> int list
(** [increment_day_count birds] is the list with one more bird today. *)

val has_day_without_birds : int list -> bool
(** [has_day_without_birds birds] is whether there was a day with no birds. *)

val total : int list -> int
(** [total birds] is the number of birds on all days together. *)

val busy_days : int list -> int
(** [busy_days birds] is the number of days with five or more birds. *)

val fix_counts : int list -> int list
(** [fix_counts birds] is the list with one more bird on every day. *)
