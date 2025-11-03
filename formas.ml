(* Definición de un tipo algebraico en OCaml para representar formas geométricas *)
type forma =
  | Circulo of float          (* radio *)
  | Rectangulo of float * float (* ancho y alto *)
  | Triangulo of float * float * float (* tres lados *)
  | Cuadrado of float         (* lado *)

(* Ejemplo de uso *)
let ejemplo_formas = [
  Circulo 5.0;
  Rectangulo (4.0, 6.0);
  Triangulo (3.0, 4.0, 5.0);
  Cuadrado 4.0
]