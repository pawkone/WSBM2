global.saveFile = ""

state = "files"

tv_static = 40

mousemoved = false

mouse_xspd = 0
mouse_yspd = 0
mouse_xfake = 480
mouse_yfake = 400

light_final = random_range(-0.01,0.01)+0.225
light_timer = 1

hand_grab = -4
hand_hover = 0
hand_x = mouse_xfake-150
hand_y = mouse_yfake
hand_x_old = hand_x
hand_y_old = hand_y

fadestage = -1
fadestate = ""

file = 0
file_txt = ""
file_select = 0
file_selectnew = 0

function menunew_item(ind = 0,typ = "none") constructor
{
	xdraw = 0
	ydraw = 0
	x = 0
	y = 0
	vsp = 0
	index = ind
	type = typ
}

items = []
var _t


_t = new menunew_item(3,"drawer")
_t.xdraw = 300
array_push(items, _t)

_t = new menunew_item(16,"disc")
_t.link = 0
array_push(items, _t)