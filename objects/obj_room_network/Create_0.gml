obj_log.log("room_network", "Started room!")
obj_log.log("room_network", "Creating obj_network.")
if (!instance_exists(obj_network)) {
	instance_create_layer(x, y, "Instances", obj_network)
} else {
	obj_log.log("room_network", "obj_network already exists.")
}
instance_create_layer(room_width / 2, room_height * 0.8, "UI", obj_form_network)