# Instructions

Mary is a big fan of the TV series *Star Trek: The Next Generation*.
She often plays role-playing games with her friends, in which they are the crew of the *Starship Enterprise*.
Mary is Captain Picard, so she has to keep the captain's log.
She loves the creative part of the game, but does not like to make up random data on the spot.

Help Mary by writing functions that generate random data for the log.

The results are random, so the examples below show only what might come out.

## 1. Generate a random planet

The *Enterprise* meets many planets on its travels.
They belong to different classes: Earth, for example, is a class M planet.
The possible planetary classes are D, H, J, K, L, M, N, R, T and Y.

Define the function `random_planet_class`, of type `unit -> char`.
It returns one of the planetary classes at random.

A `char` is a single character, and is written between single quotes, as in `'M'`.

```ocaml
random_planet_class () (* => 'K', for example *)
```

## 2. Generate a random registry number

The *Enterprise*, with the registry number NCC-1701, is not the only starship out there.
When it meets another one, Mary needs to log its registry number.

Registry numbers start with `NCC-`, followed by a number from 1000 to 9999.

Define the function `random_ship_registry_number`, of type `unit -> string`.
It returns a random registry number.

```ocaml
random_ship_registry_number () (* => "NCC-1947", for example *)
```

## 3. Generate a random stardate

What is the use of a log without dates?

A stardate is a floating-point number.
The first season of the series takes place between the stardates 41000.0 and 42000.0.

Define the function `random_stardate`, of type `unit -> float`.
It returns a random stardate from 41000.0 to 42000.0, where 42000.0 is not included.

```ocaml
random_stardate () (* => 41458.15721310934, for example *)
```

## 4. Generate a rounded stardate

Mary's friends complain that there are too many decimal places in the stardates.

Define the function `random_rounded_stardate`, of type `unit -> float`.
It returns a random stardate from 41000.0 to 42000.0 with only one decimal place.
This time, 42000.0 is included.

```ocaml
random_rounded_stardate () (* => 41732.6, for example *)
```

## 5. Pick some starships

For one version of the game, Mary has a list of starships, but needs only a few of them.

Define the function `pick_starships`, of type `string list -> int -> string list`.
It takes a list of different registry numbers and a count, and returns this many of them, picked at random, in any order.
No starship is picked twice.
The count is never larger than the length of the list.

```ocaml
pick_starships ["NCC-5011"; "NCC-1228"; "NCC-7039"; "NCC-3978"] 2
(* => ["NCC-1228"; "NCC-5011"], for example *)
```
