open Base

type card = { monster : string; power : int; shiny : bool }

let compare_power card1 card2 = Int.compare card1.power card2.power

let compare_shiny card1 card2 = Bool.compare card1.shiny card2.shiny

let strongest_card cards = List.max_elt cards ~compare:compare_power

let sort_by_monster cards =
  List.sort cards ~compare:(fun card1 card2 ->
    String.compare card1.monster card2.monster)

let sort_by_coolness cards =
  let coolness = Comparable.lexicographic [compare_shiny; compare_power] in
  List.sort cards ~compare:(fun card1 card2 -> coolness card2 card1)

let compare_shiny_power =
  Comparable.lexicographic [compare_power; compare_shiny]

let expected_winner card1 card2 =
  match compare_shiny_power card1 card2 with
  | 0 -> "too close to call"
  | order when order > 0 -> card1.monster
  | _ -> card2.monster
