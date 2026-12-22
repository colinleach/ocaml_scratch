open Base

let exchange_money budget exchange_rate = budget /. exchange_rate

let get_change budget exchanging_value = budget -. exchanging_value

let get_value_of_bills denomination number_of_bills =
  denomination * number_of_bills

let get_number_of_bills amount denomination = Int.of_float amount / denomination

let get_leftover_of_bills amount denomination =
  let number_of_bills = get_number_of_bills amount denomination in
  let value_of_bills = get_value_of_bills denomination number_of_bills in
  get_change amount (Float.of_int value_of_bills)

let exchangeable_value budget exchange_rate spread denomination =
  let fee = exchange_rate *. Float.of_int spread /. 100. in
  let amount = exchange_money budget (exchange_rate +. fee) in
  let number_of_bills = get_number_of_bills amount denomination in
  get_value_of_bills denomination number_of_bills
