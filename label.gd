extends Label

var slider : HSlider
var message : String

func _ready() -> void:
	slider = get_parent()
	message = "{message}: {value}"
	change_text()	

func _on_custom_slider_value_changed(value: float) -> void:
	change_text()

func change_text():
	text = message.format({"message": slider.message, "value": slider.value})
