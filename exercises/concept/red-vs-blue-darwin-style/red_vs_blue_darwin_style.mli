module Red : sig
  type t = { battery : int; distance : int }

  val make : unit -> t
  (** [make ()] is a new car with a full battery. *)

  val drive : t -> t
  (** [drive car] is the car after driving once, if the battery allows it. *)

  val display : t -> string
  (** [display car] is what the display of the car says. *)
end

module Blue : sig
  type t = { battery : int; distance : int; speed : int }

  val make : unit -> t
  (** [make ()] is a new car with a full battery. *)

  val drive : t -> t
  (** [drive car] is the car after driving once, if the battery allows it. *)

  val display : t -> string
  (** [display car] is what the display of the car says. *)
end

val drive_both : Red.t * Blue.t -> Red.t * Blue.t
(** [drive_both (red, blue)] is both cars after each has driven once. *)

val leader : Red.t -> Blue.t -> string option
(** [leader red blue] is the team whose car has driven farther, if there is
    one. *)

module Purple : sig
  (* The same type as [Blue.t], with its fields visible here too. *)
  type t = Blue.t = { battery : int; distance : int; speed : int }

  val make : unit -> t
  (** [make ()] is a new car with a full battery. *)

  val drive : t -> t
  (** [drive car] is the car after driving twice like a blue car. *)

  val display : t -> string
  (** [display car] is what the display of the car says. *)
end
