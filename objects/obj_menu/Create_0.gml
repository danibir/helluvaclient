pagestate = 0
pages = []
addPage =  function (object, name, col=c_blue) {
	var form = instance_create_layer(0, 0, "UI", object)
	var obj = {
		form: form,
		name: name,
		color: col
	}
	array_push(pages, obj)
}

addPage(obj_page_menu, "main")
addPage(obj_page_play, "play", c_red)
addPage(obj_page_avatar, "avatar", c_yellow)
addPage(obj_page_config, "config", c_black)


array_foreach(pages, function(page) {
	array_foreach(page.form.inputs, function (input) {
		input.obj.x = -2000
		input.obj.y = 5000
	})
})