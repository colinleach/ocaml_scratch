type pizza =
  | Margherita
  | Caprese
  | Formaggio
  | Extra_sauce of pizza
  | Extra_toppings of pizza

val pizza_price : pizza -> int
(** [pizza_price pizza] is the price of the pizza with all its extras, in
    dollars. *)

val order_price : pizza list -> int
(** [order_price pizzas] is the price of an order, with the fee for a small
    order. *)

val count_toppings : pizza -> int
(** [count_toppings pizza] is how many times extra toppings were added. *)

val remove_sauce : pizza -> pizza
(** [remove_sauce pizza] is the pizza without any extra sauce. *)
