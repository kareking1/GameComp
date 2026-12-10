extends Area2D
class_name Hitbox

@export var damage = 10
@export var size = 60
@export var CollisionNode: CollisionShape2D
@export var DebugMeshNode: MeshInstance2D
@export var debugCollView = false


func _ready():
	#Assuming they are all circles... need to change code if we want other shapes
	CollisionNode.shape.radius = size
	DebugMeshNode.visible = debugCollView
	DebugMeshNode.mesh.radius = size * 0.05
	DebugMeshNode.mesh.height = size * 0.1
	DebugMeshNode.modulate = Color(1.0, 0.396, 0.329, 0.365)


func _on_area_entered(area: Area2D) -> void:
	if area.owner == owner: return
	area.FighterNode.take_damage(damage)
	get_parent().on_player_hit.emit()
