# Instructions

In this exercise you are going to write some code to help you cook a brilliant lasagna from your favorite cooking book.

You have four tasks, all related to the time spent cooking the lasagna.

## 1. Define the expected oven time in minutes

Define `expected_minutes_in_oven`, an `int`: how many minutes the lasagna should be in the oven.
It is a plain value, not a function.

According to the cooking book, that is 40 minutes.

```ocaml
expected_minutes_in_oven (* => 40 *)
```

## 2. Calculate the remaining oven time in minutes

Define the function `remaining_minutes_in_oven`, of type `int -> int`.
It takes the number of minutes the lasagna has already been in the oven, and returns how many more minutes it needs.

```ocaml
remaining_minutes_in_oven 30 (* => 10 *)
```

## 3. Calculate the preparation time in minutes

Define the function `preparation_time_in_minutes`, of type `int -> int`.
It takes the number of layers in the lasagna, and returns how many minutes it takes to prepare them.
Each layer takes 2 minutes.

```ocaml
preparation_time_in_minutes 2 (* => 4 *)
```

## 4. Calculate the total working time in minutes

Define the function `total_time_in_minutes`, of type `int -> int -> int`.
It takes two arguments:

- the number of layers in the lasagna;
- the number of minutes the lasagna has been in the oven.

It returns the total number of minutes you have spent cooking: the preparation time plus the time in the oven so far.

```ocaml
total_time_in_minutes 3 20 (* => 26 *)
```
