open Base

type pizza =
  | Margherita
  | Caprese
  | Formaggio
  | Extra_sauce of pizza
  | Extra_toppings of pizza

let rec pizza_price = function
  | Margherita -> 7
  | Caprese -> 9
  | Formaggio -> 10
  | Extra_sauce pizza -> 1 + pizza_price pizza
  | Extra_toppings pizza -> 2 + pizza_price pizza

let rec total_price = function
  | [] -> 0
  | pizza :: rest -> pizza_price pizza + total_price rest

let order_price pizzas =
  let fee =
    match pizzas with
    | [_] -> 3
    | [_; _] -> 2
    | _ -> 0
  in
  total_price pizzas + fee

let rec count_toppings = function
  | Margherita | Caprese | Formaggio -> 0
  | Extra_sauce pizza -> count_toppings pizza
  | Extra_toppings pizza -> 1 + count_toppings pizza

let rec remove_sauce = function
  | (Margherita | Caprese | Formaggio) as pizza -> pizza
  | Extra_sauce pizza -> remove_sauce pizza
  | Extra_toppings pizza -> Extra_toppings (remove_sauce pizza)
