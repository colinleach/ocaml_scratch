type color =
  | Red
  | White
  | Rose

type wine = { name : string; year : int; country : string; color : color }

val wines_of_color : wine list -> color:color -> wine list
(** [wines_of_color wines ~color] is the wines of this color. *)

val wines_from_country : wine list -> country:string -> wine list
(** [wines_from_country wines ~country] is the wines from this country. *)

val wines_from_years : wine list -> first:int -> last:int -> wine list
(** [wines_from_years wines ~first ~last] is the wines from these years, and
    those between them. *)

val find_wines : wine list -> color:color -> country:string -> wine list
(** [find_wines wines ~color ~country] is the wines of this color from this
    country. *)

val names_of_wines : wine list -> condition:(wine -> bool) -> string list
(** [names_of_wines wines ~condition] is the names of the wines for which
    [condition] returns [true]. *)
