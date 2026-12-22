open Base

let area diameter slices =
  let radius = diameter /. 2. in
  Float.pi *. radius *. radius /. Float.of_int slices

let slice_size diameter slices =
  match diameter with
  | Some d when Float.(d >= 0.) ->
    (match slices with
     | Some s when s >= 1 -> Some (area d s)
     | _ -> None)
  | _ -> None

let slice_size_from_text diameter slices =
  slice_size (Float.of_string_opt diameter) (Int.of_string_opt slices)

let round_to_int size = Int.of_float (Float.round_nearest size)

let rounded_size size = Option.map size ~f:round_to_int

let bigger_slice size_a size_b =
  (* Every real size is larger than -1, even a size of 0. *)
  let a = Option.value size_a ~default:(-1.) in
  let b = Option.value size_b ~default:(-1.) in
  if Float.(a > b) then "Slice A is bigger"
  else if Float.(b > a) then "Slice B is bigger"
  else "Neither slice is bigger"
