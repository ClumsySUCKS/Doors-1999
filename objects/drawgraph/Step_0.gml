if count >= 50
{if trans != 1
	{trans = 1}}
textr = irandom(30)
texty = irandom(30)
eyer = irandom(5)
eyey = irandom(5)
if go == 4 or go == 4.1{
if characters < message_length
{characters += increase
message_draw = string_copy(choosetext,1,characters)}}

if go == 5 or go == 5.1{
	ra = ra + 0.8}
	if global.rushKill == 1 or global.rushKill == 2
{if global.rushKill == 1
	{
		alarm[0] = 60	
	}
	if go == 4 or go == 4.1
{count = count + 1}
	if count >= 100 {go = go + 1}
	if go == 4 {audio_play_sound(snd_rushsoundt,5,true,20) go = go + 0.1}
		if count >= 100 {go = go + 1}}
		
		if go == 5 or go == 5.1
		{if count >= 150 {go = go + 1}
count = count + 1}
hudop = 0
hudnum = 0
with obj_player {if isLocal{if instance_exists(get_forward_door()) && instance_exists(doorstart) {
	var doorc = get_forward_door()
	var yesforward = point_distance(x,y,doorc.x,doorc.y) < point_distance(x,y,doorstart.x,doorstart.y)
	if yesforward == true {drawgraph.hudnum = global.doorcount + 1
		var dist = point_distance(x,y,doorc.x,doorc.y)
		} else {drawgraph.hudnum = global.doorcount
			var dist = point_distance(x,y,doorstart.x,doorstart.y)}
			drawgraph.hudop = clamp(1 - (dist - 30) / (90 - 30),0,1)}}}
alpha = lerp(alpha,hudop,0.1)