open Base

let cars_per_hour = 221

let success_rate speed =
  if speed = 0 then 0.
  else if speed <= 4 then 1.
  else if speed <= 8 then 0.9
  else if speed = 9 then 0.8
  else 0.77

let production_rate_per_hour speed =
  Float.of_int (speed * cars_per_hour) *. success_rate speed

let working_items_per_minute speed =
  Int.of_float (production_rate_per_hour speed /. 60.)
