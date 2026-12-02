extends RefCounted

const Geometria = preload("res://Herramientas/geometria.gd")

# Construye la malla con un sombrado suave para los bordes de las geometrias basicas del Enderman
static func modo_suave(vertices: Array, caras: Array, albedo: Color, material: StandardMaterial3D, sombreado: bool = false) -> ArrayMesh:
	var st = SurfaceTool.new()
	
	if sombreado:
		material.shading_mode = BaseMaterial3D.SHADING_MODE_PER_VERTEX
	else:
		material.shading_mode = BaseMaterial3D.SHADING_MODE_PER_PIXEL
		
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	
	for cara in caras:
		for c in cara:
			st.add_vertex(vertices[c])
			
	st.generate_normals()
	
	# Asignamos el material directamente al commit final
	st.set_material(material)
	return st.commit()

# Construye la malla asignando coordenadas UV a los vértices
static func malla_textura(vertices: Array, caras: Array, coor_tex: Array, material: StandardMaterial3D) -> ArrayMesh:
	var st = SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	st.set_material(material)
	
	for cara in caras:
		for c in cara:
			st.set_uv(coor_tex[c])
			st.add_vertex(vertices[c])
			
	st.generate_normals()
	return st.commit()
	
# Para fabrirar el jarrón llamando a la función de geometría
static func fabricar_jarron(material: StandardMaterial3D) -> MeshInstance3D:
	var verts = []; var caras = []; var uvs = []
	Geometria.generar_jarron(32, verts, caras, uvs, 1.5) # Le metemos una escala de 2.5
	
	material.cull_mode = BaseMaterial3D.CULL_DISABLED
	var mesh = malla_textura(verts, caras, uvs, material)
	
	var mi = MeshInstance3D.new()
	mi.mesh = mesh
	return mi

# Para fabrirar el peon llamando a la función de geometría
static func fabricar_peon(material: StandardMaterial3D) -> MeshInstance3D:
	var verts = []; var caras = []; var uvs = []
	Geometria.generar_peon(32, verts, caras, uvs, 1.5)  # Le metemos una escala de 1.5
	
	material.cull_mode = BaseMaterial3D.CULL_DISABLED
	var mesh = malla_textura(verts, caras, uvs, material)
	
	var mi = MeshInstance3D.new()
	mi.mesh = mesh
	return mi
