x = lerp(x, obj_hipnatuese.x, 0.5)
y = lerp(y, obj_hipnatuese.y, 0.5)
x += random_range(-4,4)
y += random_range(-4,4)
image_alpha -= 0.025
image_xscale += 0.01+random(0.01)
image_yscale += 0.01+random(0.01)
if image_alpha < 0
	instance_destroy()