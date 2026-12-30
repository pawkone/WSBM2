escapeactiveold = global.escapeActive
cameraShakeArray = []
state = "normal"
xOffset = 0
camera = 
{
    target: obj_player,
    x: 0,
    y: 0,
    zoom: 1,
    width: 960,
    height: 540
}
secretzoom = 1
event_perform(ev_other, ev_room_start)