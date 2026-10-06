extends Control
## Crisp Kit Free demo: the themed controls in one screen. The slider drives the progress bar and
## the Play button adds coins; everything else is plain Godot controls styled by the Theme.

var coins := 1250

@onready var _slider: HSlider = %ProgressSlider
@onready var _progress: ProgressBar = %Progress
@onready var _coin_label: Label = %CoinLabel
@onready var _play: Button = %PlayButton


func _ready() -> void:
	_slider.value_changed.connect(_on_slider_changed)
	_play.pressed.connect(_on_play_pressed)
	_on_slider_changed(_slider.value)
	_coin_label.text = str(coins)


func _on_slider_changed(value: float) -> void:
	_progress.value = value


func _on_play_pressed() -> void:
	coins += 50
	_coin_label.text = str(coins)


## Used by tests/test_addon.gd: returns an empty string when the demo wiring works.
func self_check() -> String:
	if not is_equal_approx(_progress.value, _slider.value):
		return "progress bar does not follow the slider"
	if _coin_label.text != str(coins):
		return "coin label is out of date"
	return ""
