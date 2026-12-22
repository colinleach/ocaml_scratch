# Instructions

You are an avid bird watcher who keeps track of how many birds have visited your garden each day.
Now you want to write some functions to work with the data.

You store the data as a list of integers.
The first number is the number of birds that visited your garden today, the second is the number yesterday, and so on.

Tasks 1 and 2 need only the front of the list.
Tasks 3 to 6 need to look further along the list, so write them with recursion.

## 1. Check how many birds visited today

Define the function `today`, of type `int list -> int option`.
It takes a list of daily bird counts, and returns today's count.
If the list is empty, it returns `None`.

```ocaml
today [2; 5; 1] (* => Some 2 *)
```

## 2. Increment today's count

Another bird has just arrived.

Define the function `increment_day_count`, of type `int list -> int list`.
It takes a list of daily bird counts, and returns the list with today's count increased by 1.
If the list is empty, this is the first bird, so it returns `[1]`.

```ocaml
increment_day_count [4; 0; 2] (* => [5; 0; 2] *)
```

## 3. Check if there was a day with no birds

Define the function `has_day_without_birds`, of type `int list -> bool`.
It takes a list of daily bird counts.
It returns `true` if there was at least one day when no birds visited your garden, and `false` otherwise.

```ocaml
has_day_without_birds [2; 0; 4] (* => true *)
has_day_without_birds [3; 8; 1; 5] (* => false *)
```

## 4. Calculate the total number of birds

Define the function `total`, of type `int list -> int`.
It takes a list of daily bird counts, and returns the number of birds on all the days together.

```ocaml
total [4; 0; 9; 0; 5] (* => 18 *)
```

## 5. Count the busy days

Some days are busier than others.
A busy day is one when five or more birds visited your garden.

Define the function `busy_days`, of type `int list -> int`.
It takes a list of daily bird counts, and returns the number of busy days.

```ocaml
busy_days [4; 5; 0; 0; 6] (* => 2 *)
```

## 6. Fix the counts

You find out that one bird was hiding in the bushes every day, and you never counted it.

Define the function `fix_counts`, of type `int list -> int list`.
It takes a list of daily bird counts, and returns a new list with every count increased by 1.

```ocaml
fix_counts [4; 0; 9] (* => [5; 1; 10] *)
```
