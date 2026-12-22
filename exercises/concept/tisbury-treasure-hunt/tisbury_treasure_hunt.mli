val get_coordinate : string * string -> string
(** [get_coordinate azara_entry] is the coordinate of an entry in Azara's
    list. *)

val convert_coordinate : string -> string * string
(** [convert_coordinate coordinate] is a coordinate in Azara's format, turned
    into Rui's format. *)

val compare_entries :
  string * string -> string * (string * string) * string -> bool
(** [compare_entries azara_entry rui_entry] is whether the two entries have the
    same coordinate. *)

val combine_entries :
  string * string ->
  string * (string * string) * string ->
  string * string * string * string
(** [combine_entries azara_entry rui_entry] is the coordinate, the location, the
    quadrant and the treasure, or four empty strings if the coordinates are
    different. *)

val follow_clue : int * int -> string
(** [follow_clue (east, north)] says what to do with a clue. *)
