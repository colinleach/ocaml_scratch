# Instructions

Lilly the alien has cooked a lot of lasagna with the help of your functions.
Now Lilly has some wishes, to make them easier to use for different recipes, and there are leftovers to share.

This type is already defined for you, in both files of the exercise:

```ocaml
type style =
  | Very_short
  | Shorter
  | Normal
  | Longer
  | Very_long
```

## 1. Calculate the preparation time

For most lasagnas, it takes 19 minutes to prepare a layer, but some cooks are faster or slower.

Define the function `preparation_time`, of type `?minutes_per_layer:int -> string list -> int`.
It takes a list with the names of the layers, and returns how many minutes it takes to prepare them.
The optional argument `~minutes_per_layer` is the time for one layer, and 19 by default.

```ocaml
preparation_time ["sauce"; "cheese"; "macaroni"] (* => 57 *)
preparation_time ~minutes_per_layer:5 ["sauce"; "cheese"] (* => 10 *)
```

## 2. Choose a cooking style

The usual time in the oven is 337 minutes, but some aliens like it longer or shorter:

| Style        | Minutes |
| ------------ | ------- |
| `Very_short` | 137     |
| `Shorter`    | 237     |
| `Normal`     | 337     |
| `Longer`     | 437     |
| `Very_long`  | 537     |

Define the function `expected_minutes_in_oven`, of type `?style:style -> unit -> int`.
It returns the number of minutes for the optional argument `~style`, which is `Normal` by default.
Its only other argument is `()`.

```ocaml
expected_minutes_in_oven () (* => 337 *)
expected_minutes_in_oven ~style:Shorter () (* => 237 *)
```

## 3. Calculate the remaining time in the oven

Define the function `remaining_minutes_in_oven`, of type `?style:style -> int -> int`.
It takes the number of minutes that the lasagna has been in the oven, and returns how many minutes are left.
It has the same optional argument `~style` as the function in task 2.

```ocaml
remaining_minutes_in_oven 100 (* => 237 *)
remaining_minutes_in_oven ~style:Longer 100 (* => 337 *)
```

## 4. Split the leftovers

Lilly wants to share the leftovers with you.
Both of you look for containers at home, and each container holds a weight of 1.

Define the function `split_leftovers`, of type `?human:int -> ?alien:int -> int -> int`.
It takes the weight of the leftovers, and returns how much is left when all the containers are full.
The optional arguments `~human` and `~alien` are the numbers of your containers and of Lilly's.
Each of them is 10 by default.
There is always enough lasagna to fill all the containers.

```ocaml
split_leftovers ~human:10 ~alien:5 20 (* => 5 *)
split_leftovers ~human:4 20 (* => 6 *)
split_leftovers 20 (* => 0 *)
```

## 5. Describe the leftovers

Sometimes nobody has weighed the leftovers yet.

Define the function `describe_leftovers`, of type `?human:int -> ?alien:int -> ?weight:int -> unit -> string`.
It has the optional arguments `~human` and `~alien`, which mean the same as in task 4, and `~weight`, the weight of the leftovers.
Its only other argument is `()`.
It returns one of these strings:

- `"Just split it"`, if there is no weight;
- `"Someone was hungry"`, if the weight is 0;
- otherwise, how much is left when all the containers are full, as in `"5 left over"`.

```ocaml
describe_leftovers ~human:5 () (* => "Just split it" *)
describe_leftovers ~weight:0 () (* => "Someone was hungry" *)
describe_leftovers ~weight:25 () (* => "5 left over" *)
```
