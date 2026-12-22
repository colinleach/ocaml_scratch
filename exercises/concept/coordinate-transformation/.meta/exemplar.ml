open Base

let translate dx dy (x, y) = (x + dx, y + dy)

let scale sx sy (x, y) = (x * sx, y * sy)

let transform_shape f = List.map ~f

let combine f g point = g (f point)

let keep_on_canvas width height f point =
  let (x, y) = f point in
  if 0 <= x && x <= width && 0 <= y && y <= height then (x, y) else point
