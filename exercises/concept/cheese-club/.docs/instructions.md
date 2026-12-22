# Instructions

You are starting a cheese club, which will choose new cheeses to offer its members, based on their tastes.

New members fill out a survey, and rate each of several cheeses from 1 to 5 stars.
It turns out that some customers are *emphatic*: they rate every cheese either 1 or 5, with nothing in between.
Their ratings would mislead the club's main program, so they are handled separately.
You are going to write some functions to prepare their data.

Each of the first five tasks needs only one call to a function from the module `List`, and the last one needs two, though you are free to solve them in another way.

## 1. Read the ratings

The answers in a survey arrive as strings.
Some customers write something else in place of a rating, and those answers have to be left out.

Define the function `read_ratings`, of type `string list -> int list`.
It takes the answers of a customer, and returns those that are integers, in the same order:

```ocaml
read_ratings ["4"; "yum"; ""; "2"] (* => [4; 2] *)
```

There is no need to check that a rating is between 1 and 5.

## 2. Recognize an emphatic customer

Define the function `is_emphatic`, of type `int list -> bool`.
It takes the ratings of a customer, and returns `true` if every rating is either 1 or 5, and `false` otherwise:

```ocaml
is_emphatic [2; 3; 4; 4; 1] (* => false *)
is_emphatic [1; 5; 5; 1; 5] (* => true *)
```

## 3. Pick out the emphatic customers

Define the function `emphatics`, of type `int list list -> int list list`.
It takes a list with the ratings of several customers, one list for each customer.
It returns the lists of the customers who are emphatic, in the same order:

```ocaml
emphatics [[2; 3; 5]; [1; 1; 5]; [4; 5; 5]; [5; 5; 1]] (* => [[1; 1; 5]; [5; 5; 1]] *)
```

## 4. Change ratings to binary

Emphatic customers use only ratings of 1 and 5, so it is simpler to change these to 0 and 1.

Define the function `to_binary`, of type `int list -> int list`.
It takes the ratings of an emphatic customer, and returns them with each 1 changed to 0, and each 5 changed to 1:

```ocaml
to_binary [1; 1; 5; 5; 1] (* => [0; 0; 1; 1; 0] *)
```

## 5. Make a matrix

The club's program works with a *matrix*: a list of rows, with one row of binary ratings for each customer.

Define the function `to_binary_matrix`, of type `int list list -> int list list`.
It takes a list with the ratings of several emphatic customers, and returns the matrix:

```ocaml
to_binary_matrix [[1; 1; 5]; [5; 5; 1]] (* => [[0; 0; 1]; [1; 1; 0]] *)
```

## 6. Find the score of a cheese

Each position in a row belongs to one cheese, and a 1 means that the customer liked it.
The score of a cheese is the number of customers who liked it.

Define the function `cheese_score`, of type `int list list -> int -> int`.
It takes a matrix and the position of a cheese, counting from 0, and returns the score of that cheese.
Every row has a rating at that position.

`List.nth` returns the element at a position, as an option:

```ocaml
List.nth [5; 6; 7] 1 (* => Some 6 *)
```

These are two scores:

```ocaml
cheese_score [[0; 0; 1]; [1; 1; 0]; [1; 0; 0]] 0 (* => 2 *)
cheese_score [[0; 0; 1]; [1; 1; 0]; [1; 0; 0]] 2 (* => 1 *)
```
