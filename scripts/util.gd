class_name GUtil
extends RefCounted

## Общие утилиты: нормализация имён узлов glTF, слияние мешей,
## материалы для процедурной геометрии и коллайдеры.

const TEX_DIR := "res://assets/textures/"

static var use_lite_materials := false
static var _mat_cache: Dictionary = {}


static func norm(s: String) -> String:
	var out := s.to_lower()
	out = out.replace(" ", "")
	out = out.replace("/", "")
	out = out.replace("\\", "")
	out = out.replace("-", "")
	out = out.replace(".", "")
	out = out.replace(",", "")
	out = out.replace("(", "")
	out = out.replace(")", "")
	out = out.replace(":", "")
	return out


static func group_of(node: Node) -> String:
	var p := node.get_parent()
	if p == null:
		return ""
	return norm(str(p.name))


static func collect_meshes(root: Node) -> Array:
	var out: Array = []
	var stack: Array = [root]
	while stack.size() > 0:
		var n: Node = stack.pop_back()
		if n is MeshInstance3D:
			out.append(n)
		for c in n.get_children():
			stack.append(c)
	return out


static func mesh_aabb(mi: MeshInstance3D) -> AABB:
	var a := mi.get_aabb()
	if not mi.transform.is_equal_approx(Transform3D.IDENTITY):
		a = mi.transform * a
	return a


static func surface_mat(mi: MeshInstance3D, s: int) -> Material:
	var m: Material = mi.get_active_material(s)
	if m == null:
		m = mi.material_override
	return m


## Сливает набор мешей в один ArrayMesh на материал.
## items: Array из Dictionary {mesh: Mesh, xf: Transform3D, mat: Material}
static func merge_items(parent: Node3D, items: Array) -> Node3D:
	var groups: Dictionary = {}
	for it in items:
		if it.mesh == null:
			continue
		var mat: Material = it.mat
		var key: int = mat.get_instance_id() if mat != null else 0
		if not groups.has(key):
			groups[key] = {"mat": mat, "items": []}
		groups[key].items.append(it)
	var holder := Node3D.new()
	holder.name = "merged"
	parent.add_child(holder)
	for key in groups.keys():
		var g: Dictionary = groups[key]
		var st := SurfaceTool.new()
		st.begin(Mesh.PRIMITIVE_TRIANGLES)
		var appended := false
		for it in g.items:
			var m: Mesh = it.mesh
			for s in m.get_surface_count():
				st.append_from(m, s, it.xf)
				appended = true
		if not appended:
			continue
		if g.mat != null:
			st.set_material(g.mat)
		var arr: ArrayMesh = st.commit()
		if arr == null:
			continue
		var mi := MeshInstance3D.new()
		mi.mesh = arr
		# Слитые детали интерьера не отбрасывают тени: экономия на телефоне.
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		holder.add_child(mi)
	return holder


## Прямоугольный параллелепипед с материалом.
static func box_mesh(size: Vector3, mat: Material, uv_scale: float = 1.0) -> MeshInstance3D:
	var box := BoxMesh.new()
	box.size = size
	var mi := MeshInstance3D.new()
	mi.mesh = box
	if mat != null:
		if mat is StandardMaterial3D and mat.uv1_triplanar:
			mi.material_override = mat
		else:
			mi.material_override = mat
	return mi


static func box_shape(size: Vector3) -> BoxShape3D:
	var s := BoxShape3D.new()
	s.size = size
	return s


static func _tex(file_name: String) -> Texture2D:
	var p := TEX_DIR + file_name
	if ResourceLoader.exists(p):
		return load(p) as Texture2D
	return null


## Материалы для процедурных элементов (потолок, будка выхода на кровлю,
## люк, лестница, дверные полотна).
static func mat(kind: String) -> StandardMaterial3D:
	if _mat_cache.has(kind):
		return _mat_cache[kind]
	var m := StandardMaterial3D.new()
	m.roughness = 0.92
	m.metallic = 0.0
	if use_lite_materials:
		match kind:
			"door_paint":
				m.albedo_color = Color(0.26, 0.35, 0.24)
			"steel":
				m.albedo_color = Color(0.37, 0.38, 0.38)
			"membrane":
				m.albedo_color = Color(0.28, 0.27, 0.26)
			_:
				m.albedo_color = Color(0.55, 0.55, 0.56)
		_mat_cache[kind] = m
		return m
	match kind:
		"concrete":
			m.albedo_texture = _tex("aged_concrete_basecolor.png")
			m.normal_enabled = true
			m.normal_texture = _tex("aged_concrete_normal.png")
			m.uv1_triplanar = true
			m.uv1_scale = Vector3(0.42, 0.42, 0.42)
		"door_paint":
			m.albedo_texture = _tex("old_green_door_paint_basecolor.png")
			m.normal_enabled = true
			m.normal_texture = _tex("old_green_door_paint_normal.png")
			m.uv1_triplanar = true
			m.uv1_scale = Vector3(0.9, 0.9, 0.9)
			m.roughness = 0.55
			m.metallic = 0.35
		"steel":
			m.albedo_texture = _tex("painted_old_steel_basecolor.png")
			m.normal_enabled = true
			m.normal_texture = _tex("painted_old_steel_normal.png")
			m.uv1_triplanar = true
			m.uv1_scale = Vector3(1.2, 1.2, 1.2)
			m.roughness = 0.45
			m.metallic = 0.7
		"membrane":
			m.albedo_texture = _tex("roof_membrane_basecolor.png")
			m.normal_enabled = true
			m.normal_texture = _tex("roof_membrane_normal.png")
			m.uv1_triplanar = true
			m.uv1_scale = Vector3(0.5, 0.5, 0.5)
		_:
			m.albedo_color = Color(0.55, 0.55, 0.56)
	_mat_cache[kind] = m
	return m


