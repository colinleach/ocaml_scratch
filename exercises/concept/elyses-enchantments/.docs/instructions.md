# Instructions

Elyse wants to become a magician, and has to practice some basics.
She has a stack of cards that she wants to manipulate.

To make things easier, she uses only the cards 1 to 10, so a stack can be an array of integers.
The first card in the array is at the *bottom* of the stack, and the last one is at the *top*.
Positions are counted from 0.

## 1. Get a card

To pick a card, define the function `get_card`, of type `int array -> int -> int`.
It takes a stack and a position, and returns the card at that position.

```ocaml
get_card [|1; 2; 4; 1|] 2 (* => 4 *)
```

## 2. Exchange a card

Now for some sleight of hand.

Define the function `set_card`, of type `int array -> int -> int -> unit`.
It takes a stack, a position and a new card.
It changes the stack, and puts the new card at that position.

```ocaml
let stack = [|1; 2; 4; 1|]
```

```ocaml
set_card stack 2 6;
stack
(* => [|1; 2; 6; 1|] *)
```

## 3. Make a stack out of thin air

Define the function `make_stack`, of type `int -> int -> int array`.
It takes a card and a number, and returns a new stack with that many copies of the card.

```ocaml
make_stack 7 3 (* => [|7; 7; 7|] *)
```

## 4. Enchant a stack

Elyse's favorite spell doubles the value of every card.

Define the function `enchant`, of type `int array -> int array`.
It takes a stack, and returns a new one in which each card is doubled.
The old stack stays as it is.

```ocaml
enchant [|1; 2; 4; 1|] (* => [|2; 4; 8; 2|] *)
```

## 5. Swap the top and the bottom

Define the function `swap_top_and_bottom`, of type `int array -> unit`.
It takes a stack with at least one card.
It changes the stack, and exchanges the card at the top and the one at the bottom.

```ocaml
let another_stack = [|5; 9; 7; 1|]
```

```ocaml
swap_top_and_bottom another_stack;
another_stack
(* => [|1; 9; 7; 5|] *)
```

## 6. Find a card

Define the function `find_card`, of type `int array -> int -> int option`.
It takes a stack and a card, and returns the position of the card.
If the card is in the stack more than once, it returns the lowest position, and if it is not there at all, it returns `None`.

```ocaml
find_card [|5; 9; 7; 1|] 7 (* => Some 2 *)
find_card [|5; 9; 7; 1|] 10 (* => None *)
```

## 7. Add up a stack

Define the function `stack_total`, of type `int array -> int`.
It takes a stack, and returns the sum of all its cards.

```ocaml
stack_total [|1; 2; 4; 1|] (* => 8 *)
```

## 8. Swap two cards by their values

For her last trick, Elyse asks the audience to name two cards, and makes them change places.

Define the function `swap_cards`, of type `int array -> int -> int -> bool`.
It takes a stack and two cards.
If both cards are in the stack, it changes the stack, exchanges the two, and returns `true`.
If a card is there more than once, the one at the lowest position counts.
If one of the cards is not there, the stack stays as it is, and the result is `false`.

```ocaml
let magic_stack = [|5; 9; 7; 1|]
```

```ocaml
swap_cards magic_stack 9 1 (* => true *)
magic_stack (* => [|5; 1; 7; 9|] *)
swap_cards magic_stack 9 10 (* => false *)
```
