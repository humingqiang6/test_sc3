type form =
  | Cercle of float
  | Rectangle of float * float
  | Triangule of float * float * float

let perimetre = function
  | Cercle r -> 2.0 *. Sys.pi *. r
  | Rectangle (l1, l2) -> 2.0 *. (l1 +. l2)
  | Triangule (a, b, c) -> a +. b +. c

let aire = function
  | Cercle r -> Sys.pi *. (r *. r)
  | Rectangle (l1, l2) -> l1 *. l2
  | Triangule (a, b, c) ->
      let s = (a +. b +. c) /. 2.0 in
      sqrt (s *. (s -. a) *. (s -. b) *. (s -. c))
