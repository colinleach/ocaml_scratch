open Base

module type Greeter = sig
  val language_name : string
  val greet : string -> string
end

module type Polite_greeter = sig
  include Greeter

  val say_goodbye : string -> string
end

let say_hello (module G : Greeter) visitor =
  "I can speak " ^ G.language_name ^ ": " ^ G.greet visitor

module Italian : Greeter = struct
  let language_name = "Italian"
  let greet visitor = "Ciao " ^ visitor ^ "!"
end

module Portuguese : Greeter = struct
  let language_name = "Portuguese"
  let greet visitor = "Olá " ^ visitor ^ "!"
end

let say_hello_in_every_language greeters visitor =
  List.map greeters ~f:(fun greeter -> say_hello greeter visitor)

module German : Polite_greeter = struct
  let language_name = "German"
  let greet visitor = "Hallo " ^ visitor ^ "!"
  let say_goodbye visitor = "Tschüss " ^ visitor ^ "!"
end

let meet_and_part (module P : Polite_greeter) visitor =
  [say_hello (module P) visitor; P.say_goodbye visitor]
