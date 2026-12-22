# Instructions

You are a big sports fan, and you have just discovered basketball.
You keep notes about the teams, their coaches, and the numbers of games they have won and lost.

As you do not have a favorite team yet, you are also working on a way to decide which teams to root for.

These types are already defined for you, in both files of the exercise:

```ocaml
type coach = { name : string; former_player : bool }
type stats = { wins : int; losses : int }
type team = { name : string; coach : coach; stats : stats }
```

`former_player` tells whether the coach used to be a player.
Note that `coach` and `team` both have a field `name`.

## 1. Create a coach

Define the function `create_coach`, of type `string -> bool -> coach`.
It takes the name of a coach, and whether the coach is a former player, and returns the record:

```ocaml
create_coach "Larry Bird" true (* => { name = "Larry Bird"; former_player = true } *)
```

## 2. Create the stats of a team

Define the function `create_stats`, of type `int -> int -> stats`.
It takes the number of wins and the number of losses, and returns the record:

```ocaml
create_stats 58 24 (* => { wins = 58; losses = 24 } *)
```

## 3. Create a team

Define the function `create_team`, of type `string -> coach -> stats -> team`.
It takes the name of a team, its coach and its stats, and returns the record.

```ocaml
let larry_bird = create_coach "Larry Bird" true
let pacers = create_team "Indiana Pacers" larry_bird (create_stats 58 24)
```

```ocaml
pacers.name (* => "Indiana Pacers" *)
pacers.coach.name (* => "Larry Bird" *)
pacers.stats.wins (* => 58 *)
```

The examples below use this team.

## 4. Replace the coach

Owners are impatient, and a few bad results often mean a new coach.

Define the function `replace_coach`, of type `team -> coach -> team`.
It takes a team and its new coach, and returns the team with that coach.
Everything else stays the same.

```ocaml
let isiah_thomas = create_coach "Isiah Thomas" true
let new_pacers = replace_coach pacers isiah_thomas
```

```ocaml
new_pacers.coach.name (* => "Isiah Thomas" *)
new_pacers.name (* => "Indiana Pacers" *)
```

## 5. Add a win

Define the function `add_win`, of type `team -> team`.
It takes a team that has just won a game, and returns the team with one more win.
Everything else stays the same.

```ocaml
(add_win pacers).stats (* => { wins = 59; losses = 24 } *)
```

## 6. Check for the same team

Sometimes you write down the same team twice, and want to find out.

Define the function `is_same_team`, of type `team -> team -> bool`.
It takes two teams, and returns `true` if everything about them is the same: the name, both facts about the coach, and both numbers in the stats.
Otherwise, it returns `false`.

```ocaml
is_same_team pacers pacers (* => true *)
is_same_team pacers new_pacers (* => false *)
```

## 7. Decide whether to root for a team

You have watched many games, and now you have your rules.
You root for a team if at least one of these is true:

- the name of the coach is "Gregg Popovich";
- the coach is a former player;
- the name of the team is "Chicago Bulls";
- the team has won 60 games or more;
- the team has more losses than wins.

Define the function `root_for_team`, of type `team -> bool`.
It takes a team, and returns whether you root for it.

```ocaml
root_for_team pacers (* => true *)
```
