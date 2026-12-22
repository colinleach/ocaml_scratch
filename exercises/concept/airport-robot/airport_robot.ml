open Base

module type Greeter = sig
  val language_name : string
  val greet : string -> string
end

module type Polite_greeter = sig
  include Greeter

  val say_goodbye : string -> string
end

let say_hello _ _ = failwith "'say_hello' is missing"

module Italian : Greeter = struct
  let language_name = "'Italian.language_name' is missing"
  let greet _ = failwith "'Italian.greet' is missing"
end

module Portuguese : Greeter = struct
  let language_name = "'Portuguese.language_name' is missing"
  let greet _ = failwith "'Portuguese.greet' is missing"
end

let say_hello_in_every_language _ _ =
  failwith "'say_hello_in_every_language' is missing"

module German : Polite_greeter = struct
  let language_name = "'German.language_name' is missing"
  let greet _ = failwith "'German.greet' is missing"
  let say_goodbye _ = failwith "'German.say_goodbye' is missing"
end

let meet_and_part _ _ = failwith "'meet_and_part' is missing"
