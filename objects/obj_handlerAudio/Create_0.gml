fadee = 1
unfoxusvol = 0
fmod_studio_system_create()
fmod_studio_system_init(1024, FMOD_STUDIO_INIT.NORMAL, FMOD_INIT.NORMAL)
var _fn = file_find_first("data/audio/*.bank", fa_none)
while _fn != ""
{
	fmod_studio_system_load_bank_file("data/audio/" + _fn, FMOD_STUDIO_LOAD_BANK.NORMAL)
    _fn = file_find_next()
}
file_find_close()