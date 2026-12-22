# Instructions

In this exercise you are going to write code to analyze the production of an assembly line in a car factory.
The speed of the assembly line is a whole number from 0 (off) to 10 (the fastest).

At its lowest speed, 1, the line produces 221 cars each hour.
The production increases in step with the speed, so at speed 4 it produces 4 * 221 = 884 cars each hour.
However, at higher speeds more cars have faults, and faulty cars have to be thrown away.

You have three tasks.
Each function takes one argument, the speed, which is always from 0 to 10.

## 1. Calculate the success rate

Define the function `success_rate`, of type `int -> float`.
It takes the speed, and returns the fraction of cars that have no faults.
A success rate of 77% is returned as `0.77`.

This table shows how the speed affects the success rate:

| Speed  | Success rate |
| ------ | ------------ |
| 0      | 0%           |
| 1 to 4 | 100%         |
| 5 to 8 | 90%          |
| 9      | 80%          |
| 10     | 77%          |

```ocaml
success_rate 10 (* => 0.77 *)
```

## 2. Calculate the production rate per hour

Define the function `production_rate_per_hour`, of type `int -> float`.
It takes the speed, and returns the number of working cars produced each hour, taking the success rate into account.
This is an average, so it can have a fractional part.

```ocaml
production_rate_per_hour 6 (* => 1193.4 *)
```

## 3. Calculate the number of working items per minute

Define the function `working_items_per_minute`, of type `int -> int`.
It takes the speed, and returns the number of working cars produced each minute.
A car that is not finished within the minute is not counted.

```ocaml
working_items_per_minute 6 (* => 19 *)
```
