screen = {
	obj: instance_create_layer(x, y, "UI", obj_screen),
	x: 0,
	y: 0
}
title = "notitle"
inputs = [screen]
create_input = function (label) {
	var obj = instance_create_layer(x, y, "UI", obj_input)
	obj.label = label
	var struct = {
		obj: obj,
		x: 0,
		y: 0,
	}
	array_push(inputs, struct)
	return struct
}
create_button = function (label) {
	var obj = instance_create_layer(x, y, "UI", obj_button)
	obj.label = label
	var struct = {
		obj: obj,
		x: 0,
		y: 0,
	}
	array_push(inputs, struct)
	return struct
}
create_check =  function (label) {
	var obj = instance_create_layer(x, y, "UI", obj_check)
	obj.label = label
	var struct = {
		obj: obj,
		x: 0,
		y: 0,
	}
	array_push(inputs, struct)
	return struct
}
create_bar =  function (label) {
	var obj = instance_create_layer(x, y, "UI", obj_bar)
	obj.label = label
	var struct = {
		obj: obj,
		x: 0,
		y: 0,
	}
	array_push(inputs, struct)
	return struct
}
inputlerp = 1