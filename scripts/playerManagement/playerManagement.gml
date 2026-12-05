function grab_spawn_point(_player) {
	var _spawnPoint  = instance_find(obj_SpawnPoint, _player)
	if _spawnPoint == noone return {x:0,y:0}
	return {x:_spawnPoint.x, y:_spawnPoint.y}
}

function send_player_input(_input,_lobby_host){
	var _xInput = (_input.rightKey - _input.leftKey)
	var _yInput = (_input.downKey - _input.upKey)
	var _interactKey = _input.interactKey
	var _b = buffer_create(5, buffer_fixed, 1)
	buffer_write(_b, buffer_u8, NETWORK_PACKETS.CLIENT_PLAYER_INPUT)
	buffer_write(_b, buffer_s8, _xInput)
	buffer_write(_b, buffer_s8, _yInput)
	buffer_write(_b, buffer_u8, _interactKey)
	buffer_write(_b, buffer_u8, global.doorcount)
	net_packet_send(_lobby_host, _b)
	buffer_delete(_b)
}

function receive_player_input(_b, _steam_id=-1){
	var _from_client = (_steam_id != -1)
	if _steam_id == -1 then _steam_id = buffer_read(_b, buffer_u64)
	var _xInput = buffer_read(_b, buffer_s8)
	var _yInput = buffer_read(_b, buffer_s8)
	var _interactKey = buffer_read(_b, buffer_u8)
	var _doorcount = buffer_read(_b, buffer_u8)
	if _from_client {if global.doorcount != _doorcount {return undefined}}
	var _player = find_player_by_steam_id(_steam_id)
	if _player == noone {return}
	_player.xInput = _xInput
	_player.yInput = _yInput
	_player.interactKey = _interactKey
	
	return {steamID: _steam_id, xInput: _xInput, yInput: _yInput, interactKey: _interactKey}
}

function find_player_by_steam_id(_steam_id){
	for (var _i = 0; _i < array_length(playerList); _i++){
		var _player = playerList[_i].character
		if _player == undefined continue
		if !instance_exists(_player) {
			playerList[_i].character = undefined continue}
		if _player.steamID == _steam_id return _player
		
	}
	return noone}

function send_player_positions() {
	for (var _i = 0; _i < array_length(playerList); _i++){	
		var _player = playerList[_i]
		if _player.character == undefined then continue
		if _player.steamID == undefined then continue
		var _spritename = sprite_get_name(_player.character.sprite_index)
		var _b = buffer_create(20, buffer_grow, 1)
		buffer_write(_b, buffer_u8, NETWORK_PACKETS.PLAYER_POSITION)
		buffer_write(_b, buffer_u64, _player.steamID)
		buffer_write(_b, buffer_u16, _player.character.x)
		buffer_write(_b, buffer_u16, _player.character.y)
		buffer_write(_b, buffer_string, _spritename)
		buffer_write(_b, buffer_s16, _player.character.image_index)
		for (var _k = 0; _k < array_length(playerList); _k++){
			if (playerList[_k].steamID != obj_Server.steamID) {
				net_packet_send(playerList[_k].steamID, _b)}}
		buffer_delete(_b)}}

function update_player_position(_b) {
	var _steam_id = buffer_read(_b, buffer_u64)
	var _x = buffer_read(_b, buffer_u16)
	var _y = buffer_read(_b, buffer_u16)
	var _spritename = buffer_read(_b, buffer_string)
	var _image_index = buffer_read(_b, buffer_s16)
	var _realName = asset_get_index(_spritename)
	

	
	for (var _i = 0; _i < array_length(playerList); _i++){
		if (_steam_id == playerList[_i].steamID) {
			if playerList[_i].character = undefined then continue
			playerList[_i].character.tx = _x	
			playerList[_i].character.ty = _y
			pos_buffer_push(playerList[_i].character,_x,_y)
			if (_steam_id != steamID) {
			if (_realName != -1) {
				playerList[_i].character.sprite_index = _realName}
			playerList[_i].character.image_index = _image_index
		}
	}}}