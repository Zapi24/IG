extends Node3D

@export var textura_madera: Texture2D
@export var textura_ceramica: Texture2D
@export var mapa_normales: Texture2D

var dibujar_aristas: bool = false
@onready var camera_pivot: Node3D = $PivoteCamara

@onready var luz_dir = $Luces/LuzDireccionalSol
@onready var luz_omni = $Luces/LuzOmni
@onready var luz_spot = $Luces/LuzSpotFoco	

const Geometria = preload("res://Herramientas/geometria.gd")
const Constructor = preload("res://Herramientas/constructor.gd")

func _init():
	RenderingServer.set_debug_generate_wireframes(true)
	
func _ready():
	if textura_madera != null or textura_ceramica != null:
		if textura_madera != null:
			crear_plano_uv(1.2, 1.0, 90.0, 0.0, Vector3(-6.0, 4.5, -8.0), false, textura_madera)
			# Cuadro 2: Madera (Con Normal Map)
			crear_plano_uv(1.2, 4.0, 90.0, 0.0, Vector3(-2.0, 4.5, -8.0), true, textura_madera)
		
		# Cuadro 3: Cerámica (Normal)
		if textura_ceramica != null:
			crear_plano_uv(1.2, 1.0, 90.0, 0.0, Vector3(2.0, 4.5, -8.0), false, textura_ceramica)
			# Cuadro 4: Cerámica (Con Normal Map)
			crear_plano_uv(1.2, 4.0, 90.0, 0.0, Vector3(6.0, 4.5, -8.0), true, textura_ceramica)
	
	_instanciar_figuras()		
func _instanciar_figuras():
	#Creamos e instanciamos el Jarrón 
	var mat_jarron = StandardMaterial3D.new()
	mat_jarron.albedo_texture = textura_ceramica
	
	var jarron = Constructor.fabricar_jarron(mat_jarron)
	jarron.position = Vector3(-3.0, 0.0, -4.0) # Lo posicionamos
	add_child(jarron)
	
	#Creamos e instanciamos el Peón
	var mat_peon = StandardMaterial3D.new()
	mat_peon.albedo_texture = textura_madera
	
	var peon = Constructor.fabricar_peon(mat_peon)
	peon.position = Vector3(3.0, 0.0, -4.0) # Lo posicionamos
	add_child(peon)
	
func crear_plano_uv(size: float, escala_uv: float, rx: float, rz: float, pos: Vector3, usar_normales: bool, tex: Texture2D):
	var st = SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var normal = Vector3.UP

	# Coordenadas de los vértices (plano centrado)
	var p0 = Vector3(-size, 0, -size)
	var p1 = Vector3(size, 0, -size)
	var p2 = Vector3(size, 0, size)
	var p3 = Vector3(-size, 0, size)

	# Coordenadas UV multiplicadas por escala para repetir la textura
	var uv0 = Vector2(0, 0)
	var uv1 = Vector2(escala_uv, 0)
	var uv2 = Vector2(escala_uv, escala_uv)
	var uv3 = Vector2(0, escala_uv)

	# Primer triángulo
	st.set_normal(normal)
	st.set_uv(uv0)
	st.add_vertex(p0)
	st.set_normal(normal)
	st.set_uv(uv1)
	st.add_vertex(p1)
	st.set_normal(normal)
	st.set_uv(uv2)
	st.add_vertex(p2)

	# Segundo triángulo
	st.set_normal(normal)
	st.set_uv(uv2)
	st.add_vertex(p2)
	st.set_normal(normal)
	st.set_uv(uv3)
	st.add_vertex(p3)
	st.set_normal(normal)
	st.set_uv(uv0)
	st.add_vertex(p0)

	var mesh = st.commit()
	var mi = MeshInstance3D.new()
	mi.mesh = mesh

	# Crear material con textura
	var mat = StandardMaterial3D.new()
	mat.albedo_texture = tex
	mat.uv1_offset = Vector3.ZERO
	mat.uv1_scale = Vector3(1, 1, 1)

	# Si se activa el mapa de normales para este plano
	if usar_normales and mapa_normales != null:
		mat.normal_enabled = true
		mat.normal_texture = mapa_normales

	mi.material_override = mat
	mi.rotation.x = deg_to_rad(rx)
	mi.rotation.z = deg_to_rad(rz)
	mi.position = pos
	add_child(mi)
	
# Para el movimiento de la camara
func _process(delta):	
	var velocidad_rotacion = 2.0
	
	if Input.is_key_pressed(KEY_LEFT):
		camera_pivot.rotate_y(-velocidad_rotacion * delta)
	if Input.is_key_pressed(KEY_RIGHT):
		camera_pivot.rotate_y(velocidad_rotacion * delta)

# Revisa cualquier tecla que se pulse que no sea identificada por otro script
func _unhandled_key_input(key_event):
	if key_event.keycode == KEY_W and not key_event.pressed:
			dibujar_aristas = not dibujar_aristas
			var viewport = get_viewport()
			
			if dibujar_aristas:
				viewport.debug_draw = Viewport.DEBUG_DRAW_WIREFRAME
				print("Modo aristas: activado")
			else:
				viewport.debug_draw = Viewport.DEBUG_DRAW_DISABLED
				print("Modo aristas: desactivado")
				
	if not key_event.pressed: 
		if key_event.keycode == KEY_7 and luz_dir != null:
			luz_dir.visible = not luz_dir.visible
			print("Alternando LuzDireccionalSol")
			
		elif key_event.keycode == KEY_8 and luz_omni != null:
			luz_omni.visible = not luz_omni.visible
			print("Alternando LuzOmni")
			
		elif key_event.keycode == KEY_9 and luz_spot != null:
			luz_spot.visible = not luz_spot.visible
			print("Alternando LuzSpotFoco")
			
