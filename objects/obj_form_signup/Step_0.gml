if (i_enter.obj.enter == true) {
	i_enter.obj.enter = false
	var user = i_user.obj.value
	var pass = i_pass.obj.value
	var pass2 = i_pass2.obj.value
	
	var obj = {
		username: user,
		password: pass,
		confirm: pass2
	}
	
	server_post("/user/signup", obj, "form_signin")
}

var index = array_find_index(listener.responses, function (res) { 
	return (filter_failRes(res))
})
if (index != -1) {
	obj_log.log("form_signin", "result returned")
	listener.responses[index].processed = true
	var result = listener.responses[index]
	if (result.body.value.success == 0) {
		errortext = result.body.value.error
	}
	if (result.body.value.success == 1) {
		room_goto(Room_login)
	}
}

if (i_login.obj.enter == true) {
	room_goto(Room_login)
}