open Base

let get_card stack position = stack.(position)

let set_card stack position card = stack.(position) <- card

let make_stack card count = Array.create ~len:count card

let enchant stack = Array.map stack ~f:(fun card -> 2 * card)

let swap_top_and_bottom stack = Array.swap stack 0 (Array.length stack - 1)

let find_card stack wanted =
  match Array.findi stack ~f:(fun _ card -> card = wanted) with
  | Some (position, _) -> Some position
  | None -> None

let stack_total stack =
  Array.fold stack ~init:0 ~f:(fun total card -> total + card)
