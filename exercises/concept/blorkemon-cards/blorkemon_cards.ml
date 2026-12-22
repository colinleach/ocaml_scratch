open Base

type card = { monster : string; power : int; shiny : bool }

let compare_power _ _ = failwith "'compare_power' is missing"

let strongest_card _ = failwith "'strongest_card' is missing"

let sort_by_monster _ = failwith "'sort_by_monster' is missing"

let sort_by_coolness _ = failwith "'sort_by_coolness' is missing"

let compare_shiny_power _ _ = failwith "'compare_shiny_power' is missing"

let expected_winner _ _ = failwith "'expected_winner' is missing"
