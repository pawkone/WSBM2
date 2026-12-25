patternPos += 0.1;
stateTimer--;
patternAlpha = approach(patternAlpha, fadein ? 1 : 0, 1/30);

if (stateTimer <= 0)
{
    stateTimer = fadein ? 60 : 180;
    fadein = !fadein;
    if (fadein)
	{
		var _old_pi = patternIndex, _n = sprite_get_number(spr_tileDoodles), _i = 0
		if _n > 0
		{
			while _old_pi == patternIndex && _i < 20
			{
				patternIndex = irandom(_n)
				_i++
			}
		}
	}
}
