# Instructions

The makers of a remote-controlled car have started to believe in evolution.
Two teams, *Red* and *Blue*, each build their own version of the car, and the better one will survive.
The teams do not talk to each other, so they use the same names for different things.
You keep their code apart, and compare the cars.

The modules `Red` and `Blue` are already there, with a type for the cars of each team:

```ocaml
module Red = struct
  type t = { battery : int; distance : int }
  (* ... *)
end

module Blue = struct
  type t = { battery : int; distance : int; speed : int }
  (* ... *)
end
```

`battery` is what is left in the battery, in percent, and `distance` is how far the car has driven, in meters.

Write each function in the module that it belongs to.

## 1. Build the red car

Define two functions in the module `Red`:

- `make`, of type `unit -> t`, returns a new car, with a battery at 100 percent and a distance of 0.
- `drive`, of type `t -> t`, takes a car, and returns the car after driving once.
  A red car drives 20 meters, and uses 5 percent of its battery.
  If less than that is left, the car stays as it is.

```ocaml
let red = Red.drive (Red.make ())
```

```ocaml
red.battery (* => 95 *)
red.distance (* => 20 *)
```

## 2. Build the blue car

Blue cars get faster and faster.
The field `speed` says how many meters the car drives next time.

Define two functions in the module `Blue`:

- `make`, of type `unit -> t`, returns a new car, with a battery at 100 percent, a distance of 0, and a speed of 10.
- `drive`, of type `t -> t`, takes a car, and returns the car after driving once.
  A blue car drives as many meters as its speed, and uses 10 percent of its battery.
  After that, its speed is higher by 10.
  If less than 10 percent is left, the car stays as it is.

```ocaml
let blue = Blue.drive (Blue.drive (Blue.make ()))
```

```ocaml
blue.battery (* => 80 *)
blue.distance (* => 30 *)
blue.speed (* => 30 *)
```

## 3. Display the cars

Each car has a small display, but the teams did not agree on what it should say.

Define the function `display`, of type `t -> string`, in both modules.
It takes a car, and returns the text on its display:

```ocaml
Red.display red (* => "20 m, 95%" *)
Blue.display blue (* => "Battery at 80% after 30 meters" *)
```

## 4. Drive both cars

Now you compare the cars, so the next two functions are outside of the modules.

Define the function `drive_both`, of type `Red.t * Blue.t -> Red.t * Blue.t`.
It takes a tuple with a red car and a blue car, and returns both after each has driven once.

```ocaml
let new_red, new_blue = drive_both (red, blue)
```

```ocaml
Red.display new_red (* => "40 m, 90%" *)
Blue.display new_blue (* => "Battery at 70% after 60 meters" *)
```

## 5. Find out who leads

Define the function `leader`, of type `Red.t -> Blue.t -> string option`.
It takes a red car and a blue car.
It returns the name of the team whose car has driven farther, `"Red"` or `"Blue"`, or `None` if both have driven the same distance.

```ocaml
leader red blue (* => Some "Blue" *)
leader (Red.make ()) (Blue.make ()) (* => None *)
```

## 6. Build a purple car

A third team, *Purple*, has copied everything from the blue team.
Its module already includes `Blue`, but its cars should drive differently.

Define the function `drive`, of type `t -> t`, in the module `Purple`.
It takes a car, and drives it twice in the way that a blue car does.
The blue cars themselves stay as they are.

```ocaml
Purple.display (Purple.drive (Purple.make ())) (* => "Battery at 80% after 30 meters" *)
Blue.display (Blue.drive (Blue.make ())) (* => "Battery at 90% after 10 meters" *)
```
