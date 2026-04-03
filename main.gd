extends HBoxContainer
var portrait_builder:Unit_Portrait_Builder

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	portrait_builder = Unit_Portrait_Builder.new()
	portrait_builder.build_at(self).add_hat("Hat_One").add_background(Color.AQUA)
	
	portrait_builder.reset().build_at(self)
	
