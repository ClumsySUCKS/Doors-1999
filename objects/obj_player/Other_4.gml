if isLocal {
	var _pos = get_arrive_pos(lobbyMemberID)
	x = _pos.x
	y = _pos.y
	tx = _pos.x
	ty = _pos.y
	getdrag = false
	pos_buffer = [{x:x, y:y, t:current_time}]
	camera_set_view_target(view_camera[0], id)
	respawn_other_players()}
	alarm[0] = 100
	instance_create_layer(0,0,"trans",obj_dark)
if layer_exists("Player") {
pdepth = layer_get_depth("Player")}  
if layer_exists("col") {
collidewith = [layer_tilemap_get_id("col"), randomFurniture, randomFurnituresideR, randomFurnituresideL,obj_windowR,obj_hotelplant,obj_reception_stool_bottom,obj_reception_stool_top_U,obj_windowL,obj_inviswall,obj_wall,obj_wall_wall,obj_wall_middle]}