















if sprite_index == drawerF
{if instance_exists(obj_player)
    {if point_distance(x, y, obj_player.x, obj_player.y) < 25
        {if canpresse == true
            {if canCount >= 3
                {canpresse = false
                    alarm[0] = 5
                    exit}
			open_step(true)
			send_drawer_open(x,y)}}}}
if sprite_index == closetF
{if canpresse == true
    {canpresse = false
        if obj_player.x > x && obj_player.x < x + 20
        {global.lastx = obj_player.x 
            global.lasty = obj_player.y
            global.bid = id
            global.isHiding = true
            global.canMove = false
            instance_create_layer(x, y, "dark", draw_hide)
            sprite_index = closetFanim
            image_speed = 1
            alarm[1] = 25  
            alarm[0] = 200}}}
