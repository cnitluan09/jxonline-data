-- Đổi màu PK

Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\misc\\eventsys\\type\\npc.lua")

function ChangeCamp()
	if (GetCamp() == 0) then
		Talk(1, "", "Bạn chưa gia nhập môn phái, không thể thay đổi màu phe phái!")
	return end
	Say("Ngươi muốn đổi màu của phe phái nào?",5,
	"Chính phái/#PlayerSetCamp(1)",
	"Tà phái/#PlayerSetCamp(2)",
	"Trung lập/#PlayerSetCamp(3)",
	"Sát thủ/#PlayerSetCamp(4)",
	"Kết thúc đối thoại./no")
end

function PlayerSetCamp(nCamp)
	if (GetCamp() == nCamp) then
		Talk(1, "", "Bạn đang ở màu phe phái này, không cần chuyển đổi nữa đâu!")
	return end
	SetCamp(nCamp)
	SetCurCamp(nCamp)
end


--pEventType:Reg("Lễ Quan", "Đổi màu trạng thái PK", ChangeCamp);