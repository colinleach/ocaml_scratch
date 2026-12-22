open OUnit2
open Tracks_on_tracks_on_tracks

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let print_string = Printf.sprintf "%S"

let print_list strings =
  "[" ^ String.concat "; " (List.map print_string strings) ^ "]"

let print_option = function
  | None -> "None"
  | Some string -> "Some " ^ print_string string

let assert_list = assert_equal ~printer:print_list

let assert_option = assert_equal ~printer:print_option

let assert_int = assert_equal ~printer:string_of_int

let assert_bool = assert_equal ~printer:string_of_bool

let tests = [
  test "my languages @ task 1" (fun () ->
    assert_list ["Python"; "Haskell"; "Elm"] my_languages);

  test "add to an empty list @ task 2" (fun () ->
    assert_list ["Scheme"] (add_language "Scheme" []));
  test "add to a list of two languages @ task 2" (fun () ->
    assert_list ["TypeScript"; "JavaScript"; "CoffeeScript"]
      (add_language "TypeScript" ["JavaScript"; "CoffeeScript"]));
  test "add a language that is in the list already @ task 2" (fun () ->
    assert_list ["Elm"; "Elm"] (add_language "Elm" ["Elm"]));

  test "count an empty list @ task 3" (fun () ->
    assert_int 0 (count_languages []));
  test "count a list of one language @ task 3" (fun () ->
    assert_int 1 (count_languages ["Python"]));
  test "count a list of four languages @ task 3" (fun () ->
    assert_int 4 (count_languages ["C#"; "Racket"; "Rust"; "Ruby"]));

  test "reverse an empty list @ task 4" (fun () ->
    assert_list [] (reverse_list []));
  test "reverse a list of one language @ task 4" (fun () ->
    assert_list ["Kotlin"] (reverse_list ["Kotlin"]));
  test "reverse a list of four languages @ task 4" (fun () ->
    assert_list ["Assembly"; "Idris"; "C"; "Prolog"]
      (reverse_list ["Prolog"; "C"; "Idris"; "Assembly"]));

  test "last of an empty list @ task 5" (fun () ->
    assert_option None (last_language []));
  test "last of a list of one language @ task 5" (fun () ->
    assert_option (Some "Gleam") (last_language ["Gleam"]));
  test "last of a list of three languages @ task 5" (fun () ->
    assert_option (Some "Ruby") (last_language ["Java"; "Lua"; "Ruby"]));

  test "an empty list is not exciting @ task 6" (fun () ->
    assert_bool false (is_exciting []));
  test "only OCaml @ task 6" (fun () ->
    assert_bool true (is_exciting ["OCaml"]));
  test "OCaml first of many @ task 6" (fun () ->
    assert_bool true (is_exciting ["OCaml"; "Lisp"; "Clojure"; "Haskell"]));
  test "OCaml second of two @ task 6" (fun () ->
    assert_bool true (is_exciting ["Nim"; "OCaml"]));
  test "OCaml second of three @ task 6" (fun () ->
    assert_bool true (is_exciting ["Nim"; "OCaml"; "C#"]));
  test "OCaml second of four @ task 6" (fun () ->
    assert_bool false (is_exciting ["Nim"; "OCaml"; "C#"; "Go"]));
  test "OCaml third @ task 6" (fun () ->
    assert_bool false (is_exciting ["Nim"; "C#"; "OCaml"]));
  test "no OCaml @ task 6" (fun () ->
    assert_bool false (is_exciting ["Rust"; "Zig"]));
]

let () =
  run_test_tt_main ("tracks on tracks on tracks tests" >::: tests)
