open OUnit2
open Tisbury_treasure_hunt

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let assert_string = assert_equal ~printer:(Printf.sprintf "%S")

let assert_bool = assert_equal ~printer:string_of_bool

let assert_pair =
  assert_equal ~printer:(fun (a, b) -> Printf.sprintf "(%S, %S)" a b)

let assert_four =
  assert_equal ~printer:(fun (a, b, c, d) ->
    Printf.sprintf "(%S, %S, %S, %S)" a b c d)

let tests = [
  test "coordinate of Scrimshaw Whale's Tooth @ task 1" (fun () ->
    assert_string "2A"
      (get_coordinate ("Scrimshaw Whale's Tooth", "2A")));
  test "coordinate of Brass Spyglass @ task 1" (fun () ->
    assert_string "4B"
      (get_coordinate ("Brass Spyglass", "4B")));
  test "coordinate of Vintage Pirate Hat @ task 1" (fun () ->
    assert_string "7E"
      (get_coordinate ("Vintage Pirate Hat", "7E")));

  test "convert 2A @ task 2" (fun () ->
    assert_pair ("2", "A")
      (convert_coordinate "2A"));
  test "convert 4B @ task 2" (fun () ->
    assert_pair ("4", "B")
      (convert_coordinate "4B"));
  test "convert 8C @ task 2" (fun () ->
    assert_pair ("8", "C")
      (convert_coordinate "8C"));

  test "Model Ship in Large Bottle matches Harbor Managers Office @ task 3"
    (fun () ->
    assert_bool true
      (compare_entries ("Model Ship in Large Bottle", "8A")
        ("Harbor Managers Office", ("8", "A"), "Purple")));
  test "Robot Parrot matches Seaside Cottages @ task 3" (fun () ->
    assert_bool true
      (compare_entries ("Robot Parrot", "1C")
        ("Seaside Cottages", ("1", "C"), "Blue")));
  test "Brass Spyglass does not match Seaside Cottages @ task 3" (fun () ->
    assert_bool false
      (compare_entries ("Brass Spyglass", "4B")
        ("Seaside Cottages", ("1", "C"), "Blue")));
  test "Crystal Crab does not match Tangled Seaweed Patch @ task 3" (fun () ->
    assert_bool false
      (compare_entries ("Crystal Crab", "6A")
        ("Tangled Seaweed Patch", ("6", "D"), "Orange")));
  test "Angry Monkey Figurine does not match Abandoned Lighthouse @ task 3"
    (fun () ->
    assert_bool false
      (compare_entries ("Angry Monkey Figurine", "5B")
        ("Abandoned Lighthouse", ("4", "B"), "Blue")));
  test "Amethyst Octopus does not match Seaside Cottages @ task 3" (fun () ->
    assert_bool false
      (compare_entries ("Amethyst Octopus", "1F")
        ("Seaside Cottages", ("1", "C"), "Blue")));

  test "combine Brass Spyglass with Abandoned Lighthouse @ task 4" (fun () ->
    assert_four ("4B", "Abandoned Lighthouse", "Blue", "Brass Spyglass")
      (combine_entries ("Brass Spyglass", "4B")
        ("Abandoned Lighthouse", ("4", "B"), "Blue")));
  test "combine Amethyst Octopus with Aqua Lagoon (Island of Mystery) @ task 4"
    (fun () ->
    assert_four
      ("1F", "Aqua Lagoon (Island of Mystery)", "Yellow", "Amethyst Octopus")
      (combine_entries ("Amethyst Octopus", "1F")
        ("Aqua Lagoon (Island of Mystery)", ("1", "F"), "Yellow")));
  test "combine Crystal Crab with Old Schooner @ task 4" (fun () ->
    assert_four ("6A", "Old Schooner", "Purple", "Crystal Crab")
      (combine_entries ("Crystal Crab", "6A")
        ("Old Schooner", ("6", "A"), "Purple")));
  test "Brass Spyglass does not combine with Deserted Docks @ task 4" (fun () ->
    assert_four ("", "", "", "")
      (combine_entries ("Brass Spyglass", "4B")
        ("Deserted Docks", ("2", "A"), "Blue")));
  test "Model Ship in Large Bottle does not combine with Foggy Seacave @ task 4"
    (fun () ->
    assert_four ("", "", "", "")
      (combine_entries ("Model Ship in Large Bottle", "8A")
        ("Foggy Seacave", ("8", "C"), "Purple")));

  test "clue with no steps @ task 5" (fun () ->
    assert_string "Dig here" (follow_clue (0, 0)));
  test "clue with steps to the east @ task 5" (fun () ->
    assert_string "Follow the beach" (follow_clue (12, 0)));
  test "clue with steps to the west @ task 5" (fun () ->
    assert_string "Follow the beach" (follow_clue (-3, 0)));
  test "clue with steps to the north @ task 5" (fun () ->
    assert_string "Follow the river" (follow_clue (0, 7)));
  test "clue with steps to the south @ task 5" (fun () ->
    assert_string "Follow the river" (follow_clue (0, -7)));
  test "clue with steps in both directions @ task 5" (fun () ->
    assert_string "Cross the hills" (follow_clue (4, -2)));
]

let () =
  run_test_tt_main ("tisbury treasure hunt tests" >::: tests)
