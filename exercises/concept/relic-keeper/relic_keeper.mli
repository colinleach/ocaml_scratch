module type Relic = sig
  type t

  val label : t -> string
  (** [label relic] is the text on the label of this relic. *)

  val draw : t -> int
  (** [draw relic] is how many sparks this relic draws now. *)
end

module type Keeper = sig
  type relic

  val total_draw : relic list -> int
  (** [total_draw relics] is how many sparks they draw together. *)

  val status_line : relic -> string
  (** [status_line relic] is the label and the number of sparks. *)

  val most_draw : relic list -> string option
  (** [most_draw relics] is the label of the first relic that draws the most
      sparks, if there are any relics. *)
end

module Lantern : sig
  type t = { maker : string; facets : int; lit : bool }

  include Relic with type t := t
end

module Chime : sig
  type t = { room : string; volume : int }

  include Relic with type t := t
end

module Make_keeper (R : Relic) : Keeper with type relic = R.t

module Chime_keeper : Keeper with type relic = Chime.t
