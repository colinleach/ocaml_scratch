# Instructions

You are a wizard, and keep your treasures in magical chests.
A treasure can be anything: a gem, a pile of coins, or a list of secret numbers.
Every chest has a password.

This type is already defined for you, in both files of the exercise:

```ocaml
type 'a chest = { password : string; treasure : 'a }
```

All your functions must work for chests with any kind of treasure.
The examples below use these:

```ocaml
let ruby = { password = "abc"; treasure = "ruby" }
let coins = { password = "abc"; treasure = 100 }
let numbers = { password = "123"; treasure = [1; 2; 3] }
```

## 1. Make a chest

Define the function `make_chest`, of type `string -> 'a -> 'a chest`.
It takes a password and a treasure, and returns a chest with both.

```ocaml
make_chest "xyz" "opal" (* => { password = "xyz"; treasure = "opal" } *)
```

## 2. Get the treasure

Define the function `get_treasure`, of type `'a chest -> string -> 'a option`.
It takes a chest and a password.
If the password is right, it returns the treasure, and otherwise `None`.

```ocaml
get_treasure ruby "abc" (* => Some "ruby" *)
get_treasure coins "123" (* => None *)
```

## 3. Change the treasure

You know spells that work through a closed lid.

Define the function `change_treasure`, of type `'a chest -> ('a -> 'b) -> 'b chest`.
It takes a chest and a spell, which is a function.
It returns a chest with the same password, in which the treasure is the result of the spell.
The new treasure can have another type.

```ocaml
change_treasure coins (fun number -> 2 * number) (* => { password = "abc"; treasure = 200 } *)
change_treasure numbers List.length (* => { password = "123"; treasure = 3 } *)
```

## 4. Swap two treasures

Define the function `swap_treasures`, of type `'a chest -> 'b chest -> 'b chest * 'a chest`.
It takes two chests, and returns a tuple with both of them after their treasures have changed places.
Each chest keeps its own password.

```ocaml
swap_treasures ruby numbers
(* => ({ password = "abc"; treasure = [1; 2; 3] }, { password = "123"; treasure = "ruby" }) *)
```

## 5. Combine two chests

You are running out of space.

Define the function `combine_chests`, of type `'a chest -> 'b chest -> ('a * 'b) chest option`.
It takes two chests.
If they have the same password, it returns one chest with this password, in which the treasure is a tuple of both treasures.
Otherwise, it returns `None`.

```ocaml
combine_chests ruby coins (* => Some { password = "abc"; treasure = ("ruby", 100) } *)
combine_chests ruby numbers (* => None *)
```

## 6. Open many chests

You have found a password on an old piece of paper, but do not remember which chests it opens.

Define the function `open_all`, of type `'a chest list -> string -> 'a list`.
It takes a list of chests and a password, and returns the treasures of all the chests that this password opens, in the same order.

```ocaml
open_all [ruby; make_chest "xyz" "opal"; make_chest "abc" "pearl"] "abc" (* => ["ruby"; "pearl"] *)
```
