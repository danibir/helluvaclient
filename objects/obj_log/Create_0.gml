logList = []

scroll = 0
	
log = function(name, text) {
    var now = date_current_datetime()
    var timestamp = date_datetime_string(now)

    var line = "|| " + timestamp + " || " + name + ": " + text

    // If we're scrolled up, compensate for the new entry
    if (scroll < 0) {
        var border = 10
        var boxWidth = bbox_right - bbox_left - border * 2
        var lineSpacing = 15
        var textHeight = string_height_ext(line, lineSpacing, boxWidth)

        scroll -= textHeight + 5
    }
	var col = c_white
	if (name == "heartbeat") col = make_colour_rgb(255, 165, 196)
	if (string_copy(name, 1, 4) == "room") col = make_colour_rgb(255, 255, 121)
	if (name == "catcher") col = make_colour_rgb(143, 210, 152)
	
	var obj = {
		line: line,
		col: col
	}

    array_push(logList, obj)
};
log("obj_log", "Log opened.")

visual = false

textSurface = -1