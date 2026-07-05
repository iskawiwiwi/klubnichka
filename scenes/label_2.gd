extends Label

# Скорость появления букв (задержка в секундах между каждым символом)
@export var char_time: float = 0.05 

func _ready() -> void:
	# Текст можно задать прямо здесь или настроить в инспекторе Godot
	text = "「少年『Ｏ』はまだ何も知らない。彼を許してはいけない。彼を終わらせなさい。」"
	
	# Запускаем эффект печати
	start_typing()

func start_typing() -> void:
	# 1. Сначала скрываем все символы
	visible_characters = 0
	
	# 2. Узнаем общую длину текста
	var total_chars = text.length()
	
	# 3. Считаем, сколько времени займет вся анимация
	var duration = total_chars * char_time
	
	# 4. Создаем твин для плавной анимации свойства visible_characters
	var tween = create_tween()
	
	# Анимируем от текущего значения (0) до полного объема текста
	tween.tween_property(self, "visible_characters", total_chars, duration)
	
	# Опционально: можно отловить момент завершения печати
	tween.finished.connect(_on_typing_finished)

func _on_typing_finished() -> void:
	print("Текст полностью выведен!")
