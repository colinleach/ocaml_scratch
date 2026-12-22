val translate : int -> int -> int * int -> int * int
(** [translate dx dy] is a transformation that moves a point by [dx] and
    [dy]. *)

val scale : int -> int -> int * int -> int * int
(** [scale sx sy] is a transformation that multiplies the coordinates by [sx]
    and [sy]. *)

val transform_shape :
  (int * int -> int * int) -> (int * int) list -> (int * int) list
(** [transform_shape f] is a function that transforms each point of a shape with
    [f]. *)

val combine :
  (int * int -> int * int) ->
  (int * int -> int * int) ->
  int * int ->
  int * int
(** [combine f g] is a transformation that applies [f], and then [g]. *)

val keep_on_canvas :
  int -> int -> (int * int -> int * int) -> int * int -> int * int
(** [keep_on_canvas width height f] is a transformation that applies [f], unless
    this would move the point off the canvas. *)
