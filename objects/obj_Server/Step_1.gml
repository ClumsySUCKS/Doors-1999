while(net_packet_receive()){
	
	var _sender = net_packet_get_sender_id()
	net_packet_get_data(inbuf)
	buffer_seek(inbuf, buffer_seek_start, 0)
	var _type = buffer_read(inbuf, buffer_u8)
	
	switch _type{
		case NETWORK_PACKETS.CLIENT_PLAYER_INPUT:
			var _playerInput = receive_player_input(inbuf, _sender)
			send_player_input_to_clients(_playerInput)
			break
		case NETWORK_PACKETS.MONOGRAM:
			if (instance_exists(obj_monogram)) {
				with (obj_monogram) { toggle_state(); }
			}
			var _b = buffer_create(1, buffer_fixed, 1)
			buffer_write(_b, buffer_u8, NETWORK_PACKETS.MONOGRAM)
			for (var _i = 0; _i < array_length(playerList); _i++){
				if (playerList[_i].steamID != steamID && playerList[_i].steamID != _sender) {
					net_packet_send(playerList[_i].steamID, _b)
				}
			}
			buffer_delete(_b)
			break
		case NETWORK_PACKETS.DOOR_GATHER:
		var _forward = buffer_read(inbuf, buffer_u8)
		var _near = buffer_read(inbuf, buffer_u8)
		host_receive_gather(_sender, _forward, _near)
		break
		case NETWORK_PACKETS.OUTFIT:
		buffer_read(inbuf, buffer_u64)
		var _outfit_in = outfit_read(inbuf)
		apply_outfit(_sender, _outfit_in) 
		host_relay_outfit(_sender, _outfit_in)
		break
		default:
			show_debug_message("Unknown packet received: "+string(_type))
			break
		case NETWORK_PACKETS.DRAWER_OPEN:
		var _x = buffer_read(inbuf,buffer_u16)
		var _y = buffer_read(inbuf, buffer_u16)
		with (randomFurniture) {if x == _x && y == _y {open_step()}}
		with (randomFurnituresideL) {if x == _x && y == _y {open_step()}}
		with (randomFurnituresideR) {if x == _x && y == _y {open_step()}}
		for (var _i = 0; _i < array_length(obj_Server.playerList); _i++) {
			if obj_Server.playerList[_i].steamID != _sender && obj_Server.playerList[_i].steamID != obj_Server.steamID {
				var _c = buffer_create(5,buffer_grow,1)
				buffer_write(_c,buffer_u8,NETWORK_PACKETS.DRAWER_OPEN)
				buffer_write(_c,buffer_u16,_x)
				buffer_write(_c,buffer_u16,_y)
				net_packet_send(obj_Server.playerList[_i].steamID,_c)
				buffer_delete(_c)}}
			break
	}
	
}