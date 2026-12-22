open Base

module Red = struct
  type t = { battery : int; distance : int }

  let make _ = failwith "'Red.make' is missing"
  let drive _ = failwith "'Red.drive' is missing"
  let display _ = failwith "'Red.display' is missing"
end

module Blue = struct
  type t = { battery : int; distance : int; speed : int }

  let make _ = failwith "'Blue.make' is missing"
  let drive _ = failwith "'Blue.drive' is missing"
  let display _ = failwith "'Blue.display' is missing"
end

let drive_both _ = failwith "'drive_both' is missing"

let leader _ _ = failwith "'leader' is missing"

module Purple = struct
  include Blue

  let drive _ = failwith "'Purple.drive' is missing"
end
