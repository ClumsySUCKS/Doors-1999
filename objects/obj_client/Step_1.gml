/// @description Listening for activity as client

while(net_packet_receive()){
	
	var _sender = net_packet_get_sender_id();
	net_packet_get_data(inbuf);
	buffer_seek(inbuf, buffer_seek_start, 0);
	var _type = buffer_read(inbuf, buffer_u8);
	
	switch _type{
		case NETWORK_PACKETS.SYNC_PLAYERS:
			var _playerList = buffer_read(inbuf, buffer_string);
			_playerList = json_parse(_playerList)
			sync_players(_playerList)
			break
		case NETWORK_PACKETS.SPAWN_OTHER:
			var _layer = layer_get_id("Player");
			var _x = buffer_read(inbuf, buffer_u16)
			var _y = buffer_read(inbuf, buffer_u16)
			var _steamID = buffer_read(inbuf, buffer_u64)
			var _num = array_length(playerList)
			var _inst = instance_create_layer(_x,_y,_layer,obj_player,{
							steamName : net_peer_name(steamID),
							steamID : _steamID,
							lobbyMemberID : _num
							})
			array_push(playerList, {
				steamID	 : _steamID,
				steamName: net_peer_name(_steamID),
				character: _inst,
				lobbyMemberID : _num
			})
			break
			
		case NETWORK_PACKETS.SPAWN_SELF:
			var _layer = layer_get_id("Player");
			var _x = buffer_read(inbuf, buffer_u16)
			var _y = buffer_read(inbuf, buffer_u16)
			lobbyMemberID = buffer_read(inbuf, buffer_u16)
			global.room_seed = buffer_read(inbuf, buffer_u32)	
			var _inst = instance_create_layer(_x,_y,_layer,obj_player,{
							steamName	: steamName,
							steamID: steamID,
							lobbyMemberID: lobbyMemberID
						})
			with _inst {
				alarm[0] = 100
				instance_create_layer(0,0,"trans",obj_dark)}
			playerList[0].character = _inst
			playerList[0].lobbyMemberID = lobbyMemberID
			character = _inst
			if net_is_host() {
				host_relay_outfit(steamID,global.defcreate)}
			else {
			var _b = buffer_create(70, buffer_grow, 1)
			buffer_write(_b,buffer_u8,NETWORK_PACKETS.OUTFIT)
			buffer_write(_b,buffer_u64,steamID)
			outfit_write(_b,global.defcreate)
			net_packet_send(net_host_id(),_b)
			buffer_delete(_b)}
			break

		case NETWORK_PACKETS.SERVER_PLAYER_INPUT:
			receive_player_input(inbuf)
			break
			
		case NETWORK_PACKETS.PLAYER_POSITION:
			update_player_position(inbuf)
			break
		case NETWORK_PACKETS.MONOGRAM:
			if (instance_exists(obj_monogram)) {
				with (obj_monogram) {toggle_state()}
			}
			break
		case NETWORK_PACKETS.ROOM_CHANGE:
		var _new_index = buffer_read(inbuf, buffer_u16)
		var _going_forward = (_new_index > global.doorcount)
		enter_new_room(_new_index, _going_forward)
		break
		default:
			show_debug_message("Unknown packet received: "+string(_type))
			break
		case NETWORK_PACKETS.DOOR_GATHER:
		var _flag = buffer_read(inbuf, buffer_u8)
		if _flag == 255 {
			var _ms = buffer_read(inbuf, buffer_s32)
			var _fwd = buffer_read(inbuf, buffer_u8)
			set_gather_timer_display(_ms,_fwd)} break
		case NETWORK_PACKETS.OUTFIT:
		var _subject = buffer_read(inbuf, buffer_u64)
		var _outfit_in = outfit_read(inbuf)
		apply_outfit(_subject, _outfit_in)
			break
		case NETWORK_PACKETS.DRAWER_OPEN:
		var _x2 = buffer_read(inbuf,buffer_u16)
		var _y2 = buffer_read(inbuf,buffer_u16)
		with (randomFurniture) {if x == _x2 && y == _y2 {open_step()}}
		with (randomFurnituresideL) {if x == _x2 && y == _y2 {open_step()}}
		with (randomFurnituresideR) {if x == _x2 && y == _y2 {open_step()}}
		break
	}
}

