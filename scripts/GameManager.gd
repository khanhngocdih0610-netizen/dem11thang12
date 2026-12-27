# StateMachine + Quest/Clue + Ending
extends Node
signal say(t)
signal ended(t)
enum S{MENU,PLAY,PAUSE,END}
var state=S.MENU
var data={}
func new_game(from={}):
	data={"sanity":100.0,"battery":100.0,"clues":[],"fan":true,"plug":true,"power":true,"loops":0,"pos":[0,0,1.5],"yaw":0.0}
	data.merge(from,true)
func clue(id,text):
	if id not in data.clues:
		data.clues.append(id)
		Snd.play("tape")
		Save.write(0,data) # autosave
	say.emit(text)
func has(id): return id in data.clues
func end(kind):
	if state==S.END: return
	state=S.END
	ended.emit({"am":"KẾT 1 – ÁM ẢNH\nQuạt vẫn quay. Lịch vẫn là 11/12.",
	"thoat":"KẾT 2 – THOÁT THÂN\nBạn chạy khỏi nhà trọ và không dám quay lại.",
	"phoi":"KẾT 3 – PHƠI BÀY\nNhật ký, dây điện, lá bùa: có người đã dàn dựng để giấu cái chết ở phòng này."}[kind])
