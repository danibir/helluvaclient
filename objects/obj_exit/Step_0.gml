if (keyboard_check(vk_rshift)) {
	charge++
	if charge >= chargemax
		game_end()
} else {
	charge -= 10
}

charge = max(0, charge)
image_alpha = sqrt(charge/chargemax)