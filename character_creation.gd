extends Node2D

@onready var name_input = $LineEdit
@onready var avatar = $AvatarPreview  # экземпляр CharacterAvatar

# CheckButton для черт персонажа
@onready var strength_check = $CheckButton_Strength
@onready var thief_check = $CheckButton_Thief
@onready var diplomacy_check = $CheckButton_Diplomacy
@onready var paranoic_check = $CheckButton_Paranoic

# OptionButton для внешности персонажа
@onready var hair_front_option = $OptionButton_HairFront
@onready var hair_back_option = $OptionButton_HairBack
@onready var height = $OptionButton_Height
@onready var sex_option = $OptionButton_Sex
@onready var eyes_option = $OptionButton_Eyes

# OptionButton для одежды
@onready var headwear_option = $OptionButton_Headwear
@onready var top_option = $OptionButton_Top
@onready var bottom_option = $OptionButton_Bottom
@onready var under_top_option = $OptionButton_UnderTop
@onready var under_bottom_option = $OptionButton_UnderBottom
@onready var shoes_option = $OptionButton_Shoes
@onready var legwear_option = $OptionButton_Legwear

# OptionButton для цвета
@onready var headwear_color_option = $OptionButton_HeadwearColor
@onready var top_color_option = $OptionButton_TopColor
@onready var bottom_color_option = $OptionButton_BottomColor
@onready var under_top_color_option = $OptionButton_UnderTopColor
@onready var under_bottom_color_option = $OptionButton_UnderBottomColor
@onready var shoes_color_option = $OptionButton_ShoesColor
@onready var legwear_color_option = $OptionButton_LegwearColor
@onready var hair_color_option = $OptionButton_HairColor
@onready var eyes_color_option = $OptionButton_EyesColor

# Словарь для сохранения цвета после выбора предмета с can_colorize == false, {"top_color": "Красный", ...}
var previous_colors = {}

# Кнопка создания
@onready var create_button = $CreateButton

# Кнопки сохранения и загрузки внешности
@onready var save_button: Button = $SaveButton
@onready var save_name: LineEdit = $SaveName
@onready var load_button: OptionButton = $LoadButton
@onready var execute_load_button: Button = $ExecuteLoadButton

var character = CharacterData.new()

func _ready():
	populate_options()
	# Устанавливаем начальные значения только для тех параметров, которые не будут перезаписаны
	avatar.set_sex("Женский")
	# Остальные параметры установятся через apply_data, если данные есть,
	# но для первого запуска у нас данные пустые, поэтому они останутся "Без" и т.д.
	# Однако нам нужно, чтобы при первом запуске аватар отображался с телом и без одежды.
	# apply_data в аватаре уже вызовет set_* для всех категорий с текущими значениями current_*,
	# которые по умолчанию "Без". Так что дополнительно вызывать set_top("Без") не нужно.
	# Аватар сам установит всё через apply_data.
	# Но для цвета нужно выставить белый, т.к. они не сохраняются в appearance.
	avatar.set_eyes_color(Color.WHITE)
	avatar.set_headwear_color(Color.WHITE)
	avatar.set_top_color(Color.WHITE)
	avatar.set_bottom_color(Color.WHITE)
	avatar.set_under_top_color(Color.WHITE)
	avatar.set_under_bottom_color(Color.WHITE)
	avatar.set_shoes_color(Color.WHITE)
	avatar.set_legwear_color(Color.WHITE)
	avatar.set_hair_front_color(Color.WHITE)
	avatar.set_hair_back_color(Color.WHITE)
	_refresh_load_slots()

