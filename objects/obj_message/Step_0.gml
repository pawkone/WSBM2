if fade > 0
{
	fadespd = 0
	image_alpha = lerp(image_alpha, 1, 0.1)
	x = lerp(x, 32, 0.1)
	fade = approach(fade, 0, 1/180)
}
else
{
	fadespd += 0.05
	image_alpha = approach(image_alpha, 0, fadespd)
	x -= fadespd*10
}