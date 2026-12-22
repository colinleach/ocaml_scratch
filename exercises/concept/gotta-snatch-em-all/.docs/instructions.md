# Instructions

Your nostalgia for Blorkemon™️ cards shows no sign of slowing down.
You have even started to collect them again, and you want your friends to join you.

Having a card twice is not interesting when the goal is to get all of them, so a collection is a set.
This type is already defined for you, in both files of the exercise:

```ocaml
type collection = Set.M(String).t
```

## 1. Start a collection

You find an old stash of cards at a flea market.

Define the function `new_collection`, of type `string list -> collection`.
It takes a list of cards, which can have duplicates, and returns a collection with these cards.

```ocaml
Set.to_list (new_collection ["Scientuna"; "Newthree"; "Newthree"])
(* => ["Newthree"; "Scientuna"] *)
```

The examples below use these two collections:

```ocaml
let mine = Set.of_list (module String) ["Newthree"; "Phiery"; "Scientuna"]
let theirs = Set.of_list (module String) ["Garilord"; "Scientuna"]
```

## 2. Grow the collection

Define the function `add_card`, of type `collection -> string -> bool * collection`.
It takes a collection and a card, and returns a tuple with two elements:

- `true` if the card is new, or `false` if it was in the collection already;
- the collection with the card.

```ocaml
let is_new, more_cards = add_card mine "Garilord"
```

```ocaml
is_new (* => true *)
Set.to_list more_cards (* => ["Garilord"; "Newthree"; "Phiery"; "Scientuna"] *)
```

## 3. Start trading

Not every trade is a good one.
You cannot give away a card that you do not have, and you should not trade for one that you have already.

Define the function `trade_card`, of type `collection -> string -> string -> collection option`.
It takes your collection, the card that you give away, and the card that you get.
If the trade is a good one, it returns the collection after the trade, and otherwise `None`.

```ocaml
Option.map (trade_card mine "Phiery" "Garilord") ~f:Set.to_list
(* => Some ["Garilord"; "Newthree"; "Scientuna"] *)

Option.map (trade_card mine "Phiery" "Scientuna") ~f:Set.to_list
(* => None *)
```

## 4. Count the cards that they do not have

Time to feel good about your collection.

Define the function `extra_cards`, of type `collection -> collection -> int`.
It takes your collection and that of a friend, and returns how many of your cards your friend does not have.

```ocaml
extra_cards mine theirs (* => 2 *)
```

## 5. Find the cards that everybody has

You and your friends wonder which cards are so common that all of you have them.

Define the function `boring_cards`, of type `collection -> collection list -> string list`.
It takes your collection and a list with those of your friends, and returns the cards that are in every collection, in alphabetical order.

```ocaml
boring_cards mine [theirs] (* => ["Scientuna"] *)
```

## 6. Count all the cards

Define the function `total_cards`, of type `collection list -> int`.
It takes a list of collections, and returns how many different cards there are in all of them together.

```ocaml
total_cards [mine; theirs] (* => 4 *)
```

## 7. Split off the shiny cards

Your nephew is coming to visit, and children like shiny things.
The names of shiny cards start with the word `Shiny` and a space.

Define the function `split_shiny_cards`, of type `collection -> string list * string list`.
It takes a collection, and returns two lists: the shiny cards and the others, both in alphabetical order.

```ocaml
split_shiny_cards (Set.of_list (module String) ["Shiny Phiery"; "Scientuna"; "Newthree"])
(* => (["Shiny Phiery"], ["Newthree"; "Scientuna"]) *)
```
