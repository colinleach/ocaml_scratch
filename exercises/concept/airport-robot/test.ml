open OUnit2
open Airport_robot

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | OUnitTest.OUnit_failure _ as e -> raise e
    | Failure message -> assert_failure message
    | e -> assert_failure (Base.Exn.to_string e)

let quote text = "\"" ^ text ^ "\""

let assert_string = assert_equal ~printer:quote

let assert_strings =
  assert_equal ~printer:(fun strings ->
    "[" ^ String.concat "; " (List.map quote strings) ^ "]")

(* Two languages that only the tests know. *)
module Swedish = struct
  let language_name = "Swedish"
  let greet visitor = "Hej " ^ visitor ^ "!"
  let say_goodbye visitor = "Hej då " ^ visitor ^ "!"
end

module Klingon = struct
  let language_name = "Klingon"
  let greet visitor = visitor ^ ", nuqneH?"
end

let tests = [
  test "say hello in Swedish @ task 1" (fun () ->
    assert_string "I can speak Swedish: Hej Astrid!"
      (say_hello (module Swedish) "Astrid"));
  test "say hello in Klingon @ task 1" (fun () ->
    assert_string "I can speak Klingon: Worf, nuqneH?"
      (say_hello (module Klingon) "Worf"));

  test "name of Italian @ task 2" (fun () ->
    assert_string "Italian" Italian.language_name);
  test "greet in Italian @ task 2" (fun () ->
    assert_string "Ciao Flora!" (Italian.greet "Flora"));

  test "name of Portuguese @ task 3" (fun () ->
    assert_string "Portuguese" Portuguese.language_name);
  test "greet in Portuguese @ task 3" (fun () ->
    assert_string "Olá Fabrício!" (Portuguese.greet "Fabrício"));

  test "say hello in no language @ task 4" (fun () ->
    assert_strings [] (say_hello_in_every_language [] "Ana"));
  test "say hello in two languages @ task 4" (fun () ->
    assert_strings
      ["I can speak Swedish: Hej Ana!"; "I can speak Klingon: Ana, nuqneH?"]
      (say_hello_in_every_language [(module Swedish); (module Klingon)] "Ana"));

  test "name of German @ task 5" (fun () ->
    assert_string "German" German.language_name);
  test "greet in German @ task 5" (fun () ->
    assert_string "Hallo Dietrich!" (German.greet "Dietrich"));
  test "say goodbye in German @ task 5" (fun () ->
    assert_string "Tschüss Dietrich!" (German.say_goodbye "Dietrich"));

  test "meet and part in Swedish @ task 6" (fun () ->
    assert_strings
      ["I can speak Swedish: Hej Astrid!"; "Hej då Astrid!"]
      (meet_and_part (module Swedish) "Astrid"));
  test "meet and part in German @ task 6" (fun () ->
    assert_strings
      ["I can speak German: Hallo Dietrich!"; "Tschüss Dietrich!"]
      (meet_and_part (module German) "Dietrich"));
]

let () =
  run_test_tt_main ("airport robot tests" >::: tests)
