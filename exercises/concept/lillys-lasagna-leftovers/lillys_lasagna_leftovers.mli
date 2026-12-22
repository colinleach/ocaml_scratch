type style =
  | Very_short
  | Shorter
  | Normal
  | Longer
  | Very_long

val preparation_time : ?minutes_per_layer:int -> string list -> int
(** [preparation_time ?minutes_per_layer layers] is how many minutes it takes to
    prepare the layers. A layer takes 19 minutes by default. *)

val expected_minutes_in_oven : ?style:style -> unit -> int
(** [expected_minutes_in_oven ?style ()] is how many minutes the lasagna should
    be in the oven. The style is [Normal] by default. *)

val remaining_minutes_in_oven : ?style:style -> int -> int
(** [remaining_minutes_in_oven ?style minutes] is how many more minutes the
    lasagna should be in the oven, after the given number of minutes. *)

val split_leftovers : ?human:int -> ?alien:int -> int -> int
(** [split_leftovers ?human ?alien weight] is how much is left after filling the
    containers. Each of the two has 10 containers by default. *)

val describe_leftovers :
  ?human:int -> ?alien:int -> ?weight:int -> unit -> string
(** [describe_leftovers ?human ?alien ?weight ()] says what to do with the
    leftovers. *)
