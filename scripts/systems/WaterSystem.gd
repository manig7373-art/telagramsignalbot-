extends Node
func get_nearest_water(pos:Vector3, radius:=40.0):
	var best=null; var best_d=radius
	for w in get_tree().get_nodes_in_group("water"):
		var d=pos.distance_to(w.global_position)
		if d<best_d: best=w; best_d=d
	return best
