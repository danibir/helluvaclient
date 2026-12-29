var input = obj_network.res;

for (var i = 0; i < array_length(input); i++) {
    var response = input[i]
    // Check whether we've already recorded this ticket
    var ticket = response.ticket
    var exists = array_find_index(
        responses,
        method({ ticket: ticket }, function(elm) {
            return elm.ticket == ticket
        })
    )
    if (exists != -1) {
        continue
    }
    // Check filters
    var accepted = true
    for (var j = 0; j < array_length(filters); j++) {
        if (!filters[j](response)) {
            accepted = false
            break
        }
    }
    // Store accepted responses
    if (accepted) {
        array_push(responses, response)
    }
}