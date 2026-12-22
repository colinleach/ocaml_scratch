open Base

type car = {
  speed : int;
  battery_drain : int;
  mutable battery : int;
  mutable distance : int;
}

let new_car speed battery_drain =
  { speed; battery_drain; battery = 100; distance = 0 }

let drive car =
  if car.battery >= car.battery_drain then begin
    car.battery <- car.battery - car.battery_drain;
    car.distance <- car.distance + car.speed
  end

let display_distance car =
  "Driven " ^ Int.to_string car.distance ^ " meters"

let display_battery car = "Battery at " ^ Int.to_string car.battery ^ "%"

let can_finish car track_distance =
  car.battery / car.battery_drain * car.speed >= track_distance

let race car1 car2 =
  drive car1;
  drive car2;
  car1.distance - car2.distance
