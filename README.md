PRACTICA DE ESCLUSA

Antes de realizar ningun cambio la puerta se abre cuando pasa el dron y se activa el sensor de la puerta con el jugador aunque no hay recogido las monedas.
Para ello he realizado distintos cambios:
  1. Para hacer que el sensor no se active con el dron, he cambiado la Mask en el inspector de l sensor, ya que la capa marca en donde esta y la mascara lo que vigila.
  2. Para hacer que el sensor no se active cuando el jugador pasa sin las baterías, en esclusa.gd en la función _on_sensor_body_entered añadí una condición de baterías<2. Por lo que ya no se abre sin las dos baterias
