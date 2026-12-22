val rounded_size : float option -> int option
(** [rounded_size size] is the size rounded to the nearest whole number. *)

val slice_size : float option -> int option -> float option
(** [slice_size diameter slices] is the area of one slice, or [None] if there is
    no such pizza. *)

val slice_size_from_text : string -> string -> float option
(** [slice_size_from_text diameter slices] is the same as [slice_size], for text
    that a visitor typed. *)

val bigger_slice : float option -> float option -> string
(** [bigger_slice size_a size_b] says which slice is bigger. *)
