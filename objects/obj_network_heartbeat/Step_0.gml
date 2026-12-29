var index = array_find_index(r_beat_listener.responses, function (res) { 
	return (res.success == true and res.processed = false and res.raw.id == r_beat)
})
if (index != -1) {
	obj_log.log("heartbeat", "Beat retrieved!")
	r_beat_listener.responses[index].processed = true
	checktimer = checktimermax
	check = false
	if (!obj_network.alive)
		obj_log.log("heartbeat", "Connection established.")
	obj_network.alive = true
}
checktimer--
if checktimer == 0 and check = false {
	obj_log.log("heartbeat", "Sending new beat...")
	r_beat = server_get("/check", "heartbeat")
	check = true
}
if checktimer <= -retry {
	obj_log.log("heartbeat", "Beat timeout. Retrying...")
	r_beat = server_get("/check", "heartbeat")
	checktimer = 0
	check = true
	if (!!obj_network.alive)
		obj_log.log("heartbeat", "Connection break?")
	obj_network.alive = false
}