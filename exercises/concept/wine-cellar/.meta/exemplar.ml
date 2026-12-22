open Base

type color =
  | Red
  | White
  | Rose

type wine = { name : string; year : int; country : string; color : color }

let is_same_color color1 color2 =
  match color1, color2 with
  | Red, Red | White, White | Rose, Rose -> true
  | (Red | White | Rose), _ -> false

let wines_of_color wines ~color =
  List.filter wines ~f:(fun wine -> is_same_color wine.color color)

let wines_from_country wines ~country =
  List.filter wines ~f:(fun wine -> String.equal wine.country country)

let wines_from_years wines ~first ~last =
  List.filter wines ~f:(fun wine -> first <= wine.year && wine.year <= last)

let find_wines wines ~color ~country =
  wines_from_country (wines_of_color wines ~color) ~country

let names_of_wines wines ~condition =
  List.map (List.filter wines ~f:condition) ~f:(fun wine -> wine.name)
