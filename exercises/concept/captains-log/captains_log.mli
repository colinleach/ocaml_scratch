val random_planet_class : unit -> char
(** [random_planet_class ()] is one of the ten planetary classes. *)

val random_ship_registry_number : unit -> string
(** [random_ship_registry_number ()] is a registry number from ["NCC-1000"] to
    ["NCC-9999"]. *)

val random_stardate : unit -> float
(** [random_stardate ()] is a stardate from [41000.0] to [42000.0], which is not
    included. *)

val random_rounded_stardate : unit -> float
(** [random_rounded_stardate ()] is a stardate from [41000.0] to [42000.0], both
    included, with one decimal place. *)

val pick_starships : string list -> int -> string list
(** [pick_starships starships count] is this many different starships from the
    list. *)
