# Instructions

You work at a pizza place that delivers to customers, and you are writing the functions that calculate the prices.

There are three kinds of pizza:

- Margherita, for 7 dollars;
- Caprese, for 9 dollars;
- Formaggio, for 10 dollars.

Customers can have extras on any pizza, as often as they like:

- extra sauce, for 1 dollar;
- extra toppings, for 2 dollars.

This type is already defined for you, in both files of the exercise:

```ocaml
type pizza =
  | Margherita
  | Caprese
  | Formaggio
  | Extra_sauce of pizza
  | Extra_toppings of pizza
```

A Caprese with extra sauce, and extra toppings twice, is `Extra_toppings (Extra_toppings (Extra_sauce Caprese))`.

## 1. Calculate the price of a pizza

Define the function `pizza_price`, of type `pizza -> int`.
It takes a pizza, and returns its price with all the extras:

```ocaml
pizza_price Caprese (* => 9 *)
pizza_price (Extra_toppings (Extra_sauce Caprese)) (* => 12 *)
```

## 2. Calculate the price of an order

The delivery of a small order costs extra:

- for an order of one pizza, there is a fee of 3 dollars;
- for an order of two pizzas, there is a fee of 2 dollars.

Define the function `order_price`, of type `pizza list -> int`.
It takes the pizzas in an order, and returns the price of all of them, with the fee.
An empty order costs nothing.

```ocaml
order_price [Margherita] (* => 10 *)
order_price [Margherita; Formaggio] (* => 19 *)
order_price [Margherita; Formaggio; Caprese] (* => 26 *)
```

## 3. Count the extra toppings

The kitchen wants to know how many portions of extra toppings to prepare.

Define the function `count_toppings`, of type `pizza -> int`.
It takes a pizza, and returns how many times extra toppings were added:

```ocaml
count_toppings (Extra_toppings (Extra_sauce (Extra_toppings Caprese))) (* => 2 *)
count_toppings (Extra_sauce Margherita) (* => 0 *)
```

## 4. Leave out the extra sauce

The kitchen has run out of sauce, so nobody can have any extra.

Define the function `remove_sauce`, of type `pizza -> pizza`.
It takes a pizza, and returns the same pizza without any extra sauce.
The extra toppings stay.

```ocaml
remove_sauce (Extra_toppings (Extra_sauce Caprese)) (* => Extra_toppings Caprese *)
```
