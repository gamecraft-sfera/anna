extends Area3D

func _ranouttatime():
	$ToOslowPal.visible = true
	$UserInterface/MANG0count.visible = false
	$UserInterface/MANG0count2.visible = false
	$UserInterface/Label.visible = false
	$UserInterface/Label2.visible = false


func _on_body_entered(area):
	if area.is_in_group("character"):
		var timer := ($UserInterface/BatteryCount/Timer as Timer)
		var timeleft = timer.time_left
		timeleft -= 20
		timer.stop()
		timer.wait_time = timeleft
		timer.start()
		if timeleft <= 20 :
			_ranouttatime()
