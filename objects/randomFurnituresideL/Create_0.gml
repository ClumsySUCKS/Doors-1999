canpresse = true
haskey = false
furniture = [drawerS, drawerS, drawerS]
if irandom(0) == 0
{
result = irandom(2)
sprite_index = furniture[result]
image_speed = 0
}

if sprite_index == drawerS
{
	drawerspawn1 = choose(nothing,nothing,nothing,nothing,nothing,nothing,nothing,nothing,fivecoin,fivecoin,fivecoin,fivecoin,fivecoin,fivecoin,fivecoin,fiftecoin,fiftecoin,fiftecoin,fiftecoin,fiftecoin)
drawerspawn2 = choose(nothing,nothing,nothing,nothing,nothing,nothing,nothing,nothing,fivecoin,fivecoin,fivecoin,fivecoin,fivecoin,fivecoin,fivecoin,fiftecoin,fiftecoin,fiftecoin,fiftecoin,fiftecoin)
drawerspawn3 = choose(nothing,nothing,nothing,nothing,nothing,nothing,nothing,nothing,fivecoin,fivecoin,fivecoin,fivecoin,fivecoin,fivecoin,fivecoin,fiftecoin,fiftecoin,fiftecoin,fiftecoin,fiftecoin)

canCount = 0
canRun = false
if sprite_index == drawerS
{mask_index = drawercollision
	canRun = true
}
	
}
open_step = function (_my = false) {
	canpresse = false
    if image_index < 3
       {image_index = image_index + 1}
	  if variable_instance_exists(id,"haskey") && haskey && image_index == keystep {
			instance_create_layer(x + 3,bbox_top,"dark",obj_key)}
    canCount = canCount + 1
	if image_index == 1
       {instance_create_layer(x + 8, y + 2, "Drawer", drawerspawn1, { 
		   _my : _my})}
       else if image_index == 2
          {instance_create_layer(x + 8, y - 1, "Drawer", drawerspawn2, {
			  _my : _my})}
          else if image_index == 3
             {instance_create_layer(x + 8, y - 8, "Drawer", drawerspawn3, {
				 _my : _my})}
     alarm[0] = 30}