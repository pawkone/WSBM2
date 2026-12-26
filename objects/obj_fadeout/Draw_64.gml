var _a = clamp(alpha,0,1)
if _a > 0
{
	draw_set_alpha(_a)
	draw_rectangle_colour(0, 0, 960, 540, 0, 0, 0, 0, false)
	draw_set_alpha(1)
	switch type
	{
		case 1: case 2:
			if (type == 1) ? !fadein : fadein
				draw_rectangle_colour(0, 0, _a*_a*960, 540, 0, 0, 0, 0, false)
			else
				draw_rectangle_colour(960 - _a*_a*960, 0, 960, 540, 0, 0, 0, 0, false)
			break
		case 3: case 4:
			if (type == 3) ? !fadein : fadein
				draw_rectangle_colour(0, 0, 960, _a*_a*540, 0, 0, 0, 0, false)
			else
				draw_rectangle_colour(0, 540 - _a*_a*540, 960, 540, 0, 0, 0, 0, false)
			break
	}
}