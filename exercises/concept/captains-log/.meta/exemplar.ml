open Base

let planet_classes = ['D'; 'H'; 'J'; 'K'; 'L'; 'M'; 'N'; 'R'; 'T'; 'Y']

let random_planet_class () = List.random_element_exn planet_classes

let random_ship_registry_number () =
  "NCC-" ^ Int.to_string (Random.int_incl 1000 9999)

let random_stardate () = Random.float_range 41000.0 42000.0

let random_rounded_stardate () =
  Float.of_int (Random.int_incl 410000 420000) /. 10.0

let pick_starships starships count = List.take (List.permute starships) count
