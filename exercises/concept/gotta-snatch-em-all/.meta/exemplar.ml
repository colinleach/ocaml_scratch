open Base

type collection = Set.M(String).t

let new_collection cards = Set.of_list (module String) cards

let add_card collection card =
  (not (Set.mem collection card), Set.add collection card)

let trade_card collection mine theirs =
  if Set.mem collection mine && not (Set.mem collection theirs) then
    Some (Set.add (Set.remove collection mine) theirs)
  else None

let extra_cards mine theirs = Set.length (Set.diff mine theirs)

let boring_cards mine others =
  Set.to_list (List.fold others ~init:mine ~f:Set.inter)

let total_cards collections =
  Set.length (Set.union_list (module String) collections)

let split_shiny_cards collection =
  let (shiny, others) =
    Set.partition_tf collection ~f:(String.is_prefix ~prefix:"Shiny ")
  in
  (Set.to_list shiny, Set.to_list others)
