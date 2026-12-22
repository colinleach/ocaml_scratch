# Instructions

You write about football, and want to keep track of which players score the most goals.

This type is already defined for you, in both files of the exercise:

```ocaml
type goals = int Map.M(String).t
```

It is a map from the names of players to the number of goals they have scored.
The examples below use this one:

```ocaml
let game = Map.of_alist_exn (module String) [("Betty", 2); ("Cedd", 1)]
```

## 1. Add a goal

Define the function `add_goal`, of type `goals -> string -> goals`.
It takes the goals so far and the name of a player, and returns the goals with one more for this player.
A player who is not in the map yet has scored their first goal.

```ocaml
Map.to_alist (add_goal game "Cedd") (* => [("Betty", 2); ("Cedd", 2)] *)
Map.to_alist (add_goal game "Mario") (* => [("Betty", 2); ("Cedd", 1); ("Mario", 1)] *)
```

## 2. Count the goals

Define the function `count_goals`, of type `string list -> goals`.
It takes a list with the name of the scorer of each goal, and returns how many goals each player has scored.

```ocaml
Map.to_alist (count_goals ["Betty"; "Cedd"; "Betty"]) (* => [("Betty", 2); ("Cedd", 1)] *)
```

## 3. Find the top scorers

Define the function `top_scorers`, of type `goals -> int -> goals`.
It takes the goals and a number, and returns only the players who have scored at least that many.

```ocaml
Map.to_alist (top_scorers game 2) (* => [("Betty", 2)] *)
```

## 4. Format one player

Define the function `format_player`, of type `goals -> string -> string`.
It takes the goals and the name of a player, and returns the name and the number of goals.
A player who is not in the map has not scored any goals.

```ocaml
format_player game "Betty" (* => "Betty: 2" *)
format_player game "Mario" (* => "Mario: 0" *)
```

## 5. Format all players

Define the function `format_players`, of type `goals -> string`.
It takes the goals, and returns one string with all the players, in the order of their names.
There is a comma and a space between two players.

```ocaml
format_players game (* => "Betty: 2, Cedd: 1" *)
```

## 6. Combine two games

Define the function `combine_games`, of type `goals -> goals -> goals`.
It takes the goals of two games, and returns how many goals each player has scored in both games together.

```ocaml
let second_game = Map.of_alist_exn (module String) [("Betty", 3); ("Mario", 4)]
```

```ocaml
Map.to_alist (combine_games game second_game) (* => [("Betty", 5); ("Cedd", 1); ("Mario", 4)] *)
```
