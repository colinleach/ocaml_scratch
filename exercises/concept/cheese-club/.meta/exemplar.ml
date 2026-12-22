open Base

let read_ratings answers = List.filter_map answers ~f:Int.of_string_opt

let is_emphatic ratings =
  List.for_all ratings ~f:(fun rating -> rating = 1 || rating = 5)

let emphatics customers = List.filter customers ~f:is_emphatic

let to_binary ratings =
  List.map ratings ~f:(fun rating -> if rating = 5 then 1 else 0)

let to_binary_matrix customers = List.map customers ~f:to_binary

let cheese_score matrix position =
  List.count matrix ~f:(fun row ->
    match List.nth row position with
    | Some 1 -> true
    | _ -> false)
