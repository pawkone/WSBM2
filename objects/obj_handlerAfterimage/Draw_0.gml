if !ds_list_empty(afterimages)
{
    for (var i = 0; i < ds_list_size(afterimages); i++)
    {
        with ds_list_find_value(afterimages, i)
        {
			if visible || image_alpha < 0
			{
	            var _shd = false, _blend = c_white
	            switch (type)
	            {
	                case afterimagetype.normal:
	                    _blend = image_blend
	                    break
                
	                case afterimagetype.blur:
					case afterimagetype.crashMach:
	                    pal_swap_set(obj_player.spr_palette, obj_player.palIndex, false)
	                    _blend = image_blend
	                    _shd = true
	                    break
                
	                case afterimagetype.buzzsaw:
	                    shader_set(shd_fullshade)
	                    shader_set_uniform_f_array(other.uniformLight, [color_get_red(16071083) / 255, color_get_green(16071083) / 255, color_get_blue(16071083) / 255])
	                    shader_set_uniform_f_array(other.uniformDark, [color_get_red(16749804) / 255, color_get_green(16749804) / 255, color_get_blue(16749804) / 255])
	                    _shd = true
	                    break;
                
	                case afterimagetype.mach:
						_blend = image_blend
	                    break
				
	                case afterimagetype.selectcolor:
	                    shader_set(shd_fullshade)
	                    shader_set_uniform_f_array(other.uniformLight, [color_get_red(selectcolor) / 255, color_get_green(selectcolor) / 255, color_get_blue(selectcolor) / 255])
	                    shader_set_uniform_f_array(other.uniformDark, [color_get_red(selectcolor2) / 255, color_get_green(selectcolor2) / 255, color_get_blue(selectcolor2) / 255])
	                    _shd = true
	                    break
					
	                case afterimagetype.coloradd:
	                    gpu_set_blendmode(bm_add)
						_blend = image_blend
	                    _shd = true
	                    break
                
	                case afterimagetype.milton:
	                    shader_set(shd_fullshade)
	                    shader_set_uniform_f_array(other.uniformLight, [color_get_red(16736352) / 255, color_get_green(16736352) / 255, color_get_blue(16736352) / 255])
	                    shader_set_uniform_f_array(other.uniformDark, [color_get_red(9580846) / 255, color_get_green(9580846) / 255, color_get_blue(9580846) / 255])
	                    _shd = true
	                    break
                
					case afterimagetype.dreamAttack:
	                    shader_set(shd_fullshade);
	                    shader_set_uniform_f_array(other.uniformLight, [0.9725490196078431, 0.47058823529411764, 0.6901960784313725])
	                    shader_set_uniform_f_array(other.uniformDark, [0.9098039215686274, 0.3137254901960784, 0.596078431372549])
						_shd = true
						alpha = 1
						fadeoutAlpha = 1
						break
					
	                case afterimagetype.dreamMach:
	                    var col = [color_get_red(image_blend) / 255, color_get_green(image_blend) / 255, color_get_blue(image_blend) / 255]
	                    shader_set(shd_fullshade)
	                    shader_set_uniform_f_array(other.uniformLight, [col[0], col[1], col[2]])
	                    shader_set_uniform_f_array(other.uniformDark, [col[0] - 0.3, col[1] - 0.3, col[2] - 0.3])
	                    _shd = true
						alpha = 1
						fadeoutAlpha = 1
	                    break
					
	                case afterimagetype.redemMach1:
	                    shader_set(shd_fullshade)
	                    shader_set_uniform_f_array(other.uniformLight, [color_get_red(#259225) / 255, color_get_green(#259225) / 255, color_get_blue(#259225) / 255])
	                    shader_set_uniform_f_array(other.uniformDark, [color_get_red(#922525) / 255, color_get_green(#922525) / 255, color_get_blue(#922525) / 255])
	                    _shd = true
						alpha = 0.875
						fadeoutAlpha = 1
	                    break
				
					case afterimagetype.redemMach2:
	                    shader_set(shd_fullshade)
	                    shader_set_uniform_f_array(other.uniformLight, [color_get_red(#922592) / 255, color_get_green(#922592) / 255, color_get_blue(#922592) / 255])
	                    shader_set_uniform_f_array(other.uniformDark, [color_get_red(#ff2525) / 255, color_get_green(#ff2525) / 255, color_get_blue(#ff2525) / 255])
	                    _shd = true
						alpha = 0.875
						fadeoutAlpha = 1
	                    break
					
					case afterimagetype.redemPound:
	                    shader_set(shd_fullshade)
	                    shader_set_uniform_f_array(other.uniformLight, [color_get_red(#f98fbe) / 255, color_get_green(#f98fbe) / 255, color_get_blue(#f98fbe) / 255])
	                    shader_set_uniform_f_array(other.uniformDark, [color_get_red(#ec6eaa) / 255, color_get_green(#ec6eaa) / 255, color_get_blue(#ec6eaa) / 255])
	                    _shd = true
	                    break
				
	                case afterimagetype.twistMach1:
	                    shader_set(shd_fullshade)
	                    shader_set_uniform_f_array(other.uniformLight,  [color_get_red(#a541ff) / 255, color_get_green(#a541ff) / 255, color_get_blue(#a541ff) / 255])
	                    shader_set_uniform_f_array(other.uniformDark, [1, 1, 1])
	                    _shd = true
						alpha = 0.75
						fadeoutAlpha = 1
	                    break
				
					case afterimagetype.twistMach2:
	                    shader_set(shd_fullshade)
	                    shader_set_uniform_f_array(other.uniformLight, [color_get_red(#f8e080) / 255, color_get_green(#f8e080) / 255, color_get_blue(#f8e080) / 255])
	                    shader_set_uniform_f_array(other.uniformDark, [color_get_red(#d88818) / 255, color_get_green(#d88818) / 255, color_get_blue(#d88818) / 255])
	                    _shd = true
						alpha = 0.75
						fadeoutAlpha = 1
	                    break
	            }
				draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, angle, _blend, image_alpha * alpha * fadeoutAlpha)
	            if _shd
				{
	                shader_reset()
					gpu_set_blendmode(bm_normal)
				}
			}
		}
    }
}
