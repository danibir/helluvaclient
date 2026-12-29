nebulacol_curr = merge_colour(nebulacol_curr, nebulacol, 1/90)
scrollspeed = lerp(scrollspeed, staticspeed, speedfix)

array_foreach(list_stars, function (star) {
	if (scrollspeed != 0) {
		star.x += scrollspeed / star.depth
		var center = room_width * 0.5
		if (sign(star.x - center) == sign(scrollspeed) and abs(star.x - center) > (center + border)) {
			star.x = center + (center + border * random(1)) * -sign(scrollspeed)
			star.y = star.yr()
		}
	}
	var twinkledie = 1/60
	star.twinkleval = max(0, star.twinkleval - twinkledie)
	var rn = floor(lerp(0, 1/star.twinklechance, random(1)))
	if (rn) == 0 {
		star.twinkleval = 1
	}
})

array_foreach(list_nebulas, function (nebula) {
	nebula.x += scrollspeed / nebula.depth
	var center = room_width * 0.5
	if (sign(nebula.x - center) == sign(scrollspeed) and abs(nebula.x - center) > (center + border)) {
		nebula.x = center + (center + border * random(1)) * -sign(scrollspeed)
		nebula.y = lerp(-border, room_height + border, random(1))
		nebula.y = nebula.yr()
	}
})