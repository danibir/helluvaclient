obj_log.log("room_login", "Started room!")

dropme = false
if (obj_network.auth_cookie != "") {
	obj_log.log("room_login", "Cookie found. Continuing session?")
	dropme = true
	room_goto(Room_menu)
}

placeForm = function (err = "") {
	obj_log.visual = false
	var form = instance_create_layer(room_width / 2, room_height / 2, "Instances", obj_form_login)
	form.errortext = err
}

listening = false
listener = NaN

login = { user: global.config.username, pass: global.config.password }
if (dropme == false) {
	if (string_length(login.user) > 0 and string_length(login.pass) > 0){
		obj_log.log("room_login", "Login credentials found in save? Attempting to log in...")
		listening = true
		var user = login.user
		var pass = login.pass
		var obj = {
			username: user,
			password: pass
		}
		listener = server_listen([ function(res) { return array_contains(res.body.tags, "loginform") }])
		server_post("/user/login", obj, "login_form")
	} else {
		obj_log.log("room_login", "No login credentials found in save, prompting form.")
		listening = false
		placeForm()
	}
}