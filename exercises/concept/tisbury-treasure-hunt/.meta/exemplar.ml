open Base

let get_coordinate (_, coordinate) = coordinate

let convert_coordinate coordinate =
  (String.prefix coordinate 1, String.drop_prefix coordinate 1)

let compare_entries azara_entry (_, (rui_digit, rui_letter), _) =
  let (digit, letter) = convert_coordinate (get_coordinate azara_entry) in
  String.equal digit rui_digit && String.equal letter rui_letter

let combine_entries azara_entry rui_entry =
  if compare_entries azara_entry rui_entry then
    let (treasure, coordinate) = azara_entry in
    let (location, _, quadrant) = rui_entry in
    (coordinate, location, quadrant, treasure)
  else ("", "", "", "")

let follow_clue = function
  | (0, 0) -> "Dig here"
  | (_, 0) -> "Follow the beach"
  | (0, _) -> "Follow the river"
  | _ -> "Cross the hills"
