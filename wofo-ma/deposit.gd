extends Area3D

func deposit():
	if Global.mango >=6:
		victory()
	else:
		loss()

func victory():
	$UserInterface/Victorious.visible = true

func loss():
	$UserInterface/Victorious.visible = true
