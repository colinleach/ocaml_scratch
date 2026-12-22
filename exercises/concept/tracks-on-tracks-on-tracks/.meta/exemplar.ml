open Base

let my_languages = ["Python"; "Haskell"; "Elm"]

let add_language language languages = language :: languages

let count_languages languages = List.length languages

let reverse_list languages = List.rev languages

let last_language languages = List.hd (reverse_list languages)

let is_exciting = function
  | "OCaml" :: _ -> true
  | [_; "OCaml"] | [_; "OCaml"; _] -> true
  | _ -> false
