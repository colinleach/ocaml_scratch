# Instructions

Your friend Chandler plans to visit exotic countries all around the world.
Sadly, Chandler is not good at math, and is worried about being cheated when exchanging money on the trip.
Your job is to write a currency calculator for Chandler.

## 1. Estimate the value after exchange

Define the function `exchange_money`, of type `float -> float -> float`.
It takes two arguments:

- the budget: the amount of money that you plan to exchange;
- the exchange rate: the amount of your own currency that is worth one unit of the foreign currency.

It returns the amount of foreign currency that you get.
For example, with a rate of 1.2, you pay 1.2 units of your own money for each unit of foreign money.

```ocaml
exchange_money 127.5 1.2 (* => 106.25 *)
```

## 2. Calculate the money left after an exchange

Define the function `get_change`, of type `float -> float -> float`.
It takes two arguments:

- the budget: the amount of money that you had before the exchange;
- the amount of money that is taken from the budget to be exchanged.

It returns the amount of money that is left.

```ocaml
get_change 127.5 120. (* => 7.5 *)
```

## 3. Calculate the value of the bills

The exchange booth only pays out in bills (also called banknotes), which all have the same value, the *denomination*.

Define the function `get_value_of_bills`, of type `int -> int -> int`.
It takes two arguments:

- the denomination: the value of a single bill;
- the number of bills that you receive.

It returns the total value of the bills.

```ocaml
get_value_of_bills 5 128 (* => 640 *)
```

## 4. Calculate the number of bills

You can only receive whole bills.

Define the function `get_number_of_bills`, of type `float -> int -> int`.
It takes two arguments:

- the amount of money to be paid out, which is never negative;
- the denomination.

It returns the number of whole bills that fit into the amount.

```ocaml
get_number_of_bills 127.5 5 (* => 25 *)
```

## 5. Calculate the leftover amount

The money that does not make up a whole bill stays with the booth.
Chandler wants to know how much that is.

Define the function `get_leftover_of_bills`, of type `float -> int -> float`.
It takes two arguments:

- the amount of money to be paid out, which is never negative;
- the denomination.

It returns the amount that is left after taking out the whole bills.

```ocaml
get_leftover_of_bills 127.5 20 (* => 7.5 *)
```

## 6. Calculate the value after exchange

The booth charges a fee, called the *spread*, by making the exchange rate higher.
The spread is a whole number of percent of the exchange rate.
For example, with a rate of 1.20 and a spread of 10, the fee is 10 percent of 1.20, which is 0.12, so the rate that you pay is 1.32.

Define the function `exchangeable_value`, of type `float -> float -> int -> int -> int`.
It takes four arguments:

- the budget: the amount of money that you plan to exchange;
- the exchange rate before the fee;
- the spread: the fee as a percentage;
- the denomination.

The booth still pays out only whole bills, and keeps the rest.
The function returns the total value of the bills that you receive.

```ocaml
exchangeable_value 127.25 1.20 10 20 (* => 80 *)
exchangeable_value 127.25 1.20 10 5 (* => 95 *)
```
