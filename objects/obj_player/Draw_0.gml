var realInfo = playerUtil_realSpr(), _new = character == chars.milton || character == chars.skatenic || isMildred

if (super)
{
    for (var i = 0; i < 16; i++)
    {
        var _xx = sin((current_time * 0.001) + (2 * i)) * 2 * i;
        var _yy = cos((current_time * 0.001) + (1 * i)) * 2 * i;
        var _alpha = abs(sin((current_time * 0.001) + (5 * i))) * 0.1;
        gpu_set_blendmode(bm_add);
        draw_sprite_ext(realInfo[0], realInfo[1], x + _xx, y + _yy, xscale * (_new ? squashX : 1) * xscaleMulti, (1 * _new ? squashY : 1) * yscaleMulti, angle, c_red, image_alpha * _alpha);
        gpu_set_blendmode(bm_normal)
    }
}

squashX = lerp(squashX, 1, 0.25);
squashY = lerp(squashY, 1, 0.25);

if flash > 0
{
    gpu_set_fog(true,16580604,0,1)
    draw_sprite_ext(realInfo[0], realInfo[1], x, y, xscale * (_new ? squashX : 1) * xscaleMulti, (1 * _new ? squashY : 1) * yscaleMulti, angle, image_blend, image_alpha);
    gpu_set_fog(false,c_white,0,1)
}
else
{
	pal_swap_set(spr_palette, palIndex, false);
	draw_sprite_ext(realInfo[0], realInfo[1], x, y, xscale * (_new ? squashX : 1) * xscaleMulti, (1 * _new ? squashY : 1) * yscaleMulti, angle, image_blend, image_alpha);
	shader_reset();
	pattern_draw(realInfo[0], realInfo[1], x, y, xscale * (_new ? squashX : 1) * yscaleMulti, (1 * _new ? squashY : 1) * yscaleMulti, angle, image_blend, image_alpha);
}

if uparrow
	draw_sprite_ext(spr_tutorialkeyspecial,3,x-21,y-62,1,1,0,c_white,1)