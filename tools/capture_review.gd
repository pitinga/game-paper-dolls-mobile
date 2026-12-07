extends SceneTree
## Capturas reais do Veste & Cria (Free e PREVIEW PRO de teste).
## Não compra/desbloqueia conteúdo no jogo comercial.
const GameScene = preload("res://scenes/main.tscn")

func _initialize() -> void:
	call_deferred("_capture")


func _save(app: Control, dir: String, name: String) -> bool:
	app.queue_redraw()
	await process_frame
	await process_frame
	await process_frame
	await RenderingServer.frame_post_draw
	var img := root.get_texture().get_image()
	if img.is_empty() or img.get_size().x < 360 or img.get_size().y < 640:
		push_error("Viewport vazio: " + name)
		return false
	var file := dir.path_join(name + ".png")
	var result := img.save_png(file)
	if result != OK:
		push_error("Erro ao salvar " + file + ": " + str(result))
		return false
	print("REVIEW_CAPTURE " + file + " " + str(img.get_size()))
	return true


func _capture() -> void:
	var dir := OS.get_environment("REVIEW_SHOT_OUT")
	if dir.is_empty() or DirAccess.make_dir_recursive_absolute(dir) != OK:
		push_error("REVIEW_SHOT_OUT inválido")
		quit(2)
		return
	var app: Control = GameScene.instantiate()
	var serial := str(Time.get_ticks_usec())
	app.studio_storage_path = "user://design_review_%s.cfg" % serial
	app.entitlement_file = "user://design_review_entitlement_%s.cfg" % serial
	root.add_child(app)
	# Respeitar anchors e viewport lógico de 540×960 do projeto.
	# Fixar app.size em 720×1280 ignorava o stretch canvas_items e cortava
	# cabeçalho/rodapé em capturas físicas de 720×1280.
	await process_frame
	print("Logical viewport: " + str(app.size) + " | window: " + str(root.size))
	if app.size.y > 1100.0:
		push_error("Layout lógico maior que o viewport do projeto: " + str(app.size))
		quit(4)
		return
	app.screen = "home"
	if not await _save(app, dir, "home"):
		quit(3)
		return
	app.screen = "models"
	if not await _save(app, dir, "models"):
		quit(3)
		return
	app.screen = "studio"
	app.state.wear("free_top_00_00")
	app.state.wear("free_bottom_00_00")
	app.state.wear("free_accessory_00_00")
	if not await _save(app, dir, "studio-free"):
		quit(3)
		return
	app.screen = "pro"
	if not await _save(app, dir, "pro-locked"):
		quit(3)
		return
	# Modo de demonstração isolado no capturador, sem alterar arquivos ou direito real.
	app.state.owned_pro = true
	app.state.select_model(4)
	app.state.wear("pro_kawaii_dress_00")
	app.state.wear("pro_kawaii_accessory_11")
	app.screen = "studio"
	if not await _save(app, dir, "studio-pro-preview"):
		quit(3)
		return
	DirAccess.remove_absolute(ProjectSettings.globalize_path(app.studio_storage_path))
	app.queue_free()
	quit(0)
