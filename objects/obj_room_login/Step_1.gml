if (listening == true) {
	var index = array_find_index(listener.responses, function (res) { 
		return (filter_failRes(res))
	})
	if (index != -1) {
		obj_log.log("room_login", "result returned")
		listener.responses[index].processed = true
		var result = listener.responses[index]
		if (result.body.value.success == 0) {
			placeForm(result.body.value.error)
			listening = false
		}
		if (result.body.value.success == 1) {
			if (result.cookie != "") {
			    obj_network.auth_cookie = result.cookie
			    obj_log.log("room_login", "Authentication cookie received.")
			    room_goto(Room_menu)
			} else {
				placeForm()
				obj_log.log("room_login", "Login succeeded, but no session cookie was received.")
			}
		}
	}
}