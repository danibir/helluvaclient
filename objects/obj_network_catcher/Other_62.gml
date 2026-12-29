// Async - HTTP

var response = async_load

if (response[? "status"] <= 0) { //is it actually returned
	obj_log.log("catcher", "Caught response! (" +  response[? "url"]+ ")")
	var obj = { //create parsed object for global.res
		ticket: ticketCount, //ticket, to avoid confusion between twinning responses
		raw: {  //raw response object
		    id: response[? "id"],
		    url: response[? "url"],
		    status: response[? "status"],
		    http_status: response[? "http_status"]
		},
		lifetime: 5, //lifetime
		processed: false, //update this state for res grabbers after having utilized the object
		body: undefined, //received respone
		success: false,
		error: "",
		cookie: ""
	}
	
	try { //trying to parse
		obj.body = json_parse(response[? "result"])
		obj.success = true
	} catch (err) {
		obj_log.log("catcher", "WARNING! Couldn't parse response from server!")
		obj.body = response[? "result"]
		obj.success = false
	}
	
	if (ds_map_exists(response, "response_headers")) {
	    var headers = response[? "response_headers"]
	    if (ds_exists(headers, ds_type_map)) {
	        var keys = ds_map_keys_to_array(headers)
	        for (var i = 0; i < array_length(keys); i++) {
	            var key = keys[i]
	            if (string_lower(key) == "set-cookie") {
	                var cookie_header = headers[? key];
	                // Extract name=value before cookie attributes
	                var separator = string_pos(";", cookie_header)
	                if (separator > 0) {
	                    obj.cookie = string_copy(cookie_header, 1, separator - 1)
	                } else {
	                    obj.cookie = cookie_header
	                }
	            }
	        }
	    }
	}
	
	obj_log.log("catcher", "body - " + string(obj.body))
	
	array_push(obj_network.res, obj) //push to global.res
	ticketCount++ //nudge ticket number
}

if (ticketCount >= ticketMax) ticketCount = 0 //loop around to 0 when reaching max