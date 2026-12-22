open OUnit2
open Jedliks_toys

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let print_car car =
  Printf.sprintf
    "{ speed = %d; battery_drain = %d; battery = %d; distance = %d }" car.speed
    car.battery_drain car.battery car.distance

let assert_car = assert_equal ~printer:print_car

let assert_string = assert_equal ~printer:(Printf.sprintf "%S")

let assert_bool = assert_equal ~printer:string_of_bool

let assert_int = assert_equal ~printer:string_of_int

(* A new record for each test, since the functions change it. *)
let car battery distance = { speed = 5; battery_drain = 2; battery; distance }

let tests = [
  test "new car @ task 1" (fun () -> assert_car (car 100 0) (new_car 5 2));
  test "another new car @ task 1" (fun () ->
    assert_car
      { speed = 30; battery_drain = 7; battery = 100; distance = 0 }
      (new_car 30 7));

  test "drive once @ task 2" (fun () ->
    let toy = car 100 0 in
    drive toy;
    assert_car (car 98 5) toy);
  test "drive three times @ task 2" (fun () ->
    let toy = car 100 0 in
    drive toy;
    drive toy;
    drive toy;
    assert_car (car 94 15) toy);
  test "drive until the battery is empty @ task 2" (fun () ->
    let toy = car 2 10 in
    drive toy;
    assert_car (car 0 15) toy);
  test "drive with a battery that is too low @ task 2" (fun () ->
    let toy = car 1 10 in
    drive toy;
    assert_car (car 1 10) toy);

  test "display the distance of a new car @ task 3" (fun () ->
    assert_string "Driven 0 meters" (display_distance (car 100 0)));
  test "display the distance of a used car @ task 3" (fun () ->
    assert_string "Driven 85 meters" (display_distance (car 66 85)));

  test "display a full battery @ task 4" (fun () ->
    assert_string "Battery at 100%" (display_battery (car 100 0)));
  test "display a used battery @ task 4" (fun () ->
    assert_string "Battery at 66%" (display_battery (car 66 85)));

  test "a new car can finish a short track @ task 5" (fun () ->
    assert_bool true (can_finish (car 100 0) 100));
  test "a new car can just finish a track @ task 5" (fun () ->
    assert_bool true (can_finish (car 100 0) 250));
  test "a new car cannot finish a long track @ task 5" (fun () ->
    assert_bool false (can_finish (car 100 0) 251));
  test "a car with a low battery cannot finish a track @ task 5" (fun () ->
    assert_bool false (can_finish (car 7 90) 20));
  test "a car cannot use the last percent for part of a drive @ task 5"
    (fun () -> assert_bool false (can_finish (car 7 90) 16));
  test "a car with a low battery can finish a short track @ task 5" (fun () ->
    assert_bool true (can_finish (car 7 90) 15));
  test "checking does not change the car @ task 5" (fun () ->
    let toy = car 100 0 in
    assert_bool true (can_finish toy 100);
    assert_car (car 100 0) toy);

  test "race with a slower car @ task 6" (fun () ->
    let toy1 = car 100 0 in
    let toy2 = { speed = 3; battery_drain = 1; battery = 100; distance = 0 } in
    assert_int 2 (race toy1 toy2);
    assert_int 4 (race toy1 toy2);
    assert_car (car 96 10) toy1);
  test "race with a car that is ahead @ task 6" (fun () ->
    let toy1 = car 100 0 in
    let toy2 = { speed = 3; battery_drain = 1; battery = 80; distance = 60 } in
    assert_int (-58) (race toy1 toy2);
    assert_car
      { speed = 3; battery_drain = 1; battery = 79; distance = 63 }
      toy2);
  test "race with a car whose battery is empty @ task 6" (fun () ->
    assert_int 10 (race (car 100 20) (car 0 15)));
]

let () =
  run_test_tt_main ("jedliks toys tests" >::: tests)
