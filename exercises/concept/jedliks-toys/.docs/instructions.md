# Instructions

Jedlik builds remote-controlled toy cars, and needs a program that keeps track of them.

A car starts with a full battery, at 100 percent.
Each time you press the button on the remote control, the car drives a number of meters equal to its *speed*.
This lowers the battery by a number of percent equal to its *battery drain*, which is at least 1.
If there is not enough left in the battery, the car does not move.

This type is already defined for you, in both files of the exercise:

```ocaml
type car = {
  speed : int;
  battery_drain : int;
  mutable battery : int;
  mutable distance : int;
}
```

`battery` is what is left in the battery, and `distance` is how far the car has driven so far.

## 1. Make a new car

Define the function `new_car`, of type `int -> int -> car`.
It takes the speed and the battery drain, and returns a new car with a full battery, which has not driven yet.

```ocaml
let toy = new_car 5 2
```

```ocaml
toy.battery (* => 100 *)
toy.distance (* => 0 *)
```

## 2. Drive the car

Define the function `drive`, of type `car -> unit`.
It takes a car, and drives it once, which changes its distance and its battery.
If the battery is lower than the battery drain, nothing changes.

```ocaml
drive toy;
(toy.battery, toy.distance)
(* => (98, 5) *)
```

## 3. Display the distance

Each car has a small display.

Define the function `display_distance`, of type `car -> string`.
It takes a car, and returns the text for the distance:

```ocaml
display_distance toy (* => "Driven 5 meters" *)
```

## 4. Display the battery

Define the function `display_battery`, of type `car -> string`.
It takes a car, and returns the text for the battery:

```ocaml
display_battery toy (* => "Battery at 98%" *)
```

## 5. Check if the car can finish a track

Before a race, you want to know whether a car can finish it.

Define the function `can_finish`, of type `car -> int -> bool`.
It takes a car and the length of a track, in meters.
It returns `true` if the car can drive this distance with what is left in the battery, and `false` otherwise.
How far the car has driven before does not matter.
The function does not change the car.

```ocaml
can_finish toy 245 (* => true *)
can_finish toy 246 (* => false *)
```

With 98 percent left, the car can drive 49 more times, which is 245 meters.

## 6. Race two cars

Define the function `race`, of type `car -> car -> int`.
It takes two cars, and drives each of them once.
It returns how much larger the *total* distance of the first car is after that, including what the cars drove before.
The number is negative if the second car has driven more.

`toy` has already driven 5 meters in task 2, and `other_toy` is new:

```ocaml
let other_toy = new_car 8 10
```

```ocaml
race toy other_toy (* => 2 *)
race toy other_toy (* => -1 *)
```
