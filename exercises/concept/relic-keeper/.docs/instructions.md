# Instructions

Deep in the archive of the Builders, the relics are still working.
Lanterns light up when somebody walks by, and chimes ring the hours in rooms that nobody has entered for centuries.
All of them draw *sparks* from one store under the floor, and that store is running low.
You keep account of it.

There are many kinds of relics, and somebody finds a new kind every week.
Whatever it is, you need to know two things: its label, and how many sparks it draws now.
This module type is already defined for you, in both files of the exercise:

```ocaml
module type Relic = sig
  type t

  val label : t -> string
  val draw : t -> int
end
```

You write the modules for two kinds of relics, and a functor that makes a *keeper* for any kind.

## 1. Account for the lanterns

A lantern is a record with its maker, the number of its facets, and whether it is lit:

```ocaml
type t = { maker : string; facets : int; lit : bool }
```

Define two functions in the module `Lantern`:

- `label`, of type `t -> string`, returns the maker followed by `lantern`, with a space between them.
- `draw`, of type `t -> int`, returns the number of sparks.
  A lantern that is lit draws 2 sparks for each facet, and one that is dark draws 1 spark.

```ocaml
let sola_lantern : Lantern.t = { maker = "Sola"; facets = 50; lit = true }
```

```ocaml
Lantern.label sola_lantern (* => "Sola lantern" *)
Lantern.draw sola_lantern (* => 100 *)
```

## 2. Account for the chimes

A chime is a record with its room and its volume:

```ocaml
type t = { room : string; volume : int }
```

Define the same two functions in the module `Chime`:

- `label` returns the room followed by `chime`, with a space between them.
- `draw` returns 5 sparks, and 1 more for every full 10 steps of volume.

```ocaml
let gate : Chime.t = { room = "Gate"; volume = 25 }
let hall : Chime.t = { room = "Hall"; volume = 90 }
```

```ocaml
Chime.label gate (* => "Gate chime" *)
Chime.draw gate (* => 7 *)
```

## 3. Add up the sparks

The functor `Make_keeper` takes a module `R` for one kind of relic.
You write its functions in tasks 3 to 5.
The module type `Keeper`, also defined for you, lists what every keeper contains, and the `.mli` file uses it for the result of your functor.
They must work for every kind of relic, so they can use only what is in the module type `Relic`.

Define the function `total_draw`, of type `relic list -> int`, in `Make_keeper`.
The type `relic` is another name for `R.t`.
It takes a list of relics, and returns how many sparks they draw together.

```ocaml
module Lantern_keeper = Make_keeper (Lantern)
```

```ocaml
Lantern_keeper.total_draw [sola_lantern; { sola_lantern with lit = false }] (* => 101 *)
```

## 4. Write a status line

Define the function `status_line`, of type `relic -> string`, in `Make_keeper`.
It takes a relic, and returns its label, a colon, a space, and the number of sparks followed by `sparks`.
The word is always `sparks`, even for 1:

```ocaml
Lantern_keeper.status_line sola_lantern (* => "Sola lantern: 100 sparks" *)
```

## 5. Find the relic that draws the most

Define the function `most_draw`, of type `relic list -> string option`, in `Make_keeper`.
It takes a list of relics, and returns the label of the one that draws the most sparks.
If there are several, it returns the first of them, and if the list is empty, it returns `None`.

```ocaml
let small_lantern : Lantern.t = { maker = "Ora"; facets = 8; lit = true }
```

```ocaml
Lantern_keeper.most_draw [small_lantern; sola_lantern] (* => Some "Sola lantern" *)
Lantern_keeper.most_draw [] (* => None *)
```

## 6. Make a keeper for the chimes

Now it takes only one line to keep account of another kind of relic.

Define the module `Chime_keeper`, in place of the one in the stub.
It is what your functor makes from `Chime`.

```ocaml
Chime_keeper.total_draw [gate; hall] (* => 21 *)
Chime_keeper.status_line hall (* => "Hall chime: 14 sparks" *)
Chime_keeper.most_draw [gate; hall] (* => Some "Hall chime" *)
```
