obj_log.log("heartbeat", "sending heartbeat. awaiting response.")
r_beat = server_get("/check", "heartbeat")
r_beat_listener = server_listen([
	function (res) { return (array_contains(res.body.tags, "beat"))}
])
check = true
checktimer = 0
checktimermax = 15 * 60
retry = 5 * 60