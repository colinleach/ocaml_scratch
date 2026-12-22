open Base

let replace_hyphens name =
  String.map name ~f:(function
    | '-' -> '_'
    | character -> character)

let remove_whitespace name =
  String.filter name ~f:(fun character -> not (Char.is_whitespace character))

let camel_to_snake name =
  String.concat_map name ~f:(function
    | 'A' .. 'Z' as letter -> "_" ^ Char.to_string (Char.lowercase letter)
    | character -> Char.to_string character)

let is_allowed = function
  | 'a' .. 'z' | '_' | '?' -> true
  | _ -> false

let clean name =
  let joined = remove_whitespace name in
  let snake = camel_to_snake (replace_hyphens joined) in
  String.filter snake ~f:is_allowed
