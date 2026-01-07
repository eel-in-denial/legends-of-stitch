extends Node
class_name HealthComponent

var health: float = 0
var pseudo_damage: float = 0

func take_damage(damage: int):
	health -=  damage

func heal(h_amount: int):
	health += h_amount

func take_pseudo_damage(damage: int):
	pseudo_damage += damage

func trigger_pseudo_damage():
	health -= pseudo_damage
	reset_pseudo_damage()

func reset_pseudo_damage():
	pseudo_damage = 0
