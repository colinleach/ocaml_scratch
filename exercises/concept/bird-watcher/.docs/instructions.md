# Instructions

You are an avid bird watcher who keeps track of how many birds visit your garden.
You used to write down the counts in a notebook, but now you have put them into an array, and want to find out more about them.

The array has the number of birds for each day, starting with the first day.
The examples below use this one:

```ocaml
let birds = [|2; 5; 0; 7; 4; 1; 3; 0; 2; 5; 0; 1; 3; 1|]
```

The tests cannot see how you solve a task, but try to use loops.

## 1. Count all the birds

Define the function `total_bird_count`, of type `int array -> int`.
It takes the counts, and returns the number of birds on all the days together.

```ocaml
total_bird_count birds (* => 34 *)
```

## 2. Count the birds in a week

Define the function `birds_in_week`, of type `int array -> int -> int`.
It takes the counts and the number of a week, and returns the number of birds in that week.
The first week is week 1.
The week you ask for always has all of its seven days in the array.

```ocaml
birds_in_week birds 2 (* => 12 *)
```

## 3. Fix a mistake

You find out that one bird was hiding in a far corner of the garden, and you did not count it.
It was there on the first day, and on every second day after that.

Define the function `fix_bird_count_log`, of type `int array -> unit`.
It takes the counts, and changes the array: it adds 1 to the first day, the third day, the fifth day, and so on.

```ocaml
let few_birds = [|2; 5; 0; 7; 4; 1|]
```

```ocaml
fix_bird_count_log few_birds;
few_birds
(* => [|3; 5; 1; 7; 5; 1|] *)
```

## 4. Find out how long it took

Define the function `days_to_reach`, of type `int array -> int -> int option`.
It takes the counts and a goal, which is a number of birds and at least 1.
It returns after how many days you had counted at least that many birds in total.
If you never did, it returns `None`.

```ocaml
days_to_reach birds 10 (* => Some 4 *)
days_to_reach birds 100 (* => None *)
```

After 3 days, there were 7 birds, and after 4 days, there were 14.

## 5. Find the last day without birds

Define the function `last_day_without_birds`, of type `int array -> int option`.
It takes the counts, and returns the position in the array of the last day when there were no birds.
If there were birds on every day, it returns `None`.

```ocaml
last_day_without_birds birds (* => Some 10 *)
```
