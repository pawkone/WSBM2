palindex = 0
particles = []
broke = false
vspeed = -8
hspeed = -5
var _s = scr_soundeffect(sfx_comboM_vaseFall, random_range(0.95,1.05))
audio_sound_gain(_s, audio_sound_get_gain(_s)*3)