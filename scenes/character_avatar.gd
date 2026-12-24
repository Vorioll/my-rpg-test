extends Node2D
class_name CharacterAvatar

# декларируем части аватара с существующими частями. Относительно CharacterAvatar/
@onready var body_color = $Character/BodyColor
@onready var body_outline = $Character/BodyOutline
@onready var hair_front = $Character/HairFront
@onready var hair_back = $Character/HairBack
@onready var eyebrows = $Character/Face/Eyebrows
@onready var eyes_white = $Character/Face/EyesWhite
@onready var eyes_iris = $Character/Face/EyesIris
@onready var mouth = $Character/Face/Mouth
@onready var headwear = $Character/Clothes/Headwear
@onready var top = $Character/Clothes/Top
@onready var bottom = $Character/Clothes/Bottom
@onready var under_top = $Character/Clothes/UnderTop
@onready var under_bottom = $Character/Clothes/UnderBottom
@onready var legwear = $Character/Clothes/Legwear
@onready var shoes = $Character/Clothes/Shoes

# Текущие отображаемые имена для каждой категории (чтобы обновлять при смене пола)
var current_headwear = "Без"
var current_top = "Без"
var current_bottom = "Без"
var current_under_top = "Без"
var current_under_bottom = "Без"
var current_legwear = "Без"
var current_shoes = "Без"
var current_hair_front = "Без"
var current_hair_back = "Без"
var current_eyes = "Обычные"

# В начале класса, после текущих отображаемых имён
var current_headwear_item: ItemData = null
var current_top_item: ItemData = null
var current_bottom_item: ItemData = null
var current_under_top_item: ItemData = null
var current_under_bottom_item: ItemData = null
var current_legwear_item: ItemData = null
var current_shoes_item: ItemData = null

func _ready():
	if not Global.character_data:
		Global.character_data = CharacterData.new()
		Global.character_data.appearance["Пол"] = "Женский"
	apply_data(Global.character_data)
	# Если глаза не были установлены (нет ключа в appearance), ставим "Обычные"
	if not Global.character_data.appearance.has("eyes"):
		set_eyes("Обычные")
	# Устанавливаем цвета по умолчанию (если они не заданы)
	set_eyes_color(Color.WHITE)
	set_headwear_color(Color.WHITE)
	set_top_color(Color.WHITE)
	set_bottom_color(Color.WHITE)
	set_under_top_color(Color.WHITE)
	set_under_bottom_color(Color.WHITE)
	set_shoes_color(Color.WHITE)
	set_legwear_color(Color.WHITE)
	set_hair_front_color(Color.WHITE)
	set_hair_back_color(Color.WHITE)

func apply_data(data: CharacterData):
	# Применяем данные
	if data.appearance.has("body"):
		set_body(data.appearance["body"])
	if data.appearance.has("eyes"):
		set_eyes(data.appearance["eyes"])
	if data.appearance.has("hair_front"):
		set_hair_front(data.appearance["hair_front"])
	if data.appearance.has("hair_back"):
		set_hair_back(data.appearance["hair_back"])
	if data.appearance.has("headwear"):
		set_headwear(data.appearance["headwear"])
	if data.appearance.has("top"):
		set_top(data.appearance["top"])
	if data.appearance.has("bottom"):
		set_bottom(data.appearance["bottom"])
	if data.appearance.has("under_top"):
		set_under_top(data.appearance["under_top"])
	if data.appearance.has("under_bottom"):
		set_under_bottom(data.appearance["under_bottom"])
	if data.appearance.has("legwear"):
		set_legwear(data.appearance["legwear"])
	if data.appearance.has("shoes"):
		set_shoes(data.appearance["shoes"])
	
	# Применяем цвета
	if data.appearance.has("headwear_color"):
		set_headwear_color(Global.color_map[data.appearance["headwear_color"]])
	if data.appearance.has("top_color"):
		set_top_color(Global.color_map[data.appearance["top_color"]])
	if data.appearance.has("bottom_color"):
		set_bottom_color(Global.color_map[data.appearance["bottom_color"]])
	if data.appearance.has("under_top_color"):
		set_under_top_color(Global.color_map[data.appearance["under_top_color"]])
	if data.appearance.has("under_bottom_color"):
		set_under_bottom_color(Global.color_map[data.appearance["under_bottom_color"]])
	if data.appearance.has("shoes_color"):
		set_shoes_color(Global.color_map[data.appearance["shoes_color"]])
	if data.appearance.has("legwear_color"):
		set_legwear_color(Global.color_map[data.appearance["legwear_color"]])
	if data.appearance.has("eyes_color"):
		set_eyes_color(Global.color_map[data.appearance["eyes_color"]])
	if data.appearance.has("hair_color"):
		set_hair_front_color(Global.color_map[data.appearance["hair_color"]])
		set_hair_back_color(Global.color_map[data.appearance["hair_color"]])

