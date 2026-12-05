show_debug_message("room " + room_get_name(room) + " door " + string(global.doorcount) + " players " + string(instance_number(obj_player)))
with (obj_player) {show_debug_message("  steamID " + string(steamID) + " local " + string(isLocal) + " persistent " + string(persistent))}
if room != rm_reception && variable_global_exists("room_seed") {
	random_set_seed(global.room_seed + global.doorcount + 1000)
	var _sets = [collisonhotelts,collisonhotelts_b,collisonhotelts_y,collisonhotelts_r]
	var _doorsets = [spr_door_side,spr_doorb_side,spr_doory_side,spr_doorr_side]
	var _pick = irandom(3)
	if layer_exists("col") {
		var _layers = ["col","AbovePlayer","Extracol"]
		for (var _i = 0; _i < array_length(_layers); _i++) {
		if layer_exists(_layers[_i]) {
		tilemap_tileset(layer_tilemap_get_id(_layers[_i]), _sets[_pick])}}
		if room == rm_locked1 {var _drawers = []
		with randomFurniture {if sprite_index == drawerF {array_push(_drawers,id)}}
		with randomFurnituresideL {if sprite_index == drawerS {array_push(_drawers,id)}}
		with randomFurnituresideR {if sprite_index == drawerSR {array_push(_drawers,id)}}
		if array_length(_drawers) > 0 {
		var chosen = _drawers[irandom(array_length(_drawers) - 1)]
		var _step = 1 + irandom(2)
		with chosen {haskey = true keystep = _step}}}}}



if (ds_map_find_value(new_rooms, room) == undefined) 
{
    ds_map_add(new_rooms, room, true)
	randomTimeRush = irandom(60)
	if aambush == 1
	if global.amSpawn == false
	{if  global.rushSpawn == false
		{{
		instance_create_layer(doorstart.x,doorstart.y - 30,"dark",ambushO)
		canR = true
	}}}
} 




	if rrush == 0
	if canR == false
	if global.amSpawn == false
	{{if global.rushSpawn == false
		{{
		instance_create_layer(doorstart.x,doorstart.y - 30,"Player",rushO)
	}}}}
	
	
start_door_active_at = current_time + 7000
gathered_forward = false
gathered_backward = false
if net_is_host() {gather_time = -1; ds_map_clear(door_gather_state)}


