extends SceneTree
# Headless check for Crisp Kit Free Theme. Run from the project folder:
#   godot --headless --path . --script res://tests/test_addon.gd
# Loads both Theme resources, checks every item the build wrote, every StyleBox texture and 9-slice margin,
# every PNG in the addon, then opens the demo scene and uses its controls.

const ADDON := "res://addons/crisp_kit_free/"
const THEMES := ["crisp_kit_free.tres", "crisp_kit_free_2x.tres"]
const DEMO := "demo/kit_free_demo.tscn"
const TEXTURES := 114
# [type, kind, name] for every item the theme sets (kind: styles, icons, colors, constants, font_sizes).
const ITEMS := [
	["Button", "styles", "normal"],
	["Button", "styles", "hover"],
	["Button", "styles", "pressed"],
	["Button", "styles", "hover_pressed"],
	["Button", "styles", "disabled"],
	["Button", "styles", "focus"],
	["Button", "colors", "font_color"],
	["Button", "colors", "font_hover_color"],
	["Button", "colors", "font_pressed_color"],
	["Button", "colors", "font_focus_color"],
	["Button", "colors", "font_hover_pressed_color"],
	["Button", "colors", "icon_normal_color"],
	["Button", "colors", "icon_hover_color"],
	["Button", "colors", "icon_pressed_color"],
	["Button", "colors", "icon_focus_color"],
	["Button", "colors", "icon_hover_pressed_color"],
	["Button", "colors", "font_disabled_color"],
	["Button", "colors", "icon_disabled_color"],
	["Button", "font_sizes", "font_size"],
	["Button", "constants", "h_separation"],
	["OptionButton", "constants", "modulate_arrow"],
	["OptionButton", "constants", "arrow_margin"],
	["ButtonRound", "styles", "normal"],
	["ButtonRound", "styles", "hover"],
	["ButtonRound", "styles", "pressed"],
	["ButtonRound", "styles", "hover_pressed"],
	["ButtonRound", "styles", "disabled"],
	["ButtonRound", "styles", "focus"],
	["ButtonRound", "colors", "font_color"],
	["ButtonRound", "colors", "font_hover_color"],
	["ButtonRound", "colors", "font_pressed_color"],
	["ButtonRound", "colors", "font_focus_color"],
	["ButtonRound", "colors", "font_hover_pressed_color"],
	["ButtonRound", "colors", "icon_normal_color"],
	["ButtonRound", "colors", "icon_hover_color"],
	["ButtonRound", "colors", "icon_pressed_color"],
	["ButtonRound", "colors", "icon_focus_color"],
	["ButtonRound", "colors", "icon_hover_pressed_color"],
	["ButtonRound", "colors", "font_disabled_color"],
	["ButtonRound", "colors", "icon_disabled_color"],
	["ButtonRound", "font_sizes", "font_size"],
	["ButtonRound", "constants", "h_separation"],
	["ButtonFlat", "styles", "normal"],
	["ButtonFlat", "styles", "hover"],
	["ButtonFlat", "styles", "pressed"],
	["ButtonFlat", "styles", "hover_pressed"],
	["ButtonFlat", "styles", "disabled"],
	["ButtonFlat", "styles", "focus"],
	["ButtonFlat", "colors", "font_color"],
	["ButtonFlat", "colors", "font_hover_color"],
	["ButtonFlat", "colors", "font_pressed_color"],
	["ButtonFlat", "colors", "font_focus_color"],
	["ButtonFlat", "colors", "font_hover_pressed_color"],
	["ButtonFlat", "colors", "icon_normal_color"],
	["ButtonFlat", "colors", "icon_hover_color"],
	["ButtonFlat", "colors", "icon_pressed_color"],
	["ButtonFlat", "colors", "icon_focus_color"],
	["ButtonFlat", "colors", "icon_hover_pressed_color"],
	["ButtonFlat", "colors", "font_disabled_color"],
	["ButtonFlat", "colors", "icon_disabled_color"],
	["ButtonFlat", "font_sizes", "font_size"],
	["ButtonFlat", "constants", "h_separation"],
	["LevelTile", "styles", "normal"],
	["LevelTile", "styles", "hover"],
	["LevelTile", "styles", "pressed"],
	["LevelTile", "styles", "hover_pressed"],
	["LevelTile", "styles", "disabled"],
	["LevelTile", "styles", "focus"],
	["LevelTile", "colors", "font_color"],
	["LevelTile", "colors", "font_hover_color"],
	["LevelTile", "colors", "font_pressed_color"],
	["LevelTile", "colors", "font_focus_color"],
	["LevelTile", "colors", "font_hover_pressed_color"],
	["LevelTile", "colors", "icon_normal_color"],
	["LevelTile", "colors", "icon_hover_color"],
	["LevelTile", "colors", "icon_pressed_color"],
	["LevelTile", "colors", "icon_focus_color"],
	["LevelTile", "colors", "icon_hover_pressed_color"],
	["LevelTile", "colors", "font_disabled_color"],
	["LevelTile", "colors", "icon_disabled_color"],
	["LevelTile", "font_sizes", "font_size"],
	["LevelTile", "constants", "h_separation"],
	["LevelTile", "colors", "font_disabled_color"],
	["CheckBox", "styles", "normal"],
	["CheckBox", "styles", "hover"],
	["CheckBox", "styles", "pressed"],
	["CheckBox", "styles", "hover_pressed"],
	["CheckBox", "styles", "disabled"],
	["CheckBox", "colors", "font_color"],
	["CheckBox", "colors", "font_hover_color"],
	["CheckBox", "colors", "font_pressed_color"],
	["CheckBox", "colors", "font_focus_color"],
	["CheckBox", "colors", "font_hover_pressed_color"],
	["CheckBox", "colors", "font_disabled_color"],
	["CheckBox", "constants", "h_separation"],
	["CheckBox", "font_sizes", "font_size"],
	["CheckBox", "styles", "focus"],
	["CheckButton", "styles", "normal"],
	["CheckButton", "styles", "hover"],
	["CheckButton", "styles", "pressed"],
	["CheckButton", "styles", "hover_pressed"],
	["CheckButton", "styles", "disabled"],
	["CheckButton", "colors", "font_color"],
	["CheckButton", "colors", "font_hover_color"],
	["CheckButton", "colors", "font_pressed_color"],
	["CheckButton", "colors", "font_focus_color"],
	["CheckButton", "colors", "font_hover_pressed_color"],
	["CheckButton", "colors", "font_disabled_color"],
	["CheckButton", "constants", "h_separation"],
	["CheckButton", "font_sizes", "font_size"],
	["CheckButton", "styles", "focus"],
	["CheckBox", "icons", "checked"],
	["CheckBox", "icons", "unchecked"],
	["CheckBox", "icons", "checked_disabled"],
	["CheckBox", "icons", "unchecked_disabled"],
	["CheckButton", "icons", "checked"],
	["CheckButton", "icons", "unchecked"],
	["CheckButton", "icons", "checked_disabled"],
	["CheckButton", "icons", "unchecked_disabled"],
	["CheckButton", "icons", "checked_mirrored"],
	["CheckButton", "icons", "unchecked_mirrored"],
	["CheckButton", "icons", "checked_disabled_mirrored"],
	["CheckButton", "icons", "unchecked_disabled_mirrored"],
	["Label", "colors", "font_color"],
	["Label", "font_sizes", "font_size"],
	["LabelMuted", "colors", "font_color"],
	["LabelMuted", "font_sizes", "font_size"],
	["LabelTitle", "colors", "font_color"],
	["LabelTitle", "colors", "font_shadow_color"],
	["LabelTitle", "constants", "shadow_offset_x"],
	["LabelTitle", "constants", "shadow_offset_y"],
	["LabelTitle", "font_sizes", "font_size"],
	["LabelOnBackground", "colors", "font_color"],
	["Panel", "styles", "panel"],
	["PanelContainer", "styles", "panel"],
	["PanelInset", "styles", "panel"],
	["WindowPanel", "styles", "panel"],
	["Ribbon", "styles", "panel"],
	["ResourcePill", "styles", "panel"],
	["TooltipBox", "styles", "panel"],
	["Badge", "styles", "panel"],
	["ProgressBar", "styles", "background"],
	["ProgressBar", "styles", "fill"],
	["ProgressBar", "colors", "font_color"],
	["ProgressBar", "font_sizes", "font_size"],
	["HSlider", "styles", "slider"],
	["HSlider", "styles", "grabber_area"],
	["HSlider", "styles", "grabber_area_highlight"],
	["HSlider", "icons", "grabber"],
	["HSlider", "icons", "grabber_highlight"],
	["HSlider", "icons", "grabber_disabled"],
	["LineEdit", "styles", "normal"],
	["LineEdit", "styles", "focus"],
	["LineEdit", "styles", "read_only"],
	["LineEdit", "colors", "font_color"],
	["LineEdit", "colors", "font_placeholder_color"],
	["LineEdit", "colors", "caret_color"],
	["LineEdit", "colors", "selection_color"],
	["LineEdit", "font_sizes", "font_size"],
	["TextEdit", "styles", "normal"],
	["TextEdit", "styles", "focus"],
	["TextEdit", "styles", "read_only"],
	["TextEdit", "colors", "font_color"],
	["TextEdit", "colors", "font_placeholder_color"],
	["TextEdit", "colors", "caret_color"],
	["TextEdit", "colors", "selection_color"],
	["TextEdit", "font_sizes", "font_size"],
	["LineEdit", "colors", "font_uneditable_color"],
	["TextEdit", "colors", "font_readonly_color"],
	["TooltipPanel", "styles", "panel"],
	["TooltipLabel", "colors", "font_color"],
	["TooltipLabel", "font_sizes", "font_size"],
]
const VARIATIONS := [
	["ButtonRound", "Button"],
	["ButtonFlat", "Button"],
	["LevelTile", "Button"],
	["LabelMuted", "Label"],
	["LabelTitle", "Label"],
	["LabelOnBackground", "Label"],
	["PanelInset", "PanelContainer"],
	["WindowPanel", "PanelContainer"],
	["Ribbon", "PanelContainer"],
	["ResourcePill", "PanelContainer"],
	["TooltipBox", "PanelContainer"],
	["Badge", "PanelContainer"],
]