func set_sex(display_name: String):
	if not Global.character_data:
		Global.character_data = CharacterData.new()
	Global.character_data.appearance["body"] = display_name
	set_body(display_name)
	refresh_all_clothes()

# --- Методы для одежды ---
func set_headwear(display_name: String):
	current_headwear = display_name
	_set_item(display_name, headwear, Global.headwear_display_to_file, "headwear")

func set_top(display_name: String): # ВНИМАНИЕ!!! НОВЫЙ СЛОВАРЬ!!!! top_items
	current_top = display_name
	_set_item(display_name, top, Global.top_items, "top")

func set_bottom(display_name: String): # ВНИМАНИЕ!!! НОВЫЙ СЛОВАРЬ!!!! bottom_items
	current_bottom = display_name
	_set_item(display_name, bottom, Global.bottom_items, "bottom")

func set_under_top(display_name: String):
	current_under_top = display_name
	_set_item(display_name, under_top, Global.under_top_display_to_file, "under_top")

func set_under_bottom(display_name: String): # ВНИМАНИЕ!!! НОВЫЙ СЛОВАРЬ!!!! under_bottom_items
	current_under_bottom = display_name
	_set_item(display_name, under_bottom, Global.under_bottom_items, "under_bottom")

func set_shoes(display_name: String): # ВНИМАНИЕ!!! НОВЫЙ СЛОВАРЬ!!!! shoes_items
	current_shoes = display_name
	_set_item(display_name, shoes, Global.shoes_items, "shoes")

func set_legwear(display_name: String):
	current_legwear = display_name
	_set_item(display_name, legwear, Global.legwear_display_to_file, "legwear")

# --- Вспомогательные функции ---
func get_sex_folder() -> String:
	var folder = "female"
	if Global.character_data and Global.character_data.appearance.has("body"):
		var sex_display = Global.character_data.appearance["body"]
		folder = Global.sex_display_to_file.get(sex_display, "female")
	return folder

# Вспомогательная функция для загрузки спрайта с учётом пола
func _load_texture_with_sex_suffix(file_name: String, folder_path: String) -> Texture2D:
	var folder = get_sex_folder()
	var path = "res://sprites/characters/clothes/%s/%s_%s.png" % [folder_path, file_name, folder]
	var tex = load(path)
	if not tex:
		path = "res://sprites/characters/clothes/%s/%s.png" % [folder_path, file_name]
		tex = load(path)
	return tex

# Основная функция для установки любого предмета одежды
func _set_item(display_name: String, node: Sprite2D, dict: Dictionary, category: String):
	# Если выбрано "Без" — скрываем узел и выходим
	if display_name == "Без":
		node.visible = false
		return
	
	var item = dict.get(display_name, null)
	# Сохраняем ссылку на предмет, нужно чтобы ниже проверить возможна ли покраска предмета
	match category:
		"headwear": current_headwear_item = item
		"top": current_top_item = item
		"bottom": current_bottom_item = item
		"under_top": current_under_top_item = item
		"under_bottom": current_under_bottom_item = item
		"legwear": current_legwear_item = item
		"shoes": current_shoes_item = item
	var file_name = "none"
	if item and item is ItemData:
		print("✅ Используется ItemData для: ", category)
		file_name = item.file_name
	else:
		print("⚠️ Используется старый словарь для: ", category)
		var fallback_dict = _get_fallback_dict(category)
		if fallback_dict:
			file_name = fallback_dict.get(display_name, "none")
		else:
			file_name = "none"
	
	# Если file_name == "none" (например, если в словаре нет такого ключа) — тоже скрываем
	if file_name == "none":
		node.visible = false
		return
	
	var tex = _load_texture_with_sex_suffix(file_name, category)
	if tex:
		node.texture = tex
		node.visible = true
	else:
	# Если текстура не найдена — скрываем (снимаем одежду)
		node.visible = false
		node.texture = null
		print("Одежда '%s' снята (нет спрайта для пола)." % display_name)

