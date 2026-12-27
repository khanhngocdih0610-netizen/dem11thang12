# Can phong + do vat tuong tac + su kien
extends Node3D
var lamp:=OmniLight3D.new()
var blades:MeshInstance3D
var charm:=Label3D.new()
var timer=20.0
func box(pos,size,col,id=""):
	var b=StaticBody3D.new()
	var m=MeshInstance3D.new()
	m.mesh=BoxMesh.new()
	m.mesh.size=size
	var mt=StandardMaterial3D.new()
	mt.albedo_color=Color(col)
	m.material_override=mt
	var c=CollisionShape3D.new()
	c.shape=BoxShape3D.new()
	c.shape.size=size
	b.add_child(m)
	b.add_child(c)
	b.position=pos
	b.set_meta("id",id)
	add_child(b)
	return m
func _ready():
	var e=WorldEnvironment.new()
	e.environment=Environment.new()
	e.environment.background_mode=Environment.BG_COLOR
	e.environment.background_color=Color.BLACK
	e.environment.ambient_light_source=Environment.AMBIENT_SOURCE_COLOR
	e.environment.ambient_light_color=Color("8a805c")
	e.environment.ambient_light_energy=0.35
	add_child(e)
	box(Vector3(0,-.1,0),Vector3(4,.2,5),"5b5340")
	box(Vector3(0,2.9,0),Vector3(4,.2,5),"77705a")
	for w in [[-2.1,0,.2,5],[2.1,0,.2,5],[0,-2.6,4,.2],[0,2.6,4,.2]]:
		box(Vector3(w[0],1.4,w[1]),Vector3(w[2],2.8,w[3]),"a39a78")
	box(Vector3(.9,1,-2.45),Vector3(.9,2,.1),"4a3a28","door")
	box(Vector3(-1.4,.8,-2.2),Vector3(1.1,1.6,.5),"3d2c1c","cabinet")
	for i in 4: box(Vector3(-1.8+i*.27,1.75,-2.2),Vector3(.18,.3,.2),["6b6a55","8a7a50","55605a","7a5040"][i])
	box(Vector3(-.3,.5,-2.2),Vector3(.08,1,.08),"888877","fan")
	blades=box(Vector3(-.3,1.15,-2.1),Vector3(.55,.09,.03),"b0ac95","fan")
	for i in 6: box(Vector3(-1.2+i*.4,.02+i*.004,-1.9+sin(i*2.0)*.25),Vector3(.55,.02,.025),"15130f","wire")
	for i in 6:
		for j in 3: box(Vector3(-1.1+i*.4,.3,1.9+j*.25),Vector3(.4,.15,.25),"6e3b34" if (i+j)%2 else "9a927a")
	lamp.position=Vector3(0,2.5,0)
	lamp.light_color=Color("d8c98a")
	lamp.omni_range=6
	add_child(lamp)
	charm.text="卍 ☲ 敕令\nĐỪNG MỞ CỬA"
	charm.modulate=Color(.35,.05,.03,.6)
	charm.position=Vector3(-1.98,1.6,0)
	charm.rotation.y=PI/2
	add_child(charm)
	refresh()
	Snd.play("hum")
func refresh():
	lamp.visible=Game.data.power
	charm.visible=not Game.data.power
	if Game.data.fan: Snd.play("fan")
	else: Snd.stop("fan")
func use(id):
	var d=Game.data
	Settings.buzz()
	match id:
		"fan":
			if d.plug:
				d.plug=false
				Game.clue("fan","Phích đã rút... sao quạt vẫn quay?")
			else:
				d.fan=not d.fan
				Game.say.emit("Cạch. "+("Nó lại quay." if d.fan else "Im bặt. Có tiếng thở."))
		"wire":
			d.power=false
			Game.clue("wire","Dây không nối vào ổ điện. Nó chạy vào tủ, rồi ra cửa.")
		"cabinet":
			if d.power: Game.say.emit("Tủ kẹt. Phải lần theo dây trước.")
			else: Game.clue("diary","Nhật ký 11/12/2010: 'Họ đấu lại dây để không ai biết tôi ở đây.' Có chìa khóa kẹp bên trong.")
		"door":
			if Game.has("diary"):
				Game.end("phoi" if Game.has("fan") and Game.has("wire") else "thoat")
			else:
				d.loops+=1
				d.sanity-=15
				d.pos=[0,0,1.5]
				Snd.play("knock")
				Game.say.emit("Cửa mở ra... chính căn phòng này. Lần %d."%d.loops)
	refresh()
func _process(t):
	if Game.state!=Game.S.PLAY: return
	if Game.data.fan: blades.rotation.z+=t*14
	Game.data.sanity-=t*(0.05 if Game.data.power else 0.3)
	timer-=t
	if timer<0:
		timer=randf_range(18,35)
		var ev=randi()%3
		Snd.play(["knock","tape","scare"][ev])
		if ev==2:
			Game.data.sanity-=8
			Settings.buzz(250)
		Game.say.emit(["Cốc. Cốc. Cốc.","Băng từ rít lên: '...đừng mở...'","Có ai vừa đứng sau lưng bạn."][ev])
	if Game.data.sanity<=0: Game.end("am")
