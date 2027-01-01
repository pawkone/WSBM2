if !broke
{
    image_angle += (vspeed+8)/4
    vspeed += 1
    if y > 510
    {
        for (var i = 0; i < 8; i++)
            array_push(particles, [spr_comboM_vaseDebri, i, x, y, random_range(0, 360), random_range(-12, -5)*1.5, random_range(-8, -12)*1.5])
        scr_soundeffect(sfx_comboM_vaseBreak, random_range(0.95,1.05))
        broke = true
		vspeed = 0
    }
}
else
{
	for (var i = array_length(particles)-1; i >= 0; i--)
	{
		particles[i][2] += particles[i][5]
		particles[i][3] += particles[i][6]
		particles[i][4] += max(particles[i][5], particles[i][6])/10
		particles[i][6] += 0.66
		if particles[i][3] > 690
			array_delete(particles, i, 1)
	}
	if array_length(particles) == 0
	    instance_destroy()
}
