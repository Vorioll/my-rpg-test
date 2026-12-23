extends Resource
class_name ItemData

@export var display_name: String = ""          # Название одежды, пр: "Рубашка"
@export var file_name: String = ""             # имя файла спрайта (без суффикса пола)
@export var category: String = ""              # "top", "bottom", "shoes" и т.д.
@export var can_colorize: bool = true          # разрешено ли изменение цвета предмета
@export var temperature: float = 0.0           # влияние на тепло
@export var durability: float = 0.0            # Прочность предмета
@export var defense: float = 0.0               # физическая защита
@export var magic_defense: float = 0.0         # магическая защита
@export var weight: float = 0.0                # вес
@export var permissions: Array[String] = []    # Даёт ли он какое-то новое взаимодействие? ["swim", "sneak", ...]
@export var description: String = ""           # Описание предмета
# Можно добавить любые другие поля
