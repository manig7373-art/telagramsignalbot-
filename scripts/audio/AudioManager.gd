extends Node
var bus_master:=0.8
func play_sfx(_name:String,_pos:=Vector3.ZERO): pass
func set_volume(v:float): bus_master=clamp(v,0,1); AudioServer.set_bus_volume_db(0,linear_to_db(max(0.001,bus_master)))
