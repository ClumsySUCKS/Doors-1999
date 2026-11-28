function part_sprite(_part,_variant,_dire){
var _text = "spr_part_" + _part + "_" + string(_variant) + "_" + _dire
var _sprite = asset_get_index(_text)
return _sprite
}

function give_tint(_slot) {
	switch _slot {
		case "legL": return "skin" break
		case "legR": return "skin" break
		case "hip_acc": return "cloth" break
		case "chest": return "skin" break
		case "armL": return "skin" break
		case "armR": return "skin" break
		case "mouth": return "skin" break
		case "face_acc": return "cloth" break
		case "head_acc": return "cloth" break}}
function skincol_give(_index) {
	return global.skin_pal[_index]}
function clothcol_give(_index) {
	return global.cloth_pal[_index]}
function outcol_give(_index) {
	return global.out_pal[_index]}
function isaac(_limb) {
    switch _limb {
        case "hip_acc":
        return true break
        case "face_acc":
        return true break
        case "head_acc":
        return true break
		case "eyesL":
		return true break
		case "eyesR":
		return true break
		case "mouth":
		return true break
        default: return false}}
function drawspriteplayer(_outfit,_facing,_x,_y,_frame,_walking = false) {
	var _order = global.partorder[$ _facing]
var getPosOut = outcol_give(_outfit.outline)
shader_set(sh_playercolours)
shader_set_uniform_f(global.charaline,colour_get_red(getPosOut) / 255,colour_get_green(getPosOut) / 255,colour_get_blue(getPosOut) / 255)
shader_set_uniform_f(global.charatint,1,1,1)
shader_set_uniform_f(global.charasilo,1)
for (var _j = 0; _j < array_length(_order); _j++) {
	var _s = part_sprite(_order[_j],_outfit[$ _order[_j]],_facing)
	if _s != -1 {
		var _sf = _frame
		var _pj = array_get_index(global.limbnames,_order[_j])
		var _ox = _outfit.offx[_pj]
		var _oy = _outfit.offy[_pj]
		if _order[_j] == "head_acc" && !_walking {_sf = floor(current_time * 0.006) mod sprite_get_number(_s)}
			draw_sprite(_s,_sf,_x + _ox - 1,_y + _oy)
			draw_sprite(_s,_sf,_x + 1 + _ox,_y + _oy)
			draw_sprite(_s,_sf,_x + _ox,_y + _oy - 1)
			draw_sprite(_s,_sf,_x + _ox,_y + 1 + _oy)}}
shader_set_uniform_f(global.charasilo,0)
for (var _i = 0; _i < array_length(_order); _i++) {
	var _sprite = part_sprite(_order[_i],_outfit[$ _order[_i]],_facing)
	if _sprite != -1 {
	var getNameS = array_get_index(global.limbnames, _order[_i])
	var getPosSkin = _outfit.skin[getNameS]
	var getPosCloth = _outfit.cloth[getNameS]
	var getOffX = _outfit.offx[getNameS]
	var getOffY= _outfit.offy[getNameS]
	var giveSkin = skincol_give(getPosSkin)
	var giveCloth = clothcol_give(getPosCloth)
	shader_set_uniform_f(global.charaskin,colour_get_red(giveSkin) / 255,colour_get_green(giveSkin) / 255,colour_get_blue(giveSkin) / 255)
	shader_set_uniform_f(global.characloth,colour_get_red(giveCloth) / 255,colour_get_green(giveCloth) / 255,colour_get_blue(giveCloth) / 255)
	var _f = _frame
	if _order[_i] == "head_acc" && !_walking {_f = floor(current_time * 0.006) mod sprite_get_number(_sprite)}
	draw_sprite(_sprite,_f,_x + getOffX,_y + getOffY)}}
shader_reset()}
function drawspriteplayerbig(_outfit,_facing,_x,_y,_frame,_walking = true) {
	var _order = global.partorder[$ _facing]
var getPosOut = outcol_give(_outfit.outline)
shader_set(sh_playercolours)
shader_set_uniform_f(global.charaline,colour_get_red(getPosOut) / 255,colour_get_green(getPosOut) / 255,colour_get_blue(getPosOut) / 255)
shader_set_uniform_f(global.charatint,1,1,1)
shader_set_uniform_f(global.charasilo,1)
for (var _j = 0; _j < array_length(_order); _j++) {
	var _s = part_sprite(_order[_j],_outfit[$ _order[_j]],_facing)
	if _s != -1 {
		var _sf = _frame
		var _pj = array_get_index(global.limbnames,_order[_j])
		var _ox = _outfit.offx[_pj] * 9
		var _oy = _outfit.offy[_pj] * 9	
		if _order[_j] == "head_acc" && !_walking {_sf = floor(current_time * 0.006) mod sprite_get_number(_s)}
		draw_sprite_ext(_s,_sf,_x + _ox - 9,_y + _oy,9,9,0,c_white,1)
		draw_sprite_ext(_s,_sf,_x + _ox + 9,_y + _oy,9,9,0,c_white,1)
		draw_sprite_ext(_s,_sf,_x + _ox,_y + _oy - 9,9,9,0,c_white,1)
		draw_sprite_ext(_s,_sf,_x + _ox,_y + _oy + 9,9,9,0,c_white,1)}}
shader_set_uniform_f(global.charasilo,0)
for (var _i = 0; _i < array_length(_order); _i++) {
	var _sprite = part_sprite(_order[_i],_outfit[$ _order[_i]],_facing)	
	if _sprite != -1 {
	var getNameS = array_get_index(global.limbnames, _order[_i])
	var getPosSkin = _outfit.skin[getNameS]
	var getPosCloth = _outfit.cloth[getNameS]
	var getOffX = _outfit.offx[getNameS]
	var getOffY= _outfit.offy[getNameS]
	var giveSkin = skincol_give(getPosSkin)
	var giveCloth = clothcol_give(getPosCloth)
	shader_set_uniform_f(global.charaskin,colour_get_red(giveSkin) / 255,colour_get_green(giveSkin) / 255,colour_get_blue(giveSkin) / 255)
	shader_set_uniform_f(global.characloth,colour_get_red(giveCloth) / 255,colour_get_green(giveCloth) / 255,colour_get_blue(giveCloth) / 255)
	var _f = _frame
	if _order[_i] == "head_acc" && !_walking {_f = floor(current_time * 0.006) mod sprite_get_number(_sprite)}
	draw_sprite_ext(_sprite,_f, _x + getOffX * 9,_y + getOffY * 9,9,9,0,c_white,1)}}
shader_reset()}
function outfit_write(_b, _outfit) {
	for (var _i = 0; _i < array_length(global.limbnames); _i++) {
		buffer_write(_b,buffer_s8,_outfit[$ global.limbnames[_i]])
		buffer_write(_b,buffer_s8,_outfit.skin[_i])
		buffer_write(_b,buffer_s8,_outfit.cloth[_i])
		buffer_write(_b,buffer_s8,_outfit.offx[_i])
		buffer_write(_b,buffer_s8,_outfit.offy[_i])}
	buffer_write(_b,buffer_s8,_outfit.outline)}
