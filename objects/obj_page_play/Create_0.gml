// Inherit the parent event
event_inherited()

title = "Play"

i_create = create_button("Create room")
i_create.x = 0
i_create.y = -60

var jx = 0
var jy = 110
i_code = create_input("Code")
i_code.x = jx - 125
i_code.y = jy - 100

i_join = create_button("Join room")
i_join.x = jx
i_join.y = jy

i_back = create_button("Back to menu")
i_back.y = 300