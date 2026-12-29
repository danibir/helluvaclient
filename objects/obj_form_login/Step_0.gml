if (i_enter.obj.enter == true) {
	i_enter.obj.enter = false
	var user = i_user.obj.value
	var pass = i_pass.obj.value
	
	var obj = {
		username: user,
		password: pass
	}
	
	server_post("/user/login", obj, "form_login")
}

var index = array_find_index(listener.responses, function (res) { 
	return (filter_failRes(res))
})
if (index != -1) {
	obj_log.log("form_login", "result returned")
	listener.responses[index].processed = true
	var result = listener.responses[index]
	if (result.body.value.success == 0) {
		errortext = result.body.value.error
	}
	if (result.body.value.success == 1) {
		global.config.username = i_user.obj.value
		global.config.password = i_pass.obj.value
		obj_log.log("form_login", global.config.password)
		config_save()
	    if (result.cookie != "") {
	        obj_network.auth_cookie = result.cookie
	        obj_log.log("form_login", "Authentication cookie received.")
	        room_goto(Room_menu)
	    } else {
	        errortext = "Login succeeded, but no session cookie was received."
	    }
	}
}

if (i_signup.obj.enter == true) {
	room_goto(Room_signup)
}