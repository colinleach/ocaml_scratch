module type Greeter = sig
  val language_name : string
  (** The name of the language, in English. *)

  val greet : string -> string
  (** [greet visitor] is a greeting in this language. *)
end

module type Polite_greeter = sig
  include Greeter

  val say_goodbye : string -> string
  (** [say_goodbye visitor] is a farewell in this language. *)
end

val say_hello : (module Greeter) -> string -> string
(** [say_hello greeter visitor] is what the robot says to this visitor. *)

module Italian : Greeter

module Portuguese : Greeter

val say_hello_in_every_language : (module Greeter) list -> string -> string list
(** [say_hello_in_every_language greeters visitor] is what the robot says in
    each of the languages. *)

module German : Polite_greeter

val meet_and_part : (module Polite_greeter) -> string -> string list
(** [meet_and_part greeter visitor] is what the robot says first, and what it
    says when the visitor leaves. *)
