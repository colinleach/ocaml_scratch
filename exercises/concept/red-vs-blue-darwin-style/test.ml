open OUnit2
open Red_vs_blue_darwin_style

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | OUnitTest.OUnit_failure _ as e -> raise e
    | Failure message -> assert_failure message
    | e -> assert_failure (Base.Exn.to_string e)

let print_red (car : Red.t) =
  Printf.sprintf "{ battery = %d; distance = %d }" car.battery car.distance

let print_blue (car : Blue.t) =
  Printf.sprintf "{ battery = %d; distance = %d; speed = %d }" car.battery
    car.distance car.speed

let print_option = function
  | None -> "None"
  | Some team -> Printf.sprintf "Some %S" team

let assert_red = assert_equal ~printer:print_red

let assert_blue = assert_equal ~printer:print_blue

let assert_string = assert_equal ~printer:(Printf.sprintf "%S")

let assert_option = assert_equal ~printer:print_option

let red battery distance : Red.t = { battery; distance }

let blue battery distance speed : Blue.t = { battery; distance; speed }

let tests = [
  test "new red car @ task 1" (fun () -> assert_red (red 100 0) (Red.make ()));
  test "drive a new red car @ task 1" (fun () ->
    assert_red (red 95 20) (Red.drive (red 100 0)));
  test "drive a red car until its battery is empty @ task 1" (fun () ->
    assert_red (red 0 400) (Red.drive (red 5 380)));
  test "drive a red car with an empty battery @ task 1" (fun () ->
    assert_red (red 0 400) (Red.drive (red 0 400)));
  test "drive a red car with too little battery left @ task 1" (fun () ->
    assert_red (red 3 380) (Red.drive (red 3 380)));

  test "new blue car @ task 2" (fun () ->
    assert_blue (blue 100 0 10) (Blue.make ()));
  test "drive a new blue car @ task 2" (fun () ->
    assert_blue (blue 90 10 20) (Blue.drive (blue 100 0 10)));
  test "drive a blue car until its battery is empty @ task 2" (fun () ->
    assert_blue (blue 0 550 110) (Blue.drive (blue 10 450 100)));
  test "drive a blue car with an empty battery @ task 2" (fun () ->
    assert_blue (blue 0 550 110) (Blue.drive (blue 0 550 110)));
  test "drive a blue car with too little battery left @ task 2" (fun () ->
    assert_blue (blue 5 450 100) (Blue.drive (blue 5 450 100)));

  test "display a red car @ task 3" (fun () ->
    assert_string "40 m, 90%" (Red.display (red 90 40)));
  test "display a blue car @ task 3" (fun () ->
    assert_string "Battery at 80% after 30 meters"
      (Blue.display (blue 80 30 30)));

  test "drive both cars @ task 4" (fun () ->
    let new_red, new_blue = drive_both (red 95 20, blue 90 10 20) in
    assert_red (red 90 40) new_red;
    assert_blue (blue 80 30 30) new_blue);
  test "drive both cars when one battery is empty @ task 4" (fun () ->
    let new_red, new_blue = drive_both (red 50 200, blue 0 550 110) in
    assert_red (red 45 220) new_red;
    assert_blue (blue 0 550 110) new_blue);

  test "red leads @ task 5" (fun () ->
    assert_option (Some "Red") (leader (red 90 40) (blue 80 30 30)));
  test "blue leads @ task 5" (fun () ->
    assert_option (Some "Blue") (leader (red 80 80) (blue 60 100 50)));
  test "nobody leads @ task 5" (fun () ->
    assert_option None (leader (red 85 60) (blue 70 60 40)));

  test "drive a new purple car @ task 6" (fun () ->
    assert_blue (blue 80 30 30) (Purple.drive (blue 100 0 10)));
  test "drive a purple car with little battery left @ task 6" (fun () ->
    assert_blue (blue 0 550 110) (Purple.drive (blue 10 450 100)));
  test "a blue car still drives once @ task 6" (fun () ->
    assert_blue (blue 70 60 40) (Purple.drive (blue 90 10 20));
    assert_blue (blue 80 30 30) (Blue.drive (blue 90 10 20)));
]

let () =
  run_test_tt_main ("red vs blue darwin style tests" >::: tests)
