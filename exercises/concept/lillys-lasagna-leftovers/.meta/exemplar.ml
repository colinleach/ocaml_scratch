open Base

type style =
  | Very_short
  | Shorter
  | Normal
  | Longer
  | Very_long

let preparation_time ?(minutes_per_layer = 19) layers =
  minutes_per_layer * List.length layers

let expected_minutes_in_oven ?(style = Normal) () =
  match style with
  | Very_short -> 137
  | Shorter -> 237
  | Normal -> 337
  | Longer -> 437
  | Very_long -> 537

let remaining_minutes_in_oven ?style minutes =
  expected_minutes_in_oven ?style () - minutes

let split_leftovers ?(human = 10) ?(alien = 10) weight =
  weight - (human + alien)

let describe_leftovers ?human ?alien ?weight () =
  match weight with
  | None -> "Just split it"
  | Some 0 -> "Someone was hungry"
  | Some weight ->
    Int.to_string (split_leftovers ?human ?alien weight) ^ " left over"
