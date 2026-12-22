open Base

let expected_minutes_in_oven = 40

let remaining_minutes_in_oven actual_minutes_in_oven =
  expected_minutes_in_oven - actual_minutes_in_oven

let preparation_time_in_minutes layers =
  let minutes_per_layer = 2 in
  layers * minutes_per_layer

let total_time_in_minutes layers actual_minutes_in_oven =
  preparation_time_in_minutes layers + actual_minutes_in_oven