function outfit_read(_b) {
	var _outfit = {skin:array_create(12,0),cloth:array_create(12,0),offx:array_create(12,0),offy:array_create(12,0),outline:0}
	for (var _u = 0; _u < array_length(global.limbnames); _u++) {
	_outfit[$ global.limbnames[_u]] = buffer_read(_b, buffer_s8)
	_outfit.skin[_u] = buffer_read(_b,buffer_s8)
	_outfit.cloth[_u] = buffer_read(_b,buffer_s8)
	_outfit.offx[_u] = buffer_read(_b,buffer_s8)
	_outfit.offy[_u] = buffer_read(_b,buffer_s8)}
	_outfit.outline = buffer_read(_b,buffer_s8)
	return _outfit}
function apply_outfit(_id,_outfit) {
		global.playerout[? _id] = _outfit
	with obj_player {if steamID == _id {
		outfit = _outfit
		}}}
function host_relay_outfit(_sender, _outfit) {
	var _b = buffer_create(70,buffer_grow,1)
	buffer_write(_b,buffer_u8,NETWORK_PACKETS.OUTFIT)
	buffer_write(_b,buffer_u64,_sender)
	outfit_write(_b, _outfit)
	for (var _i = 0; _i < array_length(obj_Server.playerList); _i++) {
		if (obj_Server.playerList[_i].steamID != obj_Server.steamID && obj_Server.playerList[_i].steamID != _sender) {
	net_packet_send(obj_Server.playerList[_i].steamID,_b)}}
	buffer_delete(_b)}
function host_send_outfits_to(pid) {
	for (var _i = 0; _i < array_length(obj_Server.playerList); _i++) {
	if obj_Server.playerList[_i].steamID != pid && obj_Server.playerList[_i].character != undefined && instance_exists(obj_Server.playerList[_i].character) {
		var _b = buffer_create(70,buffer_grow,1)
		buffer_write(_b,buffer_u8,NETWORK_PACKETS.OUTFIT)
		buffer_write(_b,buffer_u64,obj_Server.playerList[_i].steamID)
		outfit_write(_b,obj_Server.playerList[_i].character.outfit)
		net_packet_send(pid,_b)
		buffer_delete(_b)}}}
		
		