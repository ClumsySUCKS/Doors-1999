/// @description Initialize Discord.

#macro DISCORD_APP_ID "1527554737262694481"

ready = false;

alarm[0] = room_speed * 5;

if (!np_initdiscord(DISCORD_APP_ID, true, 0))
{
	show_error("NekoPresence init fail.", false);
}
if instance_number(objNekoPresenceDemo) > 1 {instance_destroy()}