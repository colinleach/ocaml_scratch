open Base

module type Relic = sig
  type t

  val label : t -> string
  val draw : t -> int
end

module type Keeper = sig
  type relic

  val total_draw : relic list -> int
  val status_line : relic -> string
  val most_draw : relic list -> string option
end

module Lantern = struct
  type t = { maker : string; facets : int; lit : bool }

  let label _ = failwith "'Lantern.label' is missing"
  let draw _ = failwith "'Lantern.draw' is missing"
end

module Chime = struct
  type t = { room : string; volume : int }

  let label _ = failwith "'Chime.label' is missing"
  let draw _ = failwith "'Chime.draw' is missing"
end

module Make_keeper (R : Relic) = struct
  type relic = R.t

  let total_draw _ = failwith "'total_draw' is missing"
  let status_line _ = failwith "'status_line' is missing"
  let most_draw _ = failwith "'most_draw' is missing"
end

(* Replace everything from [struct] to [end]. *)
module Chime_keeper = struct
  type relic = Chime.t

  let total_draw _ = failwith "'Chime_keeper' is missing"
  let status_line _ = failwith "'Chime_keeper' is missing"
  let most_draw _ = failwith "'Chime_keeper' is missing"
end
