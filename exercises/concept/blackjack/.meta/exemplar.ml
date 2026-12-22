open Base

let card_value = function
  | "ace" -> 11
  | "two" -> 2
  | "three" -> 3
  | "four" -> 4
  | "five" -> 5
  | "six" -> 6
  | "seven" -> 7
  | "eight" -> 8
  | "nine" -> 9
  | "ten" | "jack" | "queen" | "king" -> 10
  | _ -> 0

let hand_name = function
  | 22 -> "pair of aces"
  | 21 -> "blackjack"
  | total when total >= 17 -> "strong"
  | total when total >= 12 -> "medium"
  | _ -> "weak"

let first_turn card1 card2 dealer_card =
  let dealer = card_value dealer_card in
  match hand_name (card_value card1 + card_value card2) with
  | "pair of aces" -> "P"
  | "blackjack" when dealer < 10 -> "W"
  | "blackjack" | "strong" -> "S"
  | "medium" when dealer < 7 -> "S"
  | _ -> "H"