func populate_options(): # Очистить опции OptionButton и вставить из словарей Global.gd
	sex_option.clear() # Опции для пола персонажа
	for display_name in Global.sex_display_to_file.keys():
		sex_option.add_item(display_name)
	
	eyes_option.clear() # Опции для глаз
	for display_name in Global.eyes_display_to_file.keys():
		eyes_option.add_item(display_name)
	
	headwear_option.clear() # Опции для головного убора
	for display_name in Global.headwear_display_to_file.keys():
		headwear_option.add_item(display_name)
	
	top_option.clear() # Опции для одежды-верха
	for display_name in Global.top_display_to_file.keys():
		top_option.add_item(display_name)
	
	bottom_option.clear() # Опции для одежды-низа
	for display_name in Global.bottom_display_to_file.keys():
		bottom_option.add_item(display_name)
	
	under_top_option.clear() # Опции для нижней одежды-верха
	for display_name in Global.under_top_display_to_file.keys():
		under_top_option.add_item(display_name)
	
	under_bottom_option.clear() # Опции для нижней одежды-низа
	for display_name in Global.under_bottom_display_to_file.keys():
		under_bottom_option.add_item(display_name)
	
	shoes_option.clear() # Опции для обуви
	for display_name in Global.shoes_display_to_file.keys():
		shoes_option.add_item(display_name)
	
	legwear_option.clear() # Опции для носков
	for display_name in Global.legwear_display_to_file.keys():
		legwear_option.add_item(display_name)
	
	hair_front_option.clear() # Опции для переднего слоя волос
	for display_name in Global.hair_front_display_to_file.keys():
		hair_front_option.add_item(display_name)
	
	hair_back_option.clear() # Опции для заднего слоя волос
	for display_name in Global.hair_back_display_to_file.keys():
		hair_back_option.add_item(display_name)
	
	# Для цвета можно заполнить из ключей color_map
	headwear_color_option.clear() # Опции для цвета головного убора
	for color_name in Global.color_map.keys():
		headwear_color_option.add_item(color_name)
	
	top_color_option.clear() # Опции для цвета одежды-верха
	for color_name in Global.color_map.keys():
		top_color_option.add_item(color_name)
	
	bottom_color_option.clear() # Опции для цвета одежды-низа
	for color_name in Global.color_map.keys():
		bottom_color_option.add_item(color_name)
	
	under_top_color_option.clear() # Опции для цвета нижней одежды-верха
	for color_name in Global.color_map.keys():
		under_top_color_option.add_item(color_name)
	
	under_bottom_color_option.clear() # Опции для цвета нижней одежды-низа
	for color_name in Global.color_map.keys():
		under_bottom_color_option.add_item(color_name)
	
	shoes_color_option.clear() # Опции для цвета обуви
	for color_name in Global.color_map.keys():
		shoes_color_option.add_item(color_name)
	
	legwear_color_option.clear() # Опции для цвета носков
	for color_name in Global.color_map.keys():
		legwear_color_option.add_item(color_name)
	
	hair_color_option.clear() # Опции для цвета волос
	for color_name in Global.color_map.keys():
		hair_color_option.add_item(color_name)
	
	eyes_color_option.clear() # Опции для цвета глаз
	for color_name in Global.color_map.keys():
		eyes_color_option.add_item(color_name)

func update_color_option_state(category: String, display_name: String):
	var item = null
	var option_button: OptionButton = null
	var color_key = ""

	match category:
		"headwear":
			item = Global.headwear_items.get(display_name, null)
			option_button = headwear_color_option
			color_key = "headwear_color"
		"top":
			item = Global.top_items.get(display_name, null)
			option_button = top_color_option
			color_key = "top_color"
		"bottom":
			item = Global.bottom_items.get(display_name, null)
			option_button = bottom_color_option
			color_key = "bottom_color"
		"under_top":
			item = Global.under_top_items.get(display_name, null)
			option_button = under_top_color_option
			color_key = "under_top_color"
		"under_bottom":
			item = Global.under_bottom_items.get(display_name, null)
			option_button = under_bottom_color_option
			color_key = "under_bottom_color"
		"shoes":
			item = Global.shoes_items.get(display_name, null)
			option_button = shoes_color_option
			color_key = "shoes_color"
		"legwear":
			item = Global.legwear_items.get(display_name, null)
			option_button = legwear_color_option
			color_key = "legwear_color"

	if option_button:
		# Если выбрано "Без" — сбрасываем цвет на белый, но сохраняем предыдущий в previous_colors
		if display_name == "Без":
	# Сохраняем цвет только если он не белый
			var current_color = Global.character_data.appearance.get(color_key, "Белый")
			if current_color != "Белый":
				previous_colors[color_key] = current_color
			# Сбрасываем цвет на белый
			var white_color = Color.WHITE
			match category:
				"headwear": avatar.set_headwear_color(white_color)
				"top": avatar.set_top_color(white_color)
				"bottom": avatar.set_bottom_color(white_color)
				"under_top": avatar.set_under_top_color(white_color)
				"under_bottom": avatar.set_under_bottom_color(white_color)
				"shoes": avatar.set_shoes_color(white_color)
				"legwear": avatar.set_legwear_color(white_color)
			Global.character_data.appearance[color_key] = "Белый"
			# Выбираем "Белый" в OptionButton (без эмита)
			var white_index = -1
			for i in range(option_button.item_count):
				if option_button.get_item_text(i) == "Белый":
					white_index = i
					break
			if white_index != -1:
				option_button.select(white_index)
			return

		# Обычная логика для остальных предметов
		var can_colorize = true
		if item and item is ItemData:
			can_colorize = item.can_colorize
		option_button.disabled = not can_colorize

		if not can_colorize:
			# Сохраняем цвет только если он не белый
			var current_color = Global.character_data.appearance.get(color_key, "Белый")
			if current_color != "Белый":
				previous_colors[color_key] = current_color
			
			var white_color = Color.WHITE
			match category:
				"headwear": avatar.set_headwear_color(white_color)
				"top": avatar.set_top_color(white_color)
				"bottom": avatar.set_bottom_color(white_color)
				"under_top": avatar.set_under_top_color(white_color)
				"under_bottom": avatar.set_under_bottom_color(white_color)
				"shoes": avatar.set_shoes_color(white_color)
				"legwear": avatar.set_legwear_color(white_color)
			Global.character_data.appearance[color_key] = "Белый"
			
			var white_index = -1
			for i in range(option_button.item_count):
				if option_button.get_item_text(i) == "Белый":
					white_index = i
					break
			if white_index != -1:
				option_button.select(white_index)
			# НЕ вызываем emit_signal
		else:
			# Разрешённый предмет — восстанавливаем цвет из previous_colors
			var color_name = previous_colors.get(color_key)
			print("color_name: ", color_name)  # для отладки
			if not color_name:
				color_name = Global.character_data.appearance.get(color_key, "Белый")
			var color = Global.color_map.get(color_name, Color.WHITE)
			match category:
				"headwear": avatar.set_headwear_color(color)
				"top": avatar.set_top_color(color)
				"bottom": avatar.set_bottom_color(color)
				"under_top": avatar.set_under_top_color(color)
				"under_bottom": avatar.set_under_bottom_color(color)
				"shoes": avatar.set_shoes_color(color)
				"legwear": avatar.set_legwear_color(color)
			Global.character_data.appearance[color_key] = color_name
			# Синхронизируем выбор в OptionButton (без эмита)
			var idx = -1
			for i in range(option_button.item_count):
				if option_button.get_item_text(i) == color_name:
					idx = i
					break
			if idx != -1:
				option_button.select(idx)

