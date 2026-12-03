PRACTICA DE ESCLUSA

Antes de realizar ningun cambio la puerta se abre cuando pasa el dron y se activa el sensor de la puerta con el jugador aunque no hay recogido las monedas.
Para ello he realizado distintos cambios:
  1. Para hacer que el sensor no se active con el dron, he cambiado la Mask en el inspector de l sensor, ya que la capa marca en donde esta y la mascara lo que vigila.
  2. Para hacer que el sensor no se active cuando el jugador pasa sin las baterías, en esclusa.gd en la función _on_sensor_body_entered añadí una condición de baterías<2. Por lo que ya no se abre sin las dos baterias

Probándolo después me caí en que si vuelves a pasar el sensor después de que la puerta este abierta se vuelve a activar. 
  Para arreglar esto en esclusa.gd en _on_sensor_body_entered de nuevo y puse otra condición para que si activaciones>0 -> return así la función no hace mas ahí. 

Por ultimo he añadido una regla para el juego que es una cuenta atrás para completar el nivel.
Para ello he creado: dos nuevas variables tiempo y perdido(bool), una función _process que es la encargada de manejar el tiempo y actualizo el marcador para que también saque el tiempo restante. Para la función he usado ayuda de la IA.

Por lo que ahora el jugador tendrá que darse prisa para completar el nivel o si no perdera.
