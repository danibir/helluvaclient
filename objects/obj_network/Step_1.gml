
for (var i = array_length(res) - 1; i >= 0; i--) {

    res[i].lifetime--;

    if (res[i].lifetime <= 0) {
        array_delete(res, i, 1)
    }
}

if (!alive and room != Room_network) {
	obj_log.log("obj_network", "LOST CONTACT WITH SERVER? RETURN TO CONNECTING")
	room_goto(Room_network)
}