var _bad: Array[String] = []


func _check(ok: bool, what: String) -> void:
	if not ok:
		_bad.append(what)


func _has(theme: Theme, type: String, kind: String, item: String) -> bool:
	match kind:
		"styles":
			return theme.has_stylebox(item, type)
		"icons":
			return theme.has_icon(item, type)
		"colors":
			return theme.has_color(item, type)
		"constants":
			return theme.has_constant(item, type)
		"font_sizes":
			return theme.has_font_size(item, type)
	return false


func _count_pngs(path: String) -> int:
	var count := 0
	for dir_name in DirAccess.get_directories_at(path):
		count += _count_pngs(path.path_join(dir_name))
	for file_name in DirAccess.get_files_at(path):
		if file_name.ends_with(".png"):
			var texture := load(path.path_join(file_name)) as Texture2D
			_check(texture != null and texture.get_width() > 0, path.path_join(file_name) + ": did not load")
			count += 1
	return count


func _initialize() -> void:
	var boxes := 0
	var icons := 0
	var items := 0
	for index in THEMES.size():
		var file: String = THEMES[index]
		var scale := index + 1
		var theme := load(ADDON + file) as Theme
		_check(theme != null, file + ": did not load as a Theme")
		if theme == null:
			continue
		_check(theme.default_font != null and theme.default_font_size > 0, file + ": default font")
		for entry: Array in ITEMS:
			if _has(theme, entry[0], entry[1], entry[2]):
				items += 1
			else:
				_bad.append("%s: missing %s/%s/%s" % [file, entry[0], entry[1], entry[2]])
		for variation: Array in VARIATIONS:
			_check(theme.get_type_variation_base(variation[0]) == StringName(variation[1]), "%s: %s should be a variation of %s" % [file, variation[0], variation[1]])
		for type in theme.get_stylebox_type_list():
			for item in theme.get_stylebox_list(type):
				var box := theme.get_stylebox(item, type)
				_check(box != null, "%s: %s/%s is null" % [file, type, item])
				var textured := box as StyleBoxTexture
				if textured == null:
					continue
				boxes += 1
				var texture := textured.texture
				_check(texture != null, "%s: %s/%s has no texture" % [file, type, item])
				if texture == null:
					continue
				_check(("/%dx/" % scale) in texture.resource_path, "%s: %s/%s uses %s" % [file, type, item, texture.resource_path])
				var across := textured.get_texture_margin(SIDE_LEFT) + textured.get_texture_margin(SIDE_RIGHT)
				var down := textured.get_texture_margin(SIDE_TOP) + textured.get_texture_margin(SIDE_BOTTOM)
				_check(across <= texture.get_width() and down <= texture.get_height(), "%s: %s/%s 9-slice margins are larger than the texture" % [file, type, item])
		for type in theme.get_icon_type_list():
			for item in theme.get_icon_list(type):
				_check(theme.get_icon(item, type) != null, "%s: icon %s/%s is null" % [file, type, item])
				icons += 1

	var pngs := _count_pngs(ADDON + "textures")
	_check(pngs == TEXTURES, "expected %d PNGs, found %d" % [TEXTURES, pngs])

	# The demo scene: every Control gets laid out with the theme; then use the widgets.
	var demo: Control = (load(ADDON + DEMO) as PackedScene).instantiate()
	root.add_child(demo)
	for frame_index in 3:
		await process_frame
	_check(demo.theme != null and demo.theme.resource_path == ADDON + THEMES[0], "demo should use the 1x theme")
	var controls := demo.find_children("*", "Control", true, false)
	var empty_rects := 0
	for control: Control in controls:
		if control is TextureRect and (control as TextureRect).texture == null:
			empty_rects += 1
	_check(empty_rects == 0, "%d TextureRects without a texture" % empty_rects)
	var used := 0
	for control: Control in controls:
		if control is Range and not (control is ScrollBar):
			(control as Range).value = (control as Range).max_value * 0.25
			used += 1
		elif control is BaseButton and not (control as BaseButton).disabled:
			var button := control as BaseButton
			if button.toggle_mode:
				button.button_pressed = not button.button_pressed
			button.pressed.emit()
			used += 1
		elif control is LineEdit:
			(control as LineEdit).text = "Test"
			used += 1
	for frame_index in 3:
		await process_frame
	_check(demo.has_method("self_check"), "demo has no self_check()")
	if demo.has_method("self_check"):
		var problem: String = demo.self_check()
		_check(problem.is_empty(), "demo self_check: " + problem)

	print("RESULT themes=%d theme_items_checked=%d texture_styleboxes=%d theme_icons=%d pngs_loaded=%d demo_controls=%d demo_controls_used=%d bad=%s" % [
		THEMES.size(), items, boxes, icons, pngs, controls.size(), used, str(_bad)])
	quit(0 if _bad.is_empty() else 1)
