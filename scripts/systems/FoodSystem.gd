extends Node
func get_nearest_food(pos:Vector3, radius:=25.0, preferences:=PackedStringArray()):
	var best=null; var best_d=radius
	for f in get_tree().get_nodes_in_group("food"):
		var d=pos.distance_to(f.global_position)
		if d<best_d: best=f; best_d=d
	return best
