array_foreach(list_nebulas, function (nebula) {
	var setcolor =  merge_colour(nebulacol_curr, nebula.discolor, nebula.blendrate)
	draw_sprite_ext(spr_fogball, 0, nebula.x, nebula.y, nebula.size, nebula.size, 0, setcolor, nebula.opacity)
	//draw_circle(nebula.x, nebula.y, 64 * nebula.size, false)
})
array_foreach(list_stars, function (star) {
	var opmin = 0.5
	var opmax = 1
	var opacity = lerp(opmin, opmax, star.twinkleval)
	opacity *= 1 - sqrt(log10(star.depth))*0.01
	draw_set_alpha(opacity)
	var col = merge_colour(c_white, nebulacol_curr, star.blendrate)
	draw_set_colour(col)
	//draw_point(star.x, star.y)
	draw_circle(star.x, star.y, star.radius, false)
	var starspeed = scrollspeed / star.depth
	if (abs(starspeed) > 0.1) {
		opacity = lerp(opacity, opmin, 0.7)/2
		var traildecay = 0.07 / abs(starspeed)
		var ticks = clamp(abs(starspeed), 1, 64)
		var trailstep = ticks * sign(starspeed)
		var trailcount = trailstep
		while opacity > 0 {
			opacity -= traildecay * ticks / 2
			draw_set_alpha(opacity * 0.9)
			draw_circle(star.x -trailcount, star.y, star.radius, false)
			trailcount += trailstep
		}
	}
})
draw_set_alpha(1)
