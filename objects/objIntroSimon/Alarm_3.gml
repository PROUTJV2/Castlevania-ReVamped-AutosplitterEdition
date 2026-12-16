/// @description begin the game
instance_activate_all()
if !global.boss_rush{
	room_goto(entFrontGate)
	livesplit_controller.ls_send("startorsplit")
}
else
	room_goto(bosBossRush0)
instance_create(x,y,objFadeInShutter)