func _get_fallback_dict(category: String) -> Dictionary:
	match category:
		"headwear": return Global.headwear_display_to_file
		"top": return Global.top_display_to_file
		"bottom": return Global.bottom_display_to_file
		"under_top": return Global.under_top_display_to_file
		"under_bottom": return Global.under_bottom_display_to_file
		"legwear": return Global.legwear_display_to_file
		"shoes": return Global.shoes_display_to_file
		_: return {}

func _set_simple_item(display_name: String, node: Sprite2D, dict: Dictionary, folder_path: String):
	if display_name == "Без":
		node.visible = false
		return
	
	var file_name = dict.get(display_name, "none")
	if file_name == "none":
		node.visible = false
		return
	
	var path = "res://sprites/characters/%s/%s.png" % [folder_path, file_name]
	var tex = load(path)
	if tex:
		node.texture = tex
		node.visible = true
	else:
		node.visible = false
		node.texture = null
		print("Текстура не найдена: ", path)

# --- Методы для волос и глаз ---
func set_hair_front(display_name: String):
	current_hair_front = display_name
	_set_simple_item(display_name, hair_front, Global.hair_front_display_to_file, "hair_front")

func set_hair_back(display_name: String):
	current_hair_back = display_name
	_set_simple_item(display_name, hair_back, Global.hair_back_display_to_file, "hair_back")

func _set_texture(node: Sprite2D, path: String):
	var texture = load(path)
	if texture:
		node.texture = texture
		node.visible = true
	else:
		node.visible = false
		node.texture = null
		print("Текстура не найдена: ", path)

func set_eyes(display_name: String):
	current_eyes = display_name
	if display_name == "Без":
		eyes_white.visible = false
		eyes_iris.visible = false
		return
	var file_name = Global.eyes_display_to_file.get(display_name, "default")
	_set_texture(eyes_white, "res://sprites/face/eyes_white/%s.png" % file_name)
	_set_texture(eyes_iris, "res://sprites/face/eyes_iris/%s.png" % file_name)

func set_body(display_name: String):
	var folder = Global.sex_display_to_file.get(display_name, "female")
	var path_color = "res://sprites/characters/body_parts/%s/base_body_color2.png" % folder
	var path_outline = "res://sprites/characters/body_parts/%s/base_body_outline2.png" % folder
	var tex_color = load(path_color)
	var tex_outline = load(path_outline)
	if tex_color and tex_outline:
		body_color.texture = tex_color
		body_outline.texture = tex_outline
	else:
		print("Текстура тела не найдена: ", path_color, " или ", path_outline)

# Обновление всей одежды при смене пола
func refresh_all_clothes():
	_set_item(current_headwear, headwear, Global.headwear_display_to_file, "headwear")
	_set_item(current_top, top, Global.top_items, "top") # ВНИМАНИЕ! НОВЫЙ СЛОВАРЬ! top_items
	_set_item(current_bottom, bottom, Global.bottom_items, "bottom") # ВНИМАНИЕ! НОВЫЙ СЛОВАРЬ! bottom_items
	_set_item(current_under_top, under_top, Global.under_top_display_to_file, "under_top")
	_set_item(current_under_bottom, under_bottom, Global.under_bottom_items, "under_bottom") # ВНИМАНИЕ! НОВЫЙ СЛОВАРЬ! under_bottom_items
	_set_item(current_legwear, legwear, Global.legwear_display_to_file, "legwear")
	_set_item(current_shoes, shoes, Global.shoes_items, "shoes") # ВНИМАНИЕ! НОВЫЙ СЛОВАРЬ! shoes_items

# --- Методы для изменения цвета ---
func set_headwear_color(color: Color): headwear.modulate = color
func set_top_color(color: Color): top.modulate = color
func set_bottom_color(color: Color): bottom.modulate = color
func set_under_top_color(color: Color): under_top.modulate = color
func set_under_bottom_color(color: Color): under_bottom.modulate = color
func set_shoes_color(color: Color): shoes.modulate = color
func set_legwear_color(color: Color): legwear.modulate = color
func set_hair_front_color(color: Color): hair_front.modulate = color
func set_hair_back_color(color: Color): hair_back.modulate = color
func set_eyes_color(color: Color): eyes_iris.modulate = color
