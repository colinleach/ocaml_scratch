# Instructions

[Go][wiki-go] is a board game for two players, Black and White, who take turns to place a stone.
You are writing a program that plays Go.
The rules are written already, and your part is to apply them.

These types are already defined for you, in both files of the exercise:

```ocaml
type player =
  | Black
  | White

type game = {
  white_captured_stones : int;
  black_captured_stones : int;
  player : player;
  error : string;
}

type rule = game -> (game, string) Result.t
```

`rule` is another name for the type of a function.
A rule takes a game with a new stone.
It returns `Ok` with the game, which it may have changed, or `Error` with a message if the move breaks the rule.

There are four rules:

1. The *one stone rule*: there can be only one stone at a point.
2. The *capture rule*: a stone can capture stones of the other player.
3. The *liberty rule*: you cannot place a stone where it would be captured at once.
4. The *ko rule*: you cannot make a move that takes the board back to where it was before.

The capture rule only changes the game, and cannot be broken.
So its type is not `rule`, but `game -> game`.

## 1. Define `let*`

Define the binding operator `let*` for results.
If the result on its right is `Ok`, it goes on with the content, and if it is an `Error`, it stops with that error.

The name goes in parentheses, as in the stub.
`half` is an example of a function that can fail:

```ocaml
let half n = if n % 2 = 0 then Ok (n / 2) else Error "odd"

let quarter n =
  let* halved = half n in
  half halved
```

```ocaml
quarter 8 (* => Ok 2 *)
quarter 6 (* => Error "odd" *)
```

## 2. Apply two rules

Define the function `apply_two_rules`, of type `game -> rule -> rule -> (game, string) Result.t`.
It takes a game and two rules.
It applies the first rule to the game, and the second rule to the game that the first one returns.
If a rule is broken, the result is its error, and no other rule is applied.

The examples from here on use this game, and these simple rules:

```ocaml
let start =
  { white_captured_stones = 0; black_captured_stones = 0; player = Black; error = "" }

let pass game = Ok game
let break_ko _ = Error "ko"
let capture game = { game with black_captured_stones = 1 }
```

```ocaml
apply_two_rules start pass break_ko (* => Error "ko" *)
```

## 3. Change the player

Define the function `change_player`, of type `game -> game`.
It takes a game, and returns it with the other player: Black after White, and White after Black.

```ocaml
(change_player start).player (* => White *)
```

## 4. Try a move

Define the function `try_move`, of type `game -> rule -> (game -> game) -> rule -> rule -> (game, string) Result.t`.
It takes a game, and then the four rules, in the order of the list above.
It applies the rules in that order, each to the game that the one before returned.

- If no rule is broken, the result is `Ok` with the game after all the rules, and with the other player.
- Otherwise, the result is the error of the first broken rule.

```ocaml
try_move start pass capture pass break_ko (* => Error "ko" *)
```

## 5. Play a move

Define the function `play`, of type `game -> rule -> (game -> game) -> rule -> rule -> game`.
It takes the same arguments as `try_move`, but returns a game:

- If no rule is broken, it is the game after the move, as in task 4.
- Otherwise, it is the *original* game, with the message in the field `error`.

```ocaml
(play start pass capture pass pass).player (* => White *)
(play start pass capture pass break_ko).error (* => "ko" *)
```

[wiki-go]: https://en.wikipedia.org/wiki/Go_(game)
