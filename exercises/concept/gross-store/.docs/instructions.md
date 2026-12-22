# Instructions

A friend of yours has an old wholesale store called *Gross Store*.
The name comes from the units in which the store sells everything: a *gross* is a dozen dozens, or 144 pieces.
Your friend asks you to write a program for the bills of the customers.

A bill is a hash table with the number of pieces of each item.
The units are in a hash table too.
This type is already defined for you, in both files of the exercise:

```ocaml
type table = (string, int) Hashtbl.t
```

## 1. Store the units

These are the units:

| Unit                 | Pieces |
| -------------------- | ------ |
| `quarter of a dozen` | 3      |
| `half a dozen`       | 6      |
| `dozen`              | 12     |
| `small gross`        | 120    |
| `gross`              | 144    |
| `great gross`        | 1728   |

Define `units`, of type `table`, with the number of pieces for each unit.
It is a value, not a function.

```ocaml
Hashtbl.find units "dozen" (* => Some 12 *)
```

## 2. Start a new bill

Define the function `new_bill`, of type `unit -> table`.
It returns a new bill, without any items.
Each call makes another bill.

```ocaml
let bill = new_bill ()
```

```ocaml
Hashtbl.length bill (* => 0 *)
```

## 3. Add an item

Define the function `add_item`, of type `table -> string -> string -> bool`.
It takes a bill, the name of an item, and the name of a unit.

- If there is no such unit, it changes nothing, and returns `false`.
- Otherwise, it adds the pieces in one unit to those that are on the bill for this item, and returns `true`.

```ocaml
add_item bill "carrot" "dozen" (* => true *)
add_item bill "carrot" "half a dozen" (* => true *)
add_item bill "carrot" "handful" (* => false *)
Hashtbl.find bill "carrot" (* => Some 18 *)
```

## 4. Remove an item

Customers can change their minds.

Define the function `remove_item`, of type `table -> string -> string -> bool`.
It takes a bill, the name of an item, and the name of a unit.

- If the item is not on the bill, if there is no such unit, or if there are fewer pieces on the bill than in the unit, it changes nothing, and returns `false`.
- Otherwise, it takes the pieces in one unit off the bill, and returns `true`.
  If no pieces are left, the item disappears from the bill.

```ocaml
remove_item bill "carrot" "gross" (* => false *)
remove_item bill "carrot" "dozen" (* => true *)
Hashtbl.find bill "carrot" (* => Some 6 *)
remove_item bill "carrot" "half a dozen" (* => true *)
Hashtbl.find bill "carrot" (* => None *)
```

## 5. Look up the quantity

Define the function `get_quantity`, of type `table -> string -> int`.
It takes a bill and the name of an item, and returns how many pieces are on the bill.
For an item that is not on the bill, this is 0.

```ocaml
let other_bill = Hashtbl.of_alist_exn (module String) [("grape", 3); ("carrot", 12)]
```

```ocaml
get_quantity other_bill "carrot" (* => 12 *)
get_quantity other_bill "onion" (* => 0 *)
```

## 6. Print the bill

Define the function `print_bill`, of type `table -> string list`.
It takes a bill, and returns a line for each item, with its name and the number of pieces.
The lines are in the alphabetical order of the items.

```ocaml
print_bill other_bill (* => ["carrot: 12"; "grape: 3"] *)
```
