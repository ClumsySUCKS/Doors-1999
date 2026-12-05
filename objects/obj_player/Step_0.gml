get_controls(isHost,isLocal) 
if stoolpotential {closetstool = instance_nearest(x,y,obj_reception_stool_top_U)}
if isLocal && keyboard_check_pressed(ord("E")) && instance_exists(obj_key) && point_distance(x,y,obj_key.x,obj_key.y) < 25 {
		if !array_contains(playeritems,"key") {array_push(playeritems, "key") show_debug_message(playeritems)}}
if (stoolpotential && !hasPressed) {
   
    var playerhopsprites = [spr_chara_noob_hop, spr_chara_av_hop]
    
    if (interactKey > 0 && instance_exists(closetstool) && point_distance(closetstool.x, closetstool.y, x, y) < 20) {
        hasPressed = true
        inCutscene = true
        global.canMove = false
        

        x = closetstool.x + 8
        y = closetstool.y
        

        sprite_index = playerhopsprites[lobbyMemberID]
        image_index = 0
        image_speed = 1
    }
}
if (inCutscene && hasPressed) && !count {
    var playerhopsprites = [spr_chara_noob_hop, spr_chara_av_hop]
    
    if (sprite_index == playerhopsprites[lobbyMemberID] && image_index >= 6) {
        
        var playersitsprites = [spr_chara_noob_stool_sit, spr_chara_av_stool_sit]
        
        if (instance_exists(closetstool)) {
            closetstool.sprite_index = playersitsprites[lobbyMemberID]
							if count == false && closetstool.sprite_index == spr_chara_noob_stool_sit {count = true alarm[2] = 1200}
        }
        
        image_alpha = 0
    }
}

if isLocal || isHost {
    paddle_movement()
	if (isLocal && !isHost) {
		if point_distance(x,y,tx,ty) > 24 {
			getdrag = true}
		if getdrag == true {
		var newx = lerp(x,tx,0.05)
		var newy = lerp(y,ty,0.05)
	if !place_meeting(newx,y,collidewith) {x = newx}
	if !place_meeting(x,newy,collidewith) {y = newy}}
	if floor(point_distance(x,y,tx,ty)) <= 10 {getdrag = false}}} else {
	var _s = pos_buffer_sample(pos_buffer, current_time - 150)
	if (!is_undefined(_s)) {
		x = _s.x
		y = _s.y}
}

if (!inCutscene) {
    if (xInput != 0 || yInput != 0) {
        image_speed = 1
        if (xInput > 0)      {self.sprite_index = global.playerrightsprites[lobbyMemberID] facing = "R"}
        else if (xInput < 0) {self.sprite_index = global.playerleftsprites[lobbyMemberID] facing = "L"}
        else if (yInput > 0) {self.sprite_index = global.playerdownsprites[lobbyMemberID] facing = "D"}
        else if (yInput < 0) {self.sprite_index = global.playerupsprites[lobbyMemberID] facing = "U"}
        
        if (walk_timer < 23) {
            walk_timer = walk_timer + 1
        } else {
            if (sa == false) {
                walk_timer = 0
                audio_play_sound_at(walk1,x,y,0,32,100,1,false,6,0.4)
                sa = true
            }
            if (sa == true) {
                walk_timer = 0
                audio_play_sound_at(walk1,x,y,0,32,100,1,false,6,0.4)
                sa = false
            }
        }
    } else {
        self.image_speed = 0
        self.image_index = 1
    }
}


if isLocal {
    audio_listener_position(x, y, 0)
    audio_listener_orientation(0, 0, 1, 0, -1, 0)
}
	