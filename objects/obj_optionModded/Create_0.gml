persistent = false

depth = obj_handlerPause.depth - 2
bgpos = 0

isSelect = true
isSelectLrp = isSelect

mainSelect = 0
mainSelectLrp = mainSelect
mainText = [
	"Main",
	"Oldies",
	"Lap",
	"Custom Music",
	"M2 Credits"
]

select = 0
options = array_create(array_length(mainText), [])

array_push(options[0], ["betterwaybackyard", "modded_betterwaybackyard"])
array_push(options[0], ["spammabletaunt", "modded_spammabletaunt"])