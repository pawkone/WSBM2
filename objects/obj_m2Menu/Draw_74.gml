if instance_exists(obj_option) exit

draw_set_font(global.creditsfont);
draw_set_halign(0);
draw_set_valign(0);
if state == "files"
	event_user(0)
else if state == "draw" || state == "select"
{
	hand_y = 540
	if tv_static < 0
	{
		global.saveFile = game_save_id + $"fun.xda"
		obj_player.targetRoom = hotel_start
		with obj_player
		{
			targetRoom = hotel_start
			global.resetRoom = targetRoom;
			generalReset();
			door = "A";
			movespeed = 0;
			vsp = 0;
			hsp = 0;
			state = scr_player_normal;
			grounded = true
			sprite_index = sprites.idle
			room_goto(targetRoom)
		}
	}
	else
		tv_static--
}

if fadestage >= 0 && fadestage < 2
{
	fadestage += 1/10
	if fadestage == 1
		state = fadestate
	draw_set_alpha(fadestage > 1 ? 1-(fadestage-1) : fadestage)
	draw_rectangle_colour(0,0,960,540,0,0,0,0,false)
	draw_set_alpha(1)
}
else
	fadestage = -1