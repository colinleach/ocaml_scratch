val exchange_money : float -> float -> float
(** [exchange_money budget exchange_rate] is the amount of foreign currency you
    get. *)

val get_change : float -> float -> float
(** [get_change budget exchanging_value] is the amount of money left. *)

val get_value_of_bills : int -> int -> int
(** [get_value_of_bills denomination number_of_bills] is the total value of the
    bills. *)

val get_number_of_bills : float -> int -> int
(** [get_number_of_bills amount denomination] is the number of whole bills in
    the amount. *)

val get_leftover_of_bills : float -> int -> float
(** [get_leftover_of_bills amount denomination] is the amount left after taking
    out the whole bills. *)

val exchangeable_value : float -> float -> int -> int -> int
(** [exchangeable_value budget exchange_rate spread denomination] is the value of
    the whole bills you get, when the rate includes the spread. *)
