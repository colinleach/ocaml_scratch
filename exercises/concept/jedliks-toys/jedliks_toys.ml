open Base

type car = {
  speed : int;
  battery_drain : int;
  mutable battery : int;
  mutable distance : int;
}

let new_car _ _ = failwith "'new_car' is missing"

let drive _ = failwith "'drive' is missing"

let display_distance _ = failwith "'display_distance' is missing"

let display_battery _ = failwith "'display_battery' is missing"

let can_finish _ _ = failwith "'can_finish' is missing"

let race _ _ = failwith "'race' is missing"
