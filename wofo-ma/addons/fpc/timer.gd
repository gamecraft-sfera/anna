extends Timer

@onready var label = $"."
@onready var timer = $"."


func _ready():
	timer.start()
	
func time_left_fail():
	var time_left = timer.time_left
	var minute = floor(time_left / 60)
	var second = int(time_left) % 60
	return [minute, second]
	
func _process(delta):
	$"..".text = "%02d:%02d" % time_left_fail()
	


func _on_timeout() -> void:
	$ToOslowPal.visible = true
	$UserInterface/MANG0count.visible = false
	$UserInterface/MANG0count2.visible = false
	$UserInterface/Label.visible = false
	$UserInterface/Label2.visible = false
