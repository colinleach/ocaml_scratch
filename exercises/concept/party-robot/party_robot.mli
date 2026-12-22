val welcome : string -> string
(** [welcome name] is a message that welcomes the guest. *)

val happy_birthday : string -> int -> string
(** [happy_birthday name age] is a birthday message for the guest. *)

val guest_line : string -> int -> string
(** [guest_line name table] is a line of the guest list, in columns. *)

val assign_table : string -> int -> string -> string -> float -> string
(** [assign_table name table seatmate direction distance] welcomes the guest and
    gives directions to the table. *)
