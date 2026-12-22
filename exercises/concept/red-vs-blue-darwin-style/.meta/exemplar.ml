open Base

module Red = struct
  type t = { battery : int; distance : int }

  let make () = { battery = 100; distance = 0 }

  let drive car =
    if car.battery >= 5 then
      { battery = car.battery - 5; distance = car.distance + 20 }
    else car

  let display car =
    Int.to_string car.distance ^ " m, " ^ Int.to_string car.battery ^ "%"
end

module Blue = struct
  type t = { battery : int; distance : int; speed : int }

  let make () = { battery = 100; distance = 0; speed = 10 }

  let drive car =
    if car.battery >= 10 then
      {
        battery = car.battery - 10;
        distance = car.distance + car.speed;
        speed = car.speed + 10;
      }
    else car

  let display car =
    "Battery at " ^ Int.to_string car.battery ^ "% after "
    ^ Int.to_string car.distance ^ " meters"
end

let drive_both (red, blue) = (Red.drive red, Blue.drive blue)

let leader (red : Red.t) (blue : Blue.t) =
  if red.distance > blue.distance then Some "Red"
  else if red.distance < blue.distance then Some "Blue"
  else None

module Purple = struct
  include Blue

  let drive car = Blue.drive (Blue.drive car)
end
