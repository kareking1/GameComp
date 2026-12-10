extends Area2D
class_name Hurtbox

@export var size = 60
@export var CollisionNode: CollisionShape2D
@export var DebugMeshNode: MeshInstance2D
@export var debugCollView = false
@export var FighterNode: CharacterBody2D

func _ready():
	#Assuming they are all circles... need to change code if we want other shapes
	CollisionNode.shape.radius = size
	DebugMeshNode.visible = debugCollView
	DebugMeshNode.mesh.radius = size * 0.05
	DebugMeshNode.mesh.height = size * 0.1
	DebugMeshNode.modulate = Color(0.965, 0.953, 0.0, 0.247)


func _on_area_entered(area: Area2D) -> void:
	if area.owner == owner: return
	print("Hitbox detected")
	print(FighterNode.current_hp)
