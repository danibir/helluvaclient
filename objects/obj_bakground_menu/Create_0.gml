nebulacol = c_blue	
nebulacol_curr = c_black

list_stars = []
list_nebulas = []
staticspeed = -0.4
scrollspeed = -600
speedfix = 0.04
border = 300
nebulacentered = 0.5

createPoint = function () {
	var yr = function () {
		var rpos = lerp(-border, room_width + border, random(1))
		var centerness = (rpos) / (room_height)
		var centertri = 1 - abs(2 * (centerness) - 1)
		var centertriR = abs(2 * (centerness) - 1)
		return lerp(rpos, room_height / 2, nebulacentered * centertri)
	}
	var obj = {
		x: lerp(-border, room_width + border, random(1)),
		y: lerp(-border, room_width + border, random(1)),
		depth: sqrt(random_range(1, 400)),
		yr: yr
	}
	obj.y = obj.yr()
	return obj
}
placeStar = function () {
	var obj = createPoint()
	obj.twinkleval = 0
	obj.twinklechance = 1/2400
	obj.radius = lerp(1, 3, random(1)) / 2
	obj.blendrate = lerp(0.2, 0.6, random(1))
	array_push(list_stars, obj)
}
placeNebula = function () {
	var obj = createPoint()
	var r = lerp(192, 255, random(1))
	var g = lerp(15, 39, random(1))
	var b = lerp(222, 255, random(1))
	var discolor = make_colour_rgb(r, g, b)
	obj.discolor = discolor
	obj.blendrate = lerp(0.1, 0.5, random(1))
	obj.opacity = lerp(0.1, 0.4, random(1)) /30
	obj.size = lerp(0.2, 1.4, random(1)) * 4
	array_push(list_nebulas, obj)
}

repeat(3000) {
	placeStar()
}
repeat(4000) {
	placeNebula()
}

obj_log.log("background_menu", "starting space?")