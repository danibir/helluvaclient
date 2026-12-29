server_url = global.config.server_url
res = []
alive = false
auth_cookie = ""
instance_create_layer(x, y, "Instances", obj_network_catcher)
instance_create_layer(x, y, "Instances", obj_network_heartbeat)