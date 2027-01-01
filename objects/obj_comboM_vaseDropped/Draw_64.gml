pal_swap_set(pal_comboM_vase, palindex, false)
if !broke
    draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, image_angle, c_white, 1)
else
{
	for (var i = array_length(particles)-1; i >= 0; i--)
		draw_sprite_ext(particles[i][0], particles[i][1], particles[i][2], particles[i][3], 1, 1, particles[i][4], c_white, 1)
}
shader_reset()