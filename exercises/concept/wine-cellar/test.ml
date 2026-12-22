open OUnit2
open Wine_cellar

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let color_name = function Red -> "Red" | White -> "White" | Rose -> "Rose"

let print_wine wine =
  Printf.sprintf "{ name = %S; year = %d; country = %S; color = %s }" wine.name
    wine.year wine.country (color_name wine.color)

let print_list print list = "[" ^ String.concat "; " (List.map print list) ^ "]"

let assert_wines = assert_equal ~printer:(print_list print_wine)

let assert_names = assert_equal ~printer:(print_list (Printf.sprintf "%S"))

let chardonnay =
  { name = "Chardonnay"; year = 2015; country = "Italy"; color = White }

let pinot_grigio =
  { name = "Pinot grigio"; year = 2017; country = "Germany"; color = White }

let pinot_noir =
  { name = "Pinot noir"; year = 2016; country = "France"; color = Red }

let dornfelder =
  { name = "Dornfelder"; year = 2018; country = "Germany"; color = Rose }

let barolo = { name = "Barolo"; year = 2013; country = "Italy"; color = Red }

let cellar = [chardonnay; pinot_grigio; pinot_noir; dornfelder; barolo]

let tests = [
  test "white wines @ task 1" (fun () ->
    assert_wines [chardonnay; pinot_grigio]
      (wines_of_color cellar ~color:White));
  test "red wines @ task 1" (fun () ->
    assert_wines [pinot_noir; barolo] (wines_of_color cellar ~color:Red));
  test "rose wines @ task 1" (fun () ->
    assert_wines [dornfelder] (wines_of_color cellar ~color:Rose));
  test "no wines of a color @ task 1" (fun () ->
    assert_wines [] (wines_of_color [chardonnay; pinot_grigio] ~color:Red));

  test "German wines @ task 2" (fun () ->
    assert_wines [pinot_grigio; dornfelder]
      (wines_from_country cellar ~country:"Germany"));
  test "French wines @ task 2" (fun () ->
    assert_wines [pinot_noir] (wines_from_country cellar ~country:"France"));
  test "no wines from a country @ task 2" (fun () ->
    assert_wines [] (wines_from_country cellar ~country:"Chile"));

  test "wines from several years @ task 3" (fun () ->
    assert_wines [chardonnay; pinot_grigio; pinot_noir]
      (wines_from_years cellar ~first:2015 ~last:2017));
  test "wines from one year @ task 3" (fun () ->
    assert_wines [barolo] (wines_from_years cellar ~first:2013 ~last:2013));
  test "no wines from a time @ task 3" (fun () ->
    assert_wines [] (wines_from_years cellar ~first:1990 ~last:2012));

  test "white Italian wines @ task 4" (fun () ->
    assert_wines [chardonnay]
      (find_wines cellar ~color:White ~country:"Italy"));
  test "red Italian wines, with the labels in another order @ task 4"
    (fun () ->
    assert_wines [barolo] (find_wines cellar ~country:"Italy" ~color:Red));
  test "no red German wines @ task 4" (fun () ->
    assert_wines [] (find_wines cellar ~color:Red ~country:"Germany"));

  test "names of old wines @ task 5" (fun () ->
    assert_names ["Chardonnay"; "Barolo"]
      (names_of_wines cellar ~condition:(fun wine -> wine.year < 2016)));
  test "names of wines that are not Italian @ task 5" (fun () ->
    assert_names ["Pinot grigio"; "Pinot noir"; "Dornfelder"]
      (names_of_wines cellar ~condition:(fun wine -> wine.country <> "Italy")));
  test "names of no wines @ task 5" (fun () ->
    assert_names [] (names_of_wines cellar ~condition:(fun _ -> false)));
]

let () =
  run_test_tt_main ("wine cellar tests" >::: tests)
