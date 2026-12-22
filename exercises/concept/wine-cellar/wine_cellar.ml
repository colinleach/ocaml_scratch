open Base

type color =
  | Red
  | White
  | Rose

type wine = { name : string; year : int; country : string; color : color }

let wines_of_color _ ~color:_ = failwith "'wines_of_color' is missing"

let wines_from_country _ ~country:_ =
  failwith "'wines_from_country' is missing"

let wines_from_years _ ~first:_ ~last:_ =
  failwith "'wines_from_years' is missing"

let find_wines _ ~color:_ ~country:_ = failwith "'find_wines' is missing"

let names_of_wines _ ~condition:_ = failwith "'names_of_wines' is missing"
