extends Node

var character_data: CharacterData = null

func get_item_by_file_name(category: String, file_name: String) -> ItemData:
	var path = "res://items/clothes/%s/%s.tres" % [category, file_name]
	return load(path) if ResourceLoader.exists(path) else null

const SAVES_DIR := "user://saves"

func save_character(data: CharacterData, slot_name: String) -> bool:
	DirAccess.make_dir_recursive_absolute(SAVES_DIR)
	var path := "%s/%s.tres" % [SAVES_DIR, slot_name]
	var err := ResourceSaver.save(data, path)
	if err != OK:
		push_error("Не удалось сохранить: %s" % err)
		return false
	return true

func load_character(slot_name: String) -> CharacterData:
	var path := "%s/%s.tres" % [SAVES_DIR, slot_name]
	if not ResourceLoader.exists(path):
		return null
	return ResourceLoader.load(path, "", ResourceLoader.CACHE_MODE_IGNORE) as CharacterData

func list_save_slots() -> PackedStringArray:
	if not DirAccess.dir_exists_absolute(SAVES_DIR):
		return PackedStringArray()
	var files := DirAccess.get_files_at(SAVES_DIR)
	var names := PackedStringArray()
	for f in files:
		if f.ends_with(".tres"):
			names.append(f.get_basename())
	return names

# Словари для сопоставления отображаемого имени (русского) → имя файла (английское)
var sex_display_to_file = {
	"Женский": "female",
	"Мужской": "male",
	"Никакой": "neither",
}
var headwear_display_to_file = {
	"Без": "none",
	"Шляпа": "hat",
	"Очки": "glasses",
}

var headwear_items = {
	"Без": null,
}
var top_items = {
	"Без": null,
	"Рубашка": preload("res://items/clothes/top/shirt.tres"),
	"Синий полосатый свитер": preload("res://items/clothes/top/lightbluestripedshirt.tres"),
	"Зелёный полосатый свитер": preload("res://items/clothes/top/neongreenstripedshirt.tres"),
	"Синяя куртка": preload("res://items/clothes/top/bluejacket.tres"),
	# ... все остальные
}
var bottom_items = {
	"Без": null,
	"Штаны": preload("res://items/clothes/bottom/pants.tres"),
	# ...
}
var under_top_items = {
	"Без": null,
}
var under_bottom_items = {
	"Без": null,
	"Боксеры": preload("res://items/clothes/under_bottom/boxers.tres"),
	"Трусики": preload("res://items/clothes/under_bottom/panties.tres"),
}
var shoes_items = {
	"Без": null,
	"Туфли": preload("res://items/clothes/shoes/shoes.tres"),
}
var legwear_items = {
	"Без": null,
}

var top_display_to_file = {
	"Без": "none",
	"Рубашка": "shirt",
	"Синий полосатый свитер": "lightbluestripedshirt",
	"Зелёный полосатый свитер": "neongreenstripedshirt",
	"Синяя куртка": "bluejacket",
}
var bottom_display_to_file = {
	"Без": "none",
	"Штаны": "pants",
}
var under_top_display_to_file = {
	"Без": "none",
}
var under_bottom_display_to_file = {
	"Без": "none",
	"Боксеры": "boxers",
	"Трусики": "panties",
}
var shoes_display_to_file = {
	"Без": "none",
	"Туфли": "shoes",
}
var legwear_display_to_file = {
	"Без": "none",
}
var hair_front_display_to_file = {
	"Без": "none",
	"Причёска 1": "hair1",
	"Причёска 2": "hair2",
	"Причёска 22": "hair22",
	"Причёска 3": "hair3",
	"Причёска 33": "hair33",
}
var hair_back_display_to_file = {
	"Без": "none",
	"Причёска 1": "hair1",
	"Причёска 2": "hair2",
	"Причёска 3": "hair3",
}
var eyes_display_to_file = {
	"Обычные": "default",
	"Без": "none",
	"Обычные2": "default2",
	"Обычные3": "default3",
	"Обычные4": "default4",
}

# Словарь для цветов (отображаемое имя → Color)
var color_map = {
	# Основные цвета (приглушённые)
	"Белый": Color(0.95, 0.95, 0.95),   # почти белый, но не ослепляет
	"Чёрный": Color(0.18, 0.18, 0.18),
	"Красный": Color(0.78, 0.20, 0.20),
	"Синий": Color(0.22, 0.45, 0.75),
	"Зелёный": Color(0.25, 0.60, 0.30),
	"Жёлтый": Color(0.80, 0.75, 0.15),
	"Оранжевый": Color(0.85, 0.50, 0.15),
	"Фиолетовый": Color(0.55, 0.20, 0.55),
	"Розовый": Color(0.90, 0.50, 0.65),
	"Коричневый": Color(0.50, 0.30, 0.15),
	"Серый": Color(0.60, 0.60, 0.60),   # средний серый
	"Бирюзовый": Color(0.10, 0.70, 0.70),

	# Новые оттенки
	"Тёмно-красный": Color(0.55, 0.10, 0.10),
	"Тёмно-синий": Color(0.15, 0.25, 0.50),
	"Тёмно-зелёный": Color(0.15, 0.40, 0.20),
	"Золотой": Color(0.85, 0.70, 0.15),
	"Серебряный": Color(0.75, 0.75, 0.80),
	"Бронзовый": Color(0.70, 0.50, 0.20),
	"Лавандовый": Color(0.70, 0.55, 0.85),
	"Мятный": Color(0.40, 0.80, 0.70),
	"Персиковый": Color(0.95, 0.65, 0.50),
	"Бежевый": Color(0.80, 0.70, 0.55),
	"Пепельный": Color(0.55, 0.55, 0.60),
	"Пурпурный": Color(0.60, 0.15, 0.40),
	"Небесный": Color(0.35, 0.65, 0.90),
	"Лаймовый": Color(0.60, 0.80, 0.15),
	"Фуксия": Color(0.80, 0.20, 0.60),
	"Слоновая кость": Color(0.90, 0.88, 0.75),
	"Стальной": Color(0.40, 0.45, 0.55),
}
