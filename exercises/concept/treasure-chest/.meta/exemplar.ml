open Base

type 'a chest = { password : string; treasure : 'a }

let make_chest password treasure = { password; treasure }

let get_treasure chest password =
  if String.equal chest.password password then Some chest.treasure else None

let change_treasure chest spell =
  { password = chest.password; treasure = spell chest.treasure }

let swap_treasures chest1 chest2 =
  ( { password = chest1.password; treasure = chest2.treasure },
    { password = chest2.password; treasure = chest1.treasure } )

let combine_chests chest1 chest2 =
  if String.equal chest1.password chest2.password then
    Some
      {
        password = chest1.password;
        treasure = (chest1.treasure, chest2.treasure);
      }
  else None

let open_all chests password =
  List.filter_map chests ~f:(fun chest -> get_treasure chest password)
