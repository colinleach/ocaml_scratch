open OUnit2
open Cheese_club

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let print_list print list = "[" ^ String.concat "; " (List.map print list) ^ "]"

let print_ratings = print_list string_of_int

let assert_ratings = assert_equal ~printer:print_ratings

let assert_customers = assert_equal ~printer:(print_list print_ratings)

let assert_bool = assert_equal ~printer:string_of_bool

let assert_int = assert_equal ~printer:string_of_int

let matrix = [[0; 0; 1; 1; 0]; [1; 1; 0; 0; 1]; [1; 0; 1; 0; 1]]

let tests = [
  test "only ratings @ task 1" (fun () ->
    assert_ratings [3; 5; 1] (read_ratings ["3"; "5"; "1"]));
  test "other answers among the ratings @ task 1" (fun () ->
    assert_ratings [4; 2] (read_ratings ["yum"; "4"; ""; "2"; "no idea"]));
  test "no ratings at all @ task 1" (fun () ->
    assert_ratings [] (read_ratings ["I like tea"]));

  test "all ratings are 1 or 5 @ task 2" (fun () ->
    assert_bool true (is_emphatic [1; 5; 5; 1; 5]));
  test "all ratings are 5 @ task 2" (fun () ->
    assert_bool true (is_emphatic [5; 5]));
  test "one other rating @ task 2" (fun () ->
    assert_bool false (is_emphatic [1; 5; 5; 1; 4]));
  test "many other ratings @ task 2" (fun () ->
    assert_bool false (is_emphatic [2; 3; 4; 4; 1]));

  test "some emphatic customers @ task 3" (fun () ->
    assert_customers [[1; 1; 5; 5; 1]; [5; 5; 1; 1; 5]]
      (emphatics
         [[2; 3; 5; 1; 1]; [1; 1; 5; 5; 1]; [4; 5; 5; 3; 2]; [5; 5; 1; 1; 5]]));
  test "no emphatic customers @ task 3" (fun () ->
    assert_customers [] (emphatics [[2; 3]; [1; 4]]));

  test "ratings to binary @ task 4" (fun () ->
    assert_ratings [0; 0; 1; 1; 0] (to_binary [1; 1; 5; 5; 1]));
  test "no ratings to binary @ task 4" (fun () ->
    assert_ratings [] (to_binary []));

  test "matrix for two customers @ task 5" (fun () ->
    assert_customers [[0; 0; 1; 1; 0]; [1; 1; 0; 0; 1]]
      (to_binary_matrix [[1; 1; 5; 5; 1]; [5; 5; 1; 1; 5]]));
  test "matrix for no customers @ task 5" (fun () ->
    assert_customers [] (to_binary_matrix []));

  test "score of the first cheese @ task 6" (fun () ->
    assert_int 2 (cheese_score matrix 0));
  test "score of the second cheese @ task 6" (fun () ->
    assert_int 1 (cheese_score matrix 1));
  test "score of the last cheese @ task 6" (fun () ->
    assert_int 2 (cheese_score matrix 4));
  test "score of a cheese nobody likes @ task 6" (fun () ->
    assert_int 0 (cheese_score [[1; 0]; [1; 0]] 1));
]

let () =
  run_test_tt_main ("cheese club tests" >::: tests)
