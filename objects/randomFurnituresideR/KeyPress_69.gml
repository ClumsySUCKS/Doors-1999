if sprite_index == drawerSR
{if instance_exists(obj_player)
    {if point_distance(x, y, obj_player.x, obj_player.y) < 25
        {if canpresse == true
            {if canCount >= 3
                {canpresse = false
                    alarm[0] = 5
                    exit}
			open_step(true)
			send_drawer_open(x,y)}}}}