open Base

let shift_back value places = value lsr places

let set_bits value mask = value lor mask

let flip_bits value mask = value lxor mask

let clear_bits value mask = value land lnot mask

let is_bit_set value position = value land (1 lsl position) <> 0