# Обработчики выбора одежды (показывают изменение выбора на AvatarPreview)
func _on_headwear_option_item_selected(index: int): # Одежда головной убор
	var display_name = headwear_option.get_item_text(index)
	if is_loading:
		return
	avatar.set_headwear(display_name)
	update_color_option_state("headwear", display_name)

func _on_top_option_item_selected(index: int): # Одежда-верх
	var display_name = top_option.get_item_text(index)
	if is_loading:
		return
	avatar.set_top(display_name)
	update_color_option_state("top", display_name)

func _on_bottom_option_item_selected(index: int): # Одежда-низ
	var display_name = bottom_option.get_item_text(index)
	if is_loading:
		return
	avatar.set_bottom(display_name)
	update_color_option_state("bottom", display_name)

func _on_under_top_option_item_selected(index: int): # Одежда-нижний слой-верх
	var display_name = under_top_option.get_item_text(index)
	if is_loading:
		return
	avatar.set_under_top(display_name)
	update_color_option_state("under_top", display_name)

func _on_under_bottom_option_item_selected(index: int): # Одежда-нижний слой-низ
	var display_name = under_bottom_option.get_item_text(index)
	if is_loading:
		return
	avatar.set_under_bottom(display_name)
	update_color_option_state("under_bottom", display_name)

func _on_shoes_option_item_selected(index: int): # Обувь
	var display_name = shoes_option.get_item_text(index)
	if is_loading:
		return
	avatar.set_shoes(display_name)
	update_color_option_state("shoes", display_name)

func _on_legwear_option_item_selected(index: int): # Носки
	var display_name = legwear_option.get_item_text(index)
	if is_loading:
		return
	avatar.set_legwear(display_name)
	update_color_option_state("legwear", display_name)

# Обработчики выбора цвета
func _on_headwear_color_option_item_selected(index: int): # Цвет головного убора
	var color_name = headwear_color_option.get_item_text(index)
	var color = Global.color_map[color_name]
	if is_loading:
		return
	avatar.set_headwear_color(color)

func _on_top_color_option_item_selected(index: int): # Цвет одежды-верха
	var color_name = top_color_option.get_item_text(index) # Проверка блокировки can_colorize == false
	var color = Global.color_map[color_name]
	if is_loading:
		return
	avatar.set_top_color(color)
	# Сохраняем выбранный цвет
	if character:
		character.appearance["top_color"] = color_name
		previous_colors["top_color"] = color_name

func _on_bottom_color_option_item_selected(index: int): # Цвет одежды-низа
	var color_name = bottom_color_option.get_item_text(index)
	var color = Global.color_map[color_name]
	if is_loading:
		return
	avatar.set_bottom_color(color)

