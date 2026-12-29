for (var i = 0; i < array_length(inputs); i++) {
	inputs[i].obj.x = lerp(inputs[i].obj.x, x + inputs[i].x, inputlerp)
	inputs[i].obj.y = lerp(inputs[i].obj.y, y + inputs[i].y, inputlerp)
	var input = inputs[i].obj
	if (input.enter == true) {
		inputs[i].obj.enter = false
		if (i != array_length(inputs) - 1) {
			inputs[i + 1].obj.selected = true
		}
	}
}