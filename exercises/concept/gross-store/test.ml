open OUnit2
open Gross_store

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | OUnitTest.OUnit_failure _ as e -> raise e
    | Failure message -> assert_failure message
    | e -> assert_failure (Base.Exn.to_string e)

let print_pair (item, quantity) = Printf.sprintf "(%S, %d)" item quantity

let print_pairs pairs =
  "[" ^ String.concat "; " (List.map print_pair pairs) ^ "]"

(* Tables are compared as sorted lists, since they have no order. *)
let assert_table expected actual =
  assert_equal ~printer:print_pairs expected
    (List.sort compare (Base.Hashtbl.to_alist actual))

let assert_bool = assert_equal ~printer:string_of_bool

let assert_int = assert_equal ~printer:string_of_int

let assert_lines =
  assert_equal ~printer:(fun lines ->
    "[" ^ String.concat "; " (List.map (Printf.sprintf "%S") lines) ^ "]")

(* A new table for each test, since the functions change it. *)
let table pairs = Base.Hashtbl.of_alist_exn (module Base.String) pairs

let tests = [
  test "all units @ task 1" (fun () ->
    assert_table
      [
        ("dozen", 12);
        ("great gross", 1728);
        ("gross", 144);
        ("half a dozen", 6);
        ("quarter of a dozen", 3);
        ("small gross", 120);
      ]
      units);

  test "a new bill is empty @ task 2" (fun () -> assert_table [] (new_bill ()));
  test "each new bill is another one @ task 2" (fun () ->
    let bill = new_bill () in
    Base.Hashtbl.set bill ~key:"carrot" ~data:12;
    assert_table [] (new_bill ()));

  test "add a new item @ task 3" (fun () ->
    let bill = table [] in
    assert_bool true (add_item bill "carrot" "dozen");
    assert_table [("carrot", 12)] bill);
  test "add more of an item @ task 3" (fun () ->
    let bill = table [("carrot", 12); ("grape", 3)] in
    assert_bool true (add_item bill "carrot" "small gross");
    assert_table [("carrot", 132); ("grape", 3)] bill);
  test "add an item with an unknown unit @ task 3" (fun () ->
    let bill = table [("carrot", 12)] in
    assert_bool false (add_item bill "carrot" "handful");
    assert_table [("carrot", 12)] bill);

  test "add a new item with an unknown unit @ task 3" (fun () ->
    let bill = table [] in
    assert_bool false (add_item bill "carrot" "handful");
    assert_table [] bill);

  test "remove some of an item @ task 4" (fun () ->
    let bill = table [("carrot", 12); ("grape", 3)] in
    assert_bool true (remove_item bill "carrot" "half a dozen");
    assert_table [("carrot", 6); ("grape", 3)] bill);
  test "remove all of an item @ task 4" (fun () ->
    let bill = table [("carrot", 12); ("grape", 3)] in
    assert_bool true (remove_item bill "carrot" "dozen");
    assert_table [("grape", 3)] bill);
  test "remove too much of an item @ task 4" (fun () ->
    let bill = table [("carrot", 12)] in
    assert_bool false (remove_item bill "carrot" "gross");
    assert_table [("carrot", 12)] bill);
  test "remove an item with an unknown unit @ task 4" (fun () ->
    let bill = table [("carrot", 12)] in
    assert_bool false (remove_item bill "carrot" "handful");
    assert_table [("carrot", 12)] bill);
  test "remove an item that is not on the bill @ task 4" (fun () ->
    let bill = table [("carrot", 12)] in
    assert_bool false (remove_item bill "grape" "dozen");
    assert_table [("carrot", 12)] bill);

  test "quantity of an item @ task 5" (fun () ->
    let bill = table [("carrot", 12); ("grape", 3)] in
    assert_int 12 (get_quantity bill "carrot"));
  test "quantity of an item that is not on the bill @ task 5" (fun () ->
    let bill = table [("carrot", 12)] in
    assert_int 0 (get_quantity bill "grape");
    assert_table [("carrot", 12)] bill);

  test "print an empty bill @ task 6" (fun () ->
    assert_lines [] (print_bill (table [])));
  test "print items whose names start in the same way @ task 6" (fun () ->
    assert_lines ["carrot: 12"; "carrot cake: 3"]
      (print_bill (table [("carrot cake", 3); ("carrot", 12)])));
  test "print a bill @ task 6" (fun () ->
    assert_lines
      ["apple: 6"; "carrot: 12"; "grape: 3"; "onion: 144"; "pea: 1728"]
      (print_bill
         (table
            [
              ("grape", 3);
              ("pea", 1728);
              ("carrot", 12);
              ("onion", 144);
              ("apple", 6);
            ])));
]

let () =
  run_test_tt_main ("gross store tests" >::: tests)
