function server_get(url, origin="unnamed") {
    var location = obj_network.server_url + url
    var headers = ds_map_create()
    // Attach authentication cookie if available
    if (obj_network.auth_cookie != "") {
        headers[? "Cookie"] = obj_network.auth_cookie
    }
    var request_id = http_request(
        location,
        "GET",
        headers,
        ""
    )
    ds_map_destroy(headers)
    obj_log.log(origin, "Made GET request to " + location)
    return request_id
}

function server_post(url, data, origin="unnamed") {
    var body = json_stringify(data)
    var location = obj_network.server_url + url
    var headers = ds_map_create()
    headers[? "Content-Type"] = "application/json"
    // Include authentication cookie
    if (obj_network.auth_cookie != "") {
        headers[? "Cookie"] = obj_network.auth_cookie;
    }
    var request_id = http_request(
        location,
        "POST",
        headers,
        body
    )
    ds_map_destroy(headers)
	obj_log.log(origin, "Made POST request to " + location)
    return request_id
}

function server_listen(filters=[]) {
	var resgrab = instance_create_layer(x, y, "Instances", obj_res_grab)
	list = [
		function (res) { return (res.success)}
	]
	array_foreach(filters, function (filter) { array_push(list, filter)})
	resgrab.filters = list
	return resgrab
}
function filter_failRes(res) {
	return res.success == true and res.processed = false
}