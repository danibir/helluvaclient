/*
var response = async_load
var arr = ds_map_keys_to_array(response)
var log = "";
show_debug_message("MAP START")
for (var i = 0; i < array_length(arr); i++) {
    log += arr[i] + ": " + string(response[? arr[i]]) + " || ";
}
show_debug_message(log)
show_debug_message("")