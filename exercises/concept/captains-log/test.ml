open OUnit2
open Captains_log

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | OUnitTest.OUnit_failure _ as e -> raise e
    | Failure message -> assert_failure message
    | e -> assert_failure (Base.Exn.to_string e)

(* The results of many calls. The numbers of calls are so large that a right
   solution practically never fails. *)
let repeat count f = List.init count (fun _ -> f ())

let assert_that message condition =
  if not condition then assert_failure message

let print_strings strings = "[" ^ String.concat "; " strings ^ "]"

let assert_strings = assert_equal ~printer:print_strings

let assert_all ~print is_right values =
  List.iter
    (fun value ->
      if not (is_right value) then
        assert_failure (print value ^ " is not a right result"))
    values

let print_float number = Printf.sprintf "%.17g" number

let lowest values = List.fold_left min (List.hd values) values

let highest values = List.fold_left max (List.hd values) values

let has_one_decimal number =
  let tenths = number *. 10.0 in
  abs_float (tenths -. Float.round tenths) < 0.000_01

let starships = ["NCC-1228"; "NCC-1476"; "NCC-3978"; "NCC-5011"; "NCC-7039"]

let tests = [
  test "planetary classes are right @ task 1" (fun () ->
    assert_all ~print:(String.make 1)
      (String.contains "DHJKLMNRTY")
      (repeat 1000 random_planet_class));
  test "all planetary classes are possible @ task 1" (fun () ->
    let classes = List.sort_uniq compare (repeat 2000 random_planet_class) in
    assert_equal ~printer:Fun.id "DHJKLMNRTY"
      (String.concat "" (List.map (String.make 1) classes)));

  test "registry numbers are right @ task 2" (fun () ->
    assert_all ~print:(Printf.sprintf "%S")
      (fun number ->
        String.length number = 8
        && String.sub number 0 4 = "NCC-"
        && String.for_all
             (fun c -> '0' <= c && c <= '9')
             (String.sub number 4 4)
        && number.[4] <> '0')
      (repeat 1000 random_ship_registry_number));
  test "all registry numbers are possible @ task 2" (fun () ->
    let numbers = repeat 300_000 random_ship_registry_number in
    assert_equal ~printer:Fun.id "NCC-1000" (lowest numbers);
    assert_equal ~printer:Fun.id "NCC-9999" (highest numbers));

  test "stardates are in the first season @ task 3" (fun () ->
    assert_all ~print:print_float
      (fun date -> 41000.0 <= date && date < 42000.0)
      (repeat 10_000 random_stardate));
  test "stardates are in the whole season @ task 3" (fun () ->
    let dates = repeat 10_000 random_stardate in
    assert_that "no stardate was below 41010.0" (lowest dates < 41010.0);
    assert_that "no stardate was above 41990.0" (highest dates > 41990.0));
  test "stardates have many decimal places @ task 3" (fun () ->
    assert_that "every stardate had at most one decimal place"
      (not (List.for_all has_one_decimal (repeat 100 random_stardate))));

  test "rounded stardates have one decimal place @ task 4" (fun () ->
    assert_all ~print:print_float has_one_decimal
      (repeat 1000 random_rounded_stardate));
  test "rounded stardates are not all whole numbers @ task 4" (fun () ->
    assert_that "every rounded stardate was a whole number"
      (not
         (List.for_all Float.is_integer (repeat 100 random_rounded_stardate))));
  test "all rounded stardates are possible @ task 4" (fun () ->
    let dates = repeat 300_000 random_rounded_stardate in
    assert_equal ~printer:print_float 41000.0 (lowest dates);
    assert_equal ~printer:print_float 42000.0 (highest dates));

  test "pick no starships @ task 5" (fun () ->
    assert_strings [] (pick_starships starships 0));
  test "pick all the starships @ task 5" (fun () ->
    assert_strings starships
      (List.sort compare (pick_starships starships 5)));
  test "picked starships are different and from the list @ task 5" (fun () ->
    assert_all ~print:print_strings
      (fun picked ->
        List.length picked = 3
        && List.length (List.sort_uniq compare picked) = 3
        && List.for_all (fun ship -> List.mem ship starships) picked)
      (repeat 1000 (fun () -> pick_starships starships 3)));
  test "all pairs of starships are possible @ task 5" (fun () ->
    let pairs =
      repeat 2000 (fun () -> List.sort compare (pick_starships starships 2))
    in
    assert_equal ~printer:string_of_int 10
      (List.length (List.sort_uniq compare pairs)));
]

let () =
  run_test_tt_main ("captains log tests" >::: tests)
