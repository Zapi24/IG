extends RefCounted

# Definimos los colores constantes para que sean iguales en todo el proyecto
const NEGRO = Color(0.1, 0.1, 0.15) # EL negro del enderman con un poco de morao
const BLANCO = Color(0.9, 0.9, 0.95) # Para el blanco de los ojos
const MORADO = Color(0.6, 0.2, 0.8) # Paera el morado de los ojos

# Devuelte distintos StandardMaterial3D segun el tipo
static func obtener_material_cuerpo(tipo: int) -> StandardMaterial3D:
	var mat = StandardMaterial3D.new()
	
	match tipo:
		1: #Enderman1: material mate (original)
			mat.albedo_color = NEGRO
			mat.metallic = 0.0
			mat.roughness = 0.85
			
		2: #ENderman2: efecto metalico y reflectante
			mat.albedo_color = Color(0.0, 0.8, 1.0, 0.3) 
			mat.metallic = 0.8
			mat.roughness = 0.1
			
		3: #Enderman3: medio trasparente, imitando un cristal o plástico
			mat.albedo_color = Color(0.0, 0.8, 1.0, 0.3) # Alfa a 0.35
			mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			mat.roughness = 0.1
			mat.metallic = 0.1
			
	return mat
