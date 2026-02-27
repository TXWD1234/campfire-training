

ysp += 0.25
xsp = 0

if place_meeting(x, y+1, oGround) // if touched ground
{
	ysp = 0
	if keyboard_check(vk_up)
	{
		ysp = -5
	}	
}

if keyboard_check(vk_left)
{
	image_xscale = -1
	xsp = -2.5
}

if keyboard_check(vk_right)
{
	image_xscale = 1
	xsp = 2.5
}


move_and_collide(xsp, ysp, oGround)

if place_meeting(x, y, oFlag)
{
	if room == Room1_4 {
		room_goto(0)
	}else{
		room_goto_next()	
	}
}

if place_meeting(x, y, oSpike)
{
	room_restart()
}

if keyboard_check(vk_control) {
	bool_skipStageOne = 1
}
if keyboard_check(vk_alt) {
	bool_skipStageTwo = 1
}
if keyboard_check(vk_shift) {
	bool_skipStageThree = 1
}
if keyboard_check(vk_space) {
	bool_skipStageFour = 1
}
if (bool_skipStageOne == 1 && bool_skipStageTwo == 1 && bool_skipStageThree == 1 && bool_skipStageFour == 1 && skipCounter < 0) {
	bool_skipStageOne = 0
	bool_skipStageTwo = 0
	bool_skipStageThree = 0
	bool_skipStageFour = 0
	skipCounter = 100
	room_goto_next()
}
skipCounter--
