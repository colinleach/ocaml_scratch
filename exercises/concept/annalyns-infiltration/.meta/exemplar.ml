open Base

let can_fast_attack knight_is_awake = not knight_is_awake

let can_spy knight_is_awake archer_is_awake prisoner_is_awake =
  knight_is_awake || archer_is_awake || prisoner_is_awake

let can_signal_prisoner archer_is_awake prisoner_is_awake =
  prisoner_is_awake && not archer_is_awake

let can_free_prisoner
    knight_is_awake archer_is_awake prisoner_is_awake pet_dog_is_present =
  let can_free_with_dog = pet_dog_is_present && not archer_is_awake in
  let can_free_alone =
    prisoner_is_awake && not knight_is_awake && not archer_is_awake
  in
  can_free_with_dog || can_free_alone
