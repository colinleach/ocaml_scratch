open Base

let today birds = List.hd birds

let increment_day_count = function
  | [] -> [1]
  | first :: rest -> (first + 1) :: rest

let rec has_day_without_birds = function
  | [] -> false
  | 0 :: _ -> true
  | _ :: rest -> has_day_without_birds rest

let rec total = function
  | [] -> 0
  | first :: rest -> first + total rest

let rec busy_days = function
  | [] -> 0
  | first :: rest when first >= 5 -> 1 + busy_days rest
  | _ :: rest -> busy_days rest

let rec fix_counts = function
  | [] -> []
  | first :: rest -> (first + 1) :: fix_counts rest
