event_inherited()

listener = server_listen([
	function (res) { return array_contains(res.body.tags, "signupform") }
])

title = "S I G N - U P"

errortext = ""

i_user = create_input("Username")
i_user.obj.placeholder = "Enter a username..."
i_user.x = -130
i_user.y = -150

i_pass = create_input("Password")
i_pass.obj.placeholder = "Enter a password..."
i_pass.obj.hidden = true
i_pass.x = -130
i_pass.y = -70
i_pass2 = create_input("Password again")
i_pass2.obj.placeholder = "Repeat the password..."
i_pass2.obj.hidden = true
i_pass2.x = -130
i_pass2.y = 10

i_enter = create_button("Submit")
i_enter.x = 0
i_enter.y = 130

i_login = create_button("Go to Login")
i_login.x = 0
i_login.y = 200