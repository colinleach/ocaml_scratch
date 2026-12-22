open Base

type pizza =
  | Margherita
  | Caprese
  | Formaggio
  | Extra_sauce of pizza
  | Extra_toppings of pizza

let pizza_price _ = failwith "'pizza_price' is missing"

let order_price _ = failwith "'order_price' is missing"

let count_toppings _ = failwith "'count_toppings' is missing"

let remove_sauce _ = failwith "'remove_sauce' is missing"
