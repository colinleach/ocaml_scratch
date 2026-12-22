open Base

type table = (string, int) Hashtbl.t

let units : table =
  Hashtbl.of_alist_exn (module String)
    [
      ("quarter of a dozen", 3);
      ("half a dozen", 6);
      ("dozen", 12);
      ("small gross", 120);
      ("gross", 144);
      ("great gross", 1728);
    ]

let new_bill () = Hashtbl.create (module String)

let add_item bill item unit_name =
  match Hashtbl.find units unit_name with
  | None -> false
  | Some pieces ->
    Hashtbl.update bill item ~f:(fun old ->
      Option.value old ~default:0 + pieces);
    true

let remove_item bill item unit_name =
  match Hashtbl.find bill item, Hashtbl.find units unit_name with
  | Some quantity, Some pieces when quantity > pieces ->
    Hashtbl.set bill ~key:item ~data:(quantity - pieces);
    true
  | Some quantity, Some pieces when quantity = pieces ->
    Hashtbl.remove bill item;
    true
  | _ -> false

let get_quantity bill item = Option.value (Hashtbl.find bill item) ~default:0

let print_bill bill =
  let compare_items (item1, _) (item2, _) = String.compare item1 item2 in
  let items = List.sort (Hashtbl.to_alist bill) ~compare:compare_items in
  List.map items ~f:(fun (item, quantity) ->
    item ^ ": " ^ Int.to_string quantity)