## Вырезает из меша треугольники, попавшие в прямоугольники (в локальных
## координатах меша, плоскость XY). Нужно, чтобы прорезать проём люка в
## готовой кровле здания.
static func cut_mesh_rects(mi: MeshInstance3D, rects: Array) -> int:
	if mi.mesh == null or rects.is_empty():
		return 0
	var old: Mesh = mi.mesh
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var mat := old.surface_get_material(0) if old.get_surface_count() > 0 else null
	if mat != null:
		st.set_material(mat)
	var removed := 0
	for s in old.get_surface_count():
		var arr: Array = old.surface_get_arrays(s)
		if arr.size() < Mesh.ARRAY_MAX:
			continue
		var verts: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
		var normals: PackedVector3Array = arr[Mesh.ARRAY_NORMAL]
		var uvs: PackedVector2Array = PackedVector2Array()
		if arr[Mesh.ARRAY_TEX_UV] != null:
			uvs = arr[Mesh.ARRAY_TEX_UV]
		var idx: PackedInt32Array = PackedInt32Array()
		if arr[Mesh.ARRAY_INDEX] != null:
			idx = arr[Mesh.ARRAY_INDEX]
		var tri_count: int = (idx.size() / 3) if idx.size() > 0 else int(verts.size() / 3.0)
		for t in tri_count:
			var i0: int = idx[t * 3] if idx.size() > 0 else t * 3
			var i1: int = idx[t * 3 + 1] if idx.size() > 0 else t * 3 + 1
			var i2: int = idx[t * 3 + 2] if idx.size() > 0 else t * 3 + 2
			var c: Vector3 = (verts[i0] + verts[i1] + verts[i2]) / 3.0
			var keep := true
			for r in rects:
				var rect: Rect2 = r
				if rect.has_point(Vector2(c.x, c.y)):
					keep = false
					break
			if not keep:
				removed += 1
				continue
			for k in [i0, i1, i2]:
				if normals.size() == verts.size():
					st.set_normal(normals[k])
				if uvs.size() == verts.size():
					st.set_uv(uvs[k])
				st.add_vertex(verts[k])
	if removed == 0:
		return 0
	st.generate_tangents()
	var new_mesh: ArrayMesh = st.commit()
	if new_mesh == null:
		return 0
	if mat != null:
		new_mesh.surface_set_material(0, mat)
	mi.mesh = new_mesh
	return removed

## Вырезать треугольники, центр которых попадает в 3D-бокс (локальные координаты меша).
static func cut_mesh_aabb(mi: MeshInstance3D, box_local: AABB) -> int:
	if mi.mesh == null:
		return 0
	var old: Mesh = mi.mesh
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var mat: Material = old.surface_get_material(0) if old.get_surface_count() > 0 else null
	if mat != null:
		st.set_material(mat)
	var removed := 0
	for s in old.get_surface_count():
		var arr: Array = old.surface_get_arrays(s)
		if arr.size() < Mesh.ARRAY_MAX:
			continue
		var verts: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
		var normals: PackedVector3Array = arr[Mesh.ARRAY_NORMAL]
		var uvs: PackedVector2Array = PackedVector2Array()
		if arr[Mesh.ARRAY_TEX_UV] != null:
			uvs = arr[Mesh.ARRAY_TEX_UV]
		var idx: PackedInt32Array = PackedInt32Array()
		if arr[Mesh.ARRAY_INDEX] != null:
			idx = arr[Mesh.ARRAY_INDEX]
		var tri_count: int = (idx.size() / 3) if idx.size() > 0 else int(verts.size() / 3.0)
		for t in tri_count:
			var i0: int = idx[t * 3] if idx.size() > 0 else t * 3
			var i1: int = idx[t * 3 + 1] if idx.size() > 0 else t * 3 + 1
			var i2: int = idx[t * 3 + 2] if idx.size() > 0 else t * 3 + 2
			var c: Vector3 = (verts[i0] + verts[i1] + verts[i2]) / 3.0
			if box_local.has_point(c):
				removed += 1
				continue
			for k in [i0, i1, i2]:
				if normals.size() == verts.size():
					st.set_normal(normals[k])
				if uvs.size() == verts.size():
					st.set_uv(uvs[k])
				st.add_vertex(verts[k])
	if removed == 0:
		return 0
	mi.mesh = st.commit()
	return removed
