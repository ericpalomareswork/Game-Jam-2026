extends Node

var nivel_seleccionado: int = 1

var juego_ganado: bool = false
var muertes_totales: int = 0

func avanzar_nivel():
	nivel_seleccionado += 1
