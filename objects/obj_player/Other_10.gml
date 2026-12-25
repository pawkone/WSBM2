if character < 0 || character >= array_length(global.PlayerCharacters)
	character = 0
	
xdata_open(global.saveFile)
if xdata_read("Modded", "c_char", -4) != obj_player.character
	xdata_write("Modded", "c_char", obj_player.character)
xdata_close()

event_user(1)

characterOld = character
sprites = global.PlayerCharacters[character].sprites.player;
tv_sprites = global.PlayerCharacters[character].sprites.tv
with obj_handlerGameUI
{
	if variable_instance_exists(id, "tv") && is_struct(tv)
		sprites = other.tv_sprites
}
spr_palette = global.PlayerCharacters[character].sprites.player.palette;
scr_playerSounds_load()

if palIndex < 0 || palIndex >= sprite_get_width(spr_palette)
	palIndex = 1