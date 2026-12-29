draw_set_halign(fa_left)
draw_set_valign(fa_top)
draw_set_colour(c_white)
if (visual == true) {
    draw_sprite_ext(sprite_index, 0, x, y, image_xscale, image_yscale, 0, c_white, 0.75)

	var border = 10
    var boxWidth = bbox_right - bbox_left - border * 2
    var boxHeight = bbox_bottom - bbox_top - border * 2

    // Create or resize surface
    if (!surface_exists(textSurface)) {
        textSurface = surface_create(boxWidth, boxHeight)
    }
    surface_set_target(textSurface)
    draw_clear_alpha(c_black, 0)

    var displacement = scroll
    var lineSpacing = 15

    for (var i = array_length(logList) - 1; i >= 0; i--) {
        var lineText = string(logList[i].line)
        var textHeight = string_height_ext(lineText, lineSpacing, boxWidth)
        displacement += textHeight
		draw_set_colour(logList[i].col)
        draw_text_ext(0, boxHeight - displacement, lineText, lineSpacing, boxWidth)
        displacement += 5
    }

    surface_reset_target()

    // Draw clipped text inside bounding box
    draw_surface(textSurface, bbox_left + border, bbox_top + border)
}