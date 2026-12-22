# Instructions

You suddenly feel a strong urge to dust off your old Blorkemon cards.
Each card shows a monster and its power, and if you are lucky, the card is also shiny.

This type is already defined for you, in both files of the exercise:

```ocaml
type card = { monster : string; power : int; shiny : bool }
```

The examples below use these cards:

```ocaml
let newthree = { monster = "Newthree"; power = 120; shiny = false }
let scientuna = { monster = "Scientuna"; power = 6; shiny = true }
let bitterfree = { monster = "Bitterfree"; power = 6; shiny = false }
```

## 1. Compare the power of two cards

Define the function `compare_power`, of type `card -> card -> int`.
It is a comparison function: it returns a positive number if the first card has more power, a negative number if the second card has more, and 0 if both have the same.

```ocaml
compare_power newthree scientuna > 0 (* => true *)
compare_power scientuna bitterfree (* => 0 *)
```

## 2. Find the strongest card

Define the function `strongest_card`, of type `card list -> card option`.
It takes a list of cards, and returns the one with the most power, or `None` if there are no cards.
You can assume that no other card has the same power as the strongest.

```ocaml
strongest_card [scientuna; newthree] (* => Some { monster = "Newthree"; power = 120; shiny = false } *)
```

## 3. Sort the cards by monster

To compare your collection with the official list, you need it in alphabetical order.

Define the function `sort_by_monster`, of type `card list -> card list`.
It takes a list of cards, and returns it sorted by the names of the monsters.
All the monsters in the list are different.

For `[scientuna; newthree; bitterfree]`, the result is `[bitterfree; newthree; scientuna]`.

## 4. Put the coolest cards first

Every shiny card is cooler than any card that is not shiny.
Between two shiny cards, or two that are not shiny, the one with more power is cooler.

Define the function `sort_by_coolness`, of type `card list -> card list`.
It takes a list of cards, and returns it with the coolest card first and the least cool last.
No two cards in the list are equally cool.

For `[newthree; bitterfree; scientuna]`, the result is `[scientuna; newthree; bitterfree]`.

## 5. Compare the shiny power

Being shiny is not just for show.
In a battle between two monsters with the same power, a shiny one will always win over one that is not.

Define the function `compare_shiny_power`, of type `card -> card -> int`.
It is a comparison function that looks at the power first.
If that is the same, a shiny card is greater than one that is not shiny.

```ocaml
compare_shiny_power newthree scientuna > 0 (* => true *)
compare_shiny_power bitterfree scientuna < 0 (* => true *)
```

## 6. Predict the winner

Define the function `expected_winner`, of type `card -> card -> string`.
It takes two cards, and returns the name of the monster on the card with more shiny power.
If both have the same, it returns `"too close to call"`.

```ocaml
expected_winner newthree scientuna (* => "Newthree" *)
expected_winner scientuna scientuna (* => "too close to call" *)
```
