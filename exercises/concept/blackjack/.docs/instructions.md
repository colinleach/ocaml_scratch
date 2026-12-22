# Instructions

In this exercise you will simulate the first turn of a [Blackjack][wiki-blackjack] game.

You will receive two cards, and will be able to see one card of the dealer, the person who runs the game.
Each card is represented by a string, such as `"ace"`, `"king"` or `"three"`.

You will follow a strategy that your friend Alex has been developing.
It is not perfect yet, but it is a start.

## 1. Calculate the value of a card

Define the function `card_value`, of type `string -> int`.
It takes a card, and returns its value:

| Card    | Value | Card    | Value |
| ------- | ----- | ------- | ----- |
| `ace`   | 11    | `eight` | 8     |
| `two`   | 2     | `nine`  | 9     |
| `three` | 3     | `ten`   | 10    |
| `four`  | 4     | `jack`  | 10    |
| `five`  | 5     | `queen` | 10    |
| `six`   | 6     | `king`  | 10    |
| `seven` | 7     | other   | 0     |

```ocaml
card_value "ace" (* => 11 *)
card_value "joker" (* => 0 *)
```

In a real game an ace can count as 1 or 11, but here it is always 11.

## 2. Name a hand

Alex has a name for each kind of hand, which depends on the total value of your two cards:

| Total    | Name             |
| -------- | ---------------- |
| 22       | `"pair of aces"` |
| 21       | `"blackjack"`    |
| 17 to 20 | `"strong"`       |
| 12 to 16 | `"medium"`       |
| up to 11 | `"weak"`         |

Define the function `hand_name`, of type `int -> string`.
It takes the total value of two cards, which is never more than 22, and returns the name.

```ocaml
hand_name 18 (* => "strong" *)
hand_name 9 (* => "weak" *)
```

## 3. Decide what to do in the first turn

There are four options, each with a letter:

- stand (`"S"`), to take no more cards;
- hit (`"H"`), to take another card;
- split (`"P"`), to play each card as a hand of its own;
- win (`"W"`), when the game is over at once.

Alex's strategy depends on your hand and on the value of the dealer's card:

| Your hand        | The dealer's card      | Option |
| ---------------- | ---------------------- | ------ |
| `"pair of aces"` | any                    | `"P"`  |
| `"blackjack"`    | worth less than 10     | `"W"`  |
| `"blackjack"`    | worth 10 or more       | `"S"`  |
| `"strong"`       | any                    | `"S"`  |
| `"medium"`       | worth less than 7      | `"S"`  |
| `"medium"`       | worth 7 or more        | `"H"`  |
| `"weak"`         | any                    | `"H"`  |

Define the function `first_turn`, of type `string -> string -> string -> string`.
It takes your two cards and then the dealer's card, and returns the option to choose.

```ocaml
first_turn "ace" "ace" "jack" (* => "P" *)
first_turn "ace" "king" "ace" (* => "S" *)
first_turn "five" "queen" "ace" (* => "H" *)
```

[wiki-blackjack]: https://en.wikipedia.org/wiki/Blackjack
