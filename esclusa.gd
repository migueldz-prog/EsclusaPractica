extends Node2D

var activaciones: int = 0
var baterias: int = 0
var terminado: bool = false

#variables nuevas para la cuenta atras
var tiempo: float = 5.0
var perdido: bool = false

func _ready() -> void:
	for bateria: Area2D in [$BateriaA, $BateriaB]:
		bateria.body_entered.connect(_recoger_bateria.bind(bateria))

func _process(delta: float) -> void:
	#proces esta en cada fotograma, delta son los sec desde el fotograma anterior->por ello se resta a tiempo
	if terminado or perdido:
		return
	tiempo -= delta
	if tiempo <= 0.0:
		tiempo = 0.0
		perdido = true
		$Jugador.set_physics_process(false)#deja de permitir al jugador moverse
		$Estado.text = "Se acabó el tiempo. Pulsa R para repetir."#saca este mensaje
	_actualizar_marcador()
	
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("reiniciar"):
		get_tree().reload_current_scene()

func _on_sensor_body_entered(cuerpo: Node2D) -> void:
	if activaciones > 0:#si hay mas de 0 ya no se suman mas activacioens
		return
		
	if baterias < 2: #si 2 es mayor que el n de baterias. Faltan baterias
		$Estado.text = "Faltan baterías para abrir la puerta"
		return
	activaciones += 1
	$Puerta/Forma.set_deferred("disabled", true)
	$Puerta.hide()
	$Estado.text = "%s ha activado el sensor." % cuerpo.name
	_actualizar_marcador()

func _recoger_bateria(_cuerpo: Node2D, bateria: Area2D) -> void:
	bateria.queue_free()
	baterias += 1
	$Estado.text = "Batería recogida."
	_actualizar_marcador()

func _on_salida_body_entered(_cuerpo: Node2D) -> void:
	if terminado:
		return
	if baterias < 2:
		$Estado.text = "Te faltan baterías. Recógelas y vuelve a entrar."
		return
	terminado = true
	$Estado.text = "Entrega completada. Pulsa R para repetir."

func _actualizar_marcador() -> void:
	$Marcador.text = "Baterías %d/2     ·     Activaciones %d     ·     Tiempo %d" % [baterias, activaciones, int(ceil(tiempo))]
