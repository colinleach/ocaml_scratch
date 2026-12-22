open Base

let balance opening entries = List.fold entries ~init:opening ~f:( + )

let protected_balance opening entries =
  List.fold entries ~init:opening ~f:(fun balance entry ->
    Int.max 0 (balance + entry))

let largest_entry entries = List.reduce entries ~f:Int.max

let highest_balance opening entries =
  let (_, highest) =
    List.fold entries ~init:(opening, opening)
      ~f:(fun (balance, highest) entry ->
        let balance = balance + entry in
        (balance, Int.max highest balance))
  in
  highest

let running_balance opening entries =
  List.folding_map entries ~init:opening ~f:(fun balance entry ->
    let balance = balance + entry in
    (balance, balance))
