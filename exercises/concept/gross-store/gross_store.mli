open Base

type table = (string, int) Hashtbl.t

val units : table
(** [units] is how many pieces there are in each unit. *)

val new_bill : unit -> table
(** [new_bill ()] is a new bill, without any items. *)

val add_item : table -> string -> string -> bool
(** [add_item bill item unit_name] adds one unit of the item to the bill. It is
    [false], and the bill stays the same, if there is no such unit. *)

val remove_item : table -> string -> string -> bool
(** [remove_item bill item unit_name] takes one unit of the item off the bill.
    It is [false], and the bill stays the same, if this is not possible. *)

val get_quantity : table -> string -> int
(** [get_quantity bill item] is how many pieces of the item are on the bill. *)

val print_bill : table -> string list
(** [print_bill bill] is a line for each item, in alphabetical order. *)
