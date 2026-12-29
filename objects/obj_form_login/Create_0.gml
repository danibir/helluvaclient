event_inherited()

title = "L O G I N"

listener = server_listen([
	function (res) { return array_contains(res.body.tags, "loginform") }
])
errortext = ""

i_user = create_input("Username")
i_user.obj.placeholder = "Enter your username..."
i_user.x = -130
i_user.y = -120

i_pass = create_input("Password")
i_pass.obj.placeholder = "Enter your password..."
i_pass.obj.hidden = true
i_pass.x = -130
i_pass.y = -30

i_enter = create_button("Submit")
i_enter.x = 0
i_enter.y = 130

i_signup = create_button("Go to Signup")
i_signup.x = 0
i_signup.y = 200