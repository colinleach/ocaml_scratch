# Instructions

You are a librarian, and you look after the accounts of the readers.

The *balance* of an account is the amount, in cents, that the reader owes the library.
Two kinds of *entries* change it:

- a positive number is a fine for a book that came back late, which is added to the balance;
- a negative number is a payment, which makes the balance smaller.

The entries of an account are in a list, from the oldest to the newest.
The *opening balance* is what the reader owed before the first of them.

Each task can be solved with a fold, or with a function that is closely related to it.

## 1. Calculate the balance

Define the function `balance`, of type `int -> int list -> int`.
It takes the opening balance and the entries, and returns the balance after all of them.

```ocaml
balance 100 [50; -200; 90] (* => 40 *)
```

## 2. Protect the balance

Some readers pay more than they owe, and the library does not want to be in debt to them.
Such a payment counts only up to what the reader owes, so the balance never goes below 0.

Define the function `protected_balance`, of type `int -> int list -> int`.
It takes the opening balance, which is never negative, and the entries.
It returns the balance after all of them, with every payment limited in this way.

```ocaml
protected_balance 100 [50; -200; 30] (* => 30 *)
```

The balance goes from 100 to 150, then to 0, and then to 30.

## 3. Find the largest entry

Define the function `largest_entry`, of type `int list -> int option`.
It takes the entries, and returns the largest number among them.
If there are no entries, it returns `None`.

```ocaml
largest_entry [20; -90; 80; 35] (* => Some 80 *)
```

## 4. Find the highest balance

When a reader owes a lot, you want to know how bad it ever was.

Define the function `highest_balance`, of type `int -> int list -> int`.
It takes the opening balance and the entries, and returns the highest balance that the account ever had.
The opening balance counts too.
Here, payments are not limited as in task 2.

```ocaml
highest_balance 50 [-30; 90; -20] (* => 110 *)
```

The balance goes from 50 to 20, then to 110, and then to 90.

## 5. Show the running balance

For a letter to the reader, you need the balance after each entry.

Define the function `running_balance`, of type `int -> int list -> int list`.
It takes the opening balance and the entries, and returns a list with the balance after each entry.
Again, payments are not limited.

```ocaml
running_balance 0 [50; -30; -20; 100] (* => [50; 20; 0; 100] *)
```
