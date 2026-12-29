var log = instance_create_depth(0, 0, -1, obj_log)
log.x = 32
log.y = 32
log.image_xscale = 16.5
log.image_yscale = 11
obj_log.log("room_loader", "Started room!")
instance_create_depth(0, 0, -2, obj_exit)
config_load()
obj_log.log("room_loader", "Loaded save")
//obj_log.log("room_loader", "save:" + string(global.config))


window_set_showborder(true)
var w = room_width
var h = room_height
window_set_size(w, h)
window_center()

room_goto(Room_network)