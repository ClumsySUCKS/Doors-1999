global.guiw = display_get_gui_width() at_window = false 	hor = keyboard_check(ord("D")) - keyboard_check(ord("A"));
ver = keyboard_check(ord("S")) - keyboard_check(ord("W")); key = undefined  
global.guiw = display_get_gui_width() lightsubin = 0 i = false	
global.guih = display_get_gui_height()  isCrouched = false playeritems = []
if layer_exists("col") {
collidewith = [layer_tilemap_get_id("col"), randomFurniture, randomFurnituresideR, randomFurnituresideL,obj_windowR,obj_hotelplant,obj_reception_stool_bottom,obj_reception_stool_top_U,obj_windowL,obj_inviswall,obj_wall,obj_wall_wall,obj_wall_middle]}
move_speed = 1 trueplayer = id inCutscene = false hasPressed = false count = 0
sprite_index = global.playerupstandsprites[lobbyMemberID]
if layer_exists("Player") {
pdepth = layer_get_depth("Player")} 
canTeleport = false  stoolpotential = false closetpotentialD = false closetpotentialL = false closetpotentialR = false
exityes = false hasPressed = false
global.isHiding = false    inCutscene = false
global.rushSpawn = false
global.amSpawn = false
global.canMove = true
global.canInteract = true
walk_timer = 0
ka = false 
sa = false 
localSteamID = net_my_id()
lobbyHost = net_host_id()
isHost = net_is_host()
isLocal = (localSteamID == steamID) 
persistent = isLocal
if isLocal {camera_set_view_target(view_camera[0],id)}
if !instance_exists(doorcontroller) {
	instance_create_depth(0,0,-10,doorcontroller)}
init_controls()
if room == rm_reception {stoolpotential = true}
if instance_exists(randomFurniture) {closetpotentialD = true}
if instance_exists(randomFurnituresideL) {closetpotentialL = true}
if instance_exists(randomFurnituresideR) {closetpotentialR = true}
if (is_undefined(lobbyMemberID)) {lobbyMemberID = 0
self.sprite_index = global.playerupstandsprites[lobbyMemberID]}
tx = x
ty = y
facing = "D"
getdrag = false
pos_buffer = [{x:x, y:y, t:current_time}]
outfit = variable_clone(global.defcreate)
if !isLocal {
	if ds_map_exists(global.playerout, steamID) {
		outfit = variable_clone(global.playerout[? steamID])}}
var getName = array_get_index(global.limbnames,"chest")
var getPosSkin = outfit.skin[getName]
skincol_give(getPosSkin)

