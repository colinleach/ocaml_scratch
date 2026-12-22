type car = {
  speed : int;
  battery_drain : int;
  mutable battery : int;
  mutable distance : int;
}

val new_car : int -> int -> car
(** [new_car speed battery_drain] is a new car with a full battery. *)

val drive : car -> unit
(** [drive car] drives the car once, if the battery allows it. *)

val display_distance : car -> string
(** [display_distance car] is what the display says about the distance. *)

val display_battery : car -> string
(** [display_battery car] is what the display says about the battery. *)

val can_finish : car -> int -> bool
(** [can_finish car track_distance] is whether the car can drive this distance
    from now on. It does not change the car. *)

val race : car -> car -> int
(** [race car1 car2] drives each car once, and is how far the first is ahead of
    the second. *)
