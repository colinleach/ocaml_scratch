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

  let label lantern = lantern.maker ^ " lantern"
  let draw lantern = if lantern.lit then 2 * lantern.facets else 1
end

module Chime = struct
  type t = { room : string; volume : int }

  let label chime = chime.room ^ " chime"
  let draw chime = 5 + (chime.volume / 10)
end

module Make_keeper (R : Relic) = struct
  type relic = R.t

  let total_draw relics =
    List.fold relics ~init:0 ~f:(fun total relic -> total + R.draw relic)

  let status_line relic =
    R.label relic ^ ": " ^ Int.to_string (R.draw relic) ^ " sparks"

  let more_draw relic1 relic2 =
    if R.draw relic2 > R.draw relic1 then relic2 else relic1

  let most_draw relics =
    Option.map (List.reduce relics ~f:more_draw) ~f:R.label
end

module Chime_keeper = Make_keeper (Chime)
