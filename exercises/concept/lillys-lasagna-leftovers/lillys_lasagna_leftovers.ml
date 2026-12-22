open Base

type style =
  | Very_short
  | Shorter
  | Normal
  | Longer
  | Very_long

let preparation_time ?minutes_per_layer:_ _ =
  failwith "'preparation_time' is missing"

let expected_minutes_in_oven ?style:_ () =
  failwith "'expected_minutes_in_oven' is missing"

let remaining_minutes_in_oven ?style:_ _ =
  failwith "'remaining_minutes_in_oven' is missing"

let split_leftovers ?human:_ ?alien:_ _ =
  failwith "'split_leftovers' is missing"

let describe_leftovers ?human:_ ?alien:_ ?weight:_ () =
  failwith "'describe_leftovers' is missing"
