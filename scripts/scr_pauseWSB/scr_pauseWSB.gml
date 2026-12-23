function scr_pauseWSB()
{
	if active
	{
	    shader_set(shd_wave)
	    shader_set_uniform_f(timeUniform, waveTime++)
	    shader_set_uniform_f(frequencyUniform, freq)
	    shader_set_uniform_f(amplitudeUniform, amp*activelrp)
		gpu_set_blendenable(false)
	    draw_sprite(screenSprite, 0, 0, 0)
		gpu_set_blendenable(true)
		draw_sprite(screenSprite2, 0, 0, 0)
	    shader_reset()
	    draw_set_alpha(graphBack.alpha)
	    draw_rectangle_colour(0, 0, 960, 540, c_white, c_white, c_white, c_white, false)
	    draw_set_alpha(1)
	}
    
	var xx = 960 - 300, yy = (540 / 2) - (80 * ((array_length(options) - 1) / 2))
    
	draw_set_font(global.bigfont);
	draw_set_halign(fa_center);
	for (var i = 0; i < array_length(options); i++)
	{
	    var q = options[i]
	    q.offsetX = lerp(q.offsetX, !active ? 960 : (selected == i ? -15 : 0), 0.15)
		draw_sprite(spr_pauseSelectBacon, selected != i, xx + q.offsetX, yy + (80 * i))
	    draw_set_colour((selected == i) ? c_white : c_gray)
	    draw_textEX(xx + q.offsetX, (yy + (80 * i)) - 24, string_dict(q.option))
	}
    
	draw_sprite_ext(spr_pauseBorder, 0, 960 / 2, 540 / 2, graphBorderSize, graphBorderSize, 0, c_white, 1);
    
	if global.level != -4 && active
	{
	    for (var i = 0; i < array_length(hearts); i++)
	    {
	        var q = hearts[i];
			var _x = q.x, _y = q.y
			if _x > -96 && _x < 1056 && _y > -96 && _y < 636
			{
		        draw_set_alpha(q.alpha);
		        draw_sprite(q.sprite, q.index, q.x, q.y);
		        draw_set_alpha(1);
		        q.index += 0.05;
		        q.y -= 0.35;
		        q.x = wave(q.xstart - 5, q.xstart + 5, 5, 60);
		        if (!q.fadeout)
		        {
		            q.alpha = approach(q.alpha, 1, 0.05);
		            q.fadeoutTimer = approach(q.fadeoutTimer, 0, 1);
		            if (q.fadeoutTimer <= 0)
		                q.fadeout = true;
		        }
		        else if (q.fadeout)
		        {
		            q.alpha = approach(q.alpha, 0, 0.005);
		            if (q.alpha <= 0)
		            {
		                array_delete(hearts, i, 1);
		                i--;
		            }
		        }
		    }
		}
	}
    
	with (bacon)
	{
	    draw_sprite(spr_pauseTable, smokeIndex, round(x), round(y));
	    var _sprite = get_baconera(spr_pauseBacon, other.character);
	    pal_swap_set(global.PlayerCharacters[other.character].sprites.player.palette, other.playerPalIndex, false)
	    draw_sprite(_sprite, 0, round(x), round(y))
	    shader_reset()
	    pattern_draw(_sprite, 0, round(x), round(y), 1, 1, 0, 16777215, 1, global.PlayerCharacters[other.character].patternSpr, global.PlayerCharacters[other.character].patColors, global.PlayerCharacters[other.character].sprites.player.palette, other.playerPalIndex)
		if global.level != -4
		    draw_sprite(spr_pauseTreasure, 1, round(x) + 134, round(y) + 56)
		x = lerp(x, other.active ? (303 + wave(0, -3, 3, 3)) : -96, other.active ? 0.05 : 0.2)
	    y = lerp(y, other.active ? (344 + wave(0, 3, 4, 60)) : (540 + 264), other.active ? 0.1 : 0.2)
	    smokeIndex += 0.1
	}
	
	graphBorderSize = lerp(graphBorderSize, 2-active, 0.15)
}