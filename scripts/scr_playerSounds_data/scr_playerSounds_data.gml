audio_sound_loop_start(sfx_baconfive_scream, 0.26)
audio_sound_loop_end(sfx_baconfive_scream, 0.28)
audio_sound_loop_start(sfx_player_br_airspin, 1.83)
audio_sound_loop_end(sfx_player_br_airspin, 5.14)

function scr_playerSounds_data()
{
	switch character
	{
		case chars.milton:
			sfx.voice_ok = [sfx_playerT_idle1, sfx_playerT_idle2, sfx_playerT_idle3, sfx_playerT_idle4]
			sfx.voice_laugh = [sfx_playerT_happy1, sfx_playerT_happy2, sfx_playerT_happy3, sfx_playerT_happy4]
			sfx.voice_gasp = sfx_playerT_fallingmach
			sfx.voice_hurt = [sfx_playerT_hurt1, sfx_playerT_hurt2, sfx_playerT_hurt3, sfx_playerT_hurt4, sfx_playerT_hurt5]
		break
		case chars.skatenic:
			sfx.step = sfx_skatenic_step
			sfx.jump = sfx_skatenic_jump
			sfx.grab = sfx_skatenic_grab
			sfx.machturn = sfx_skatenic_machturn
			sfx.machend = sfx_skatenic_machend
			sfx.mach = "sfx_skatenic_mach"
			sfx.voice_ok = [sfx_skatenicVoice_idle1, sfx_skatenicVoice_idle2, sfx_skatenicVoice_idle3]
			sfx.voice_laugh = [sfx_skatenicVoice_happy1, sfx_skatenicVoice_happy2]
			sfx.voice_gasp = -4
			sfx.voice_hurt = [sfx_skatenicVoice_hurt1, sfx_skatenicVoice_hurt2, sfx_skatenicVoice_hurt3]
		break
		case chars.bacon_crash:
			sfx.step = -4
			sfx.jump = sfx_player_bc_jump
			sfx.machturn = sfx_player_bc_machturn
			sfx.machend = sfx_player_bc_machend
			sfx.mach = "sfx_player_bc_mach"
			sfx.grab = "sfx_player_bc_grab"
			sfx.voice_gasp = -4
		break
		case chars.bacon_dream:
			sfx.step = sfx_player_bd_step
			sfx.jump = sfx_player_bd_jump
			sfx.machturn = sfx_player_bd_machturn
			sfx.machend = sfx_player_bd_machend
			sfx.mach = "sfx_player_bd_mach"
			sfx.grab = "sfx_player_bd_grab"
			sfx.voice_gasp = -4
		break
		case chars.bacon_redem:
			sfx.step = sfx_player_br_step
			sfx.jump = sfx_player_br_jump
			sfx.machturn = sfx_player_br_machturn
			sfx.machend = sfx_player_br_machend
			sfx.sjump = sfx_player_br_presuperjump
			sfx.sjump_release = sfx_player_br_superjump
			sfx.mach = "sfx_player_br_mach"
			sfx.grab = "sfx_player_br_grab"
			sfx.voice_gasp = -4
		break
		case chars.bacon_twist:
			sfx.step = sfx_player_br_step
			sfx.jump = sfx_player_br_jump
			sfx.machturn = sfx_player_bt_machturn
			sfx.machend = sfx_player_br_machend
			sfx.mach = "sfx_player_br_mach"
			sfx.grab = "sfx_player_br_grab"
			sfx.groundpound = sfx_player_bt_groundpound
			sfx.slam = sfx_player_bt_slam
			sfx.taunt = sfx_player_bt_taunt
			sfx.voice_gasp = -4
		break
		case chars.preoutman:
			sfx.step = sfx_player_pom_step
			sfx.jump = sfx_player_pom_jump
			sfx.machturn = sfx_player_pom_machturn
			sfx.machend = sfx_player_pom_machend
			sfx.mach = "sfx_player_pom_mach"
			sfx.grab = "sfx_player_pom_grab"
			sfx.sjump = sfx_player_pom_presuperjump
			sfx.sjump_release = sfx_player_pom_superjump
			sfx.rollgetup = sfx_player_pom_rollgetup
			sfx.groundpound = sfx_player_pom_groundpound
			sfx.slam = sfx_player_pom_slam
			sfx.voice_gasp = -4
		break
		case chars.baconfive:
			sfx.step = sfx_baconfive_step
			sfx.jump = sfx_baconfive_jump
			sfx.taunt = sfx_baconfive_taunt
			sfx.voice_gasp = -4
		break
	}
}