func _on_under_top_color_option_item_selected(index: int): # Цвет нижней одежды-верха
	var color_name = under_top_color_option.get_item_text(index)
	var color = Global.color_map[color_name]
	if is_loading:
		return
	avatar.set_under_top_color(color)

func _on_under_bottom_color_option_item_selected(index: int): # Цвет нижней одежды-низа
	var color_name = under_bottom_color_option.get_item_text(index)
	var color = Global.color_map[color_name]
	if is_loading:
		return
	avatar.set_under_bottom_color(color)

func _on_shoes_color_option_item_selected(index: int): # Цвет обуви
	var color_name = shoes_color_option.get_item_text(index)
	var color = Global.color_map[color_name]
	if is_loading:
		return
	avatar.set_shoes_color(color)

func _on_legwear_color_option_item_selected(index: int): # Цвет носков
	var color_name = legwear_color_option.get_item_text(index)
	var color = Global.color_map[color_name]
	if is_loading:
		return
	avatar.set_legwear_color(color)

func _on_hair_front_option_item_selected(index: int): # Передний слой волос, НЕ ЦВЕТ
	var display_name = hair_front_option.get_item_text(index)
	if is_loading:
		return
	avatar.set_hair_front(display_name)
	
func _on_hair_back_option_item_selected(index: int): # Задний слой волос, НЕ ЦВЕТ
	var display_name = hair_back_option.get_item_text(index)
	if is_loading:
		return
	avatar.set_hair_back(display_name)

func _on_hair_color_option_item_selected(index: int): # Цвет волос, все слои
	var color_name = hair_color_option.get_item_text(index)
	var color = Global.color_map[color_name]
	if is_loading:
		return
	avatar.set_hair_front_color(color)
	avatar.set_hair_back_color(color)

func _on_eyes_color_option_item_selected(index: int): # Цвет глаз, радужка
	var color_name = eyes_color_option.get_item_text(index)
	var color = Global.color_map[color_name]
	if is_loading:
		return
	avatar.set_eyes_color(color)

func _on_eyes_option_item_selected(index: int): # Стиль глаз, два слоя, НЕ ЦВЕТ
	var display_name = eyes_option.get_item_text(index)
	if is_loading:
		return
	avatar.set_eyes(display_name)  # один вызов вместо двух eyes_white и eyes_iris!

func _on_sex_option_item_selected(index: int): # Пол персонажа
	var display_name = sex_option.get_item_text(index)
	if is_loading:
		return
	avatar.set_sex(display_name)

# Кнопка "Создать"
# Сбор всех данных из UI в character. Общая для "Создать" и "Сохранить".
func _collect_ui_into_character() -> void:
	character.name = name_input.text
	character.traits = {
		"Силач": strength_check.button_pressed,
		"Вор": thief_check.button_pressed,
		"Дипломат": diplomacy_check.button_pressed,
		"Параноик": paranoic_check.button_pressed
	}
	character.appearance = {
		"hair_front": hair_front_option.get_item_text(hair_front_option.selected),
		"hair_back": hair_back_option.get_item_text(hair_back_option.selected),
		"hair_color": hair_color_option.get_item_text(hair_color_option.selected),
		"eyes_color": eyes_color_option.get_item_text(eyes_color_option.selected),
		"eyes": eyes_option.get_item_text(eyes_option.selected),
		"body": sex_option.get_item_text(sex_option.selected),
		"height": height.get_item_text(height.selected)
	}
	character.appearance["headwear"] = headwear_option.get_item_text(headwear_option.selected)
	character.appearance["top"] = top_option.get_item_text(top_option.selected)
	character.appearance["bottom"] = bottom_option.get_item_text(bottom_option.selected)
	character.appearance["under_top"] = under_top_option.get_item_text(under_top_option.selected)
	character.appearance["under_bottom"] = under_bottom_option.get_item_text(under_bottom_option.selected)
	character.appearance["shoes"] = shoes_option.get_item_text(shoes_option.selected)
	character.appearance["legwear"] = legwear_option.get_item_text(legwear_option.selected)
	character.appearance["headwear_color"] = headwear_color_option.get_item_text(headwear_color_option.selected)
	character.appearance["top_color"] = top_color_option.get_item_text(top_color_option.selected)
	character.appearance["bottom_color"] = bottom_color_option.get_item_text(bottom_color_option.selected)
	character.appearance["under_top_color"] = under_top_color_option.get_item_text(under_top_color_option.selected)
	character.appearance["under_bottom_color"] = under_bottom_color_option.get_item_text(under_bottom_color_option.selected)
	character.appearance["shoes_color"] = shoes_color_option.get_item_text(shoes_color_option.selected)
	character.appearance["legwear_color"] = legwear_color_option.get_item_text(legwear_color_option.selected)

func _refresh_load_slots() -> void:
	load_button.clear()
	var slots := Global.list_save_slots()
	if slots.is_empty():
		load_button.add_item("(нет сохранений)")
		load_button.disabled = true
		execute_load_button.disabled = true
		return
	load_button.disabled = false
	execute_load_button.disabled = false
	for s in slots:
		load_button.add_item(s)

func _on_refresh_button_pressed() -> void:
	_refresh_load_slots()

func _on_create_button_pressed() -> void:
	_collect_ui_into_character()
	Global.character_data = character
	get_tree().change_scene_to_file("res://scenes/CharacterAvatar.tscn")
	print("Создан персонаж ", character.name)
	print("Черты: ", character.traits)
	print("Внешность: ", character.appearance)


func _on_save_button_pressed() -> void:
	_collect_ui_into_character()
	var slot := _resolve_save_slot_name()
	if Global.save_character(character, slot):
		print("Сохранено: ", slot)
	else:
		push_error("Не удалось сохранить персонажа")


# Придумывает имя файла: из SaveName → из имени персонажа → из времени
func _resolve_save_slot_name() -> String:
	var raw := save_name.text.strip_edges()
	if raw.is_empty():
		raw = character.name.strip_edges()
	if raw.is_empty():
		raw = "character_%d" % Time.get_unix_time_from_system()
	return _sanitize_filename(raw)


# Заменяет символы, недопустимые в имени файла
func _sanitize_filename(s: String) -> String:
	for ch in ["/", "\\", ":", "*", "?", "\"", "<", ">", "|"]:
		s = s.replace(ch, "_")
	return s

var is_loading := false

# Находит в OptionButton строку с текстом и выбирает её.
func _select_in_option(option: OptionButton, text: String) -> void:
	if option == null:
		return
	for i in option.item_count:
		if option.get_item_text(i) == text:
			option.select(i)
			return
	push_warning("В %s не найдено: %s" % [option.name, text])

func _appearance_option_map() -> Dictionary:
	return {
		"hair_front": hair_front_option,
		"hair_back": hair_back_option,
		"hair_color": hair_color_option,
		"eyes_color": eyes_color_option,
		"eyes": eyes_option,
		"height": height,
		"body": sex_option,
		"headwear": headwear_option,
		"top": top_option,
		"bottom": bottom_option,
		"under_top": under_top_option,
		"under_bottom": under_bottom_option,
		"shoes": shoes_option,
		"legwear": legwear_option,
		"headwear_color": headwear_color_option,
		"top_color": top_color_option,
		"bottom_color": bottom_color_option,
		"under_top_color": under_top_color_option,
		"under_bottom_color": under_bottom_color_option,
		"shoes_color": shoes_color_option,
		"legwear_color": legwear_color_option,
	}

func _apply_character_to_ui(data: CharacterData) -> void:
	name_input.text = data.name

	# Черты — через set_pressed_no_signal, чтобы не дёргать сигналы
	strength_check.set_pressed_no_signal(data.traits.get("Силач", false))
	thief_check.set_pressed_no_signal(data.traits.get("Вор", false))
	diplomacy_check.set_pressed_no_signal(data.traits.get("Дипломат", false))
	paranoic_check.set_pressed_no_signal(data.traits.get("Параноик", false))

	# Внешность — циклом по словарю
	var map := _appearance_option_map()
	for key in map:
		var value: String = data.appearance.get(key, "")
		_select_in_option(map[key], value)

func _refresh_avatar_preview() -> void:
	# 1) Полное обновление визуала аватара
	avatar.apply_data(character)
	# 2) Обновить enabled/disabled у color-опций под загруженную одежду
	for category in ["headwear", "top", "bottom", "under_top", "under_bottom", "shoes", "legwear"]:
		update_color_option_state(category, character.appearance.get(category, ""))

func _on_execute_load_button_pressed() -> void:
	if load_button.disabled or load_button.item_count == 0:
		return
	var slot := load_button.get_item_text(load_button.selected)
	var data := Global.load_character(slot)
	if data == null:
		push_warning("Не удалось загрузить слот: %s" % slot)
		return

	is_loading = true
	character = data
	Global.character_data = data
	_apply_character_to_ui(data)
	is_loading = false

	# Обновить превью аватара
	_refresh_avatar_preview()

	print("Загружен персонаж: ", data.name, " из слота ", slot)
