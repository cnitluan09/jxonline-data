Include("\\script\\global\\global_zahuodian.lua");
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\taphoa\\alltaphoa.lua")

function main(sel)
if TatNPCTapHoaAllThanh == 1 and ScriptMuaTBTapHoa ~= 1 then
	Talk(1,"","Tính năng này hiện tại đang tạm đóng!")
	return 1
elseif TatNPCTapHoaAllThanh == 1 and ScriptMuaTBTapHoa == 1 then
	local tbOpt = {
		{"Giao Dịch",scripttaphoaall},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua gì?<color>", tbOpt)
else
	UTask_wd = GetTask(5);
	if (UTask_wd == 20*256+40) and (HaveItem(66) == 1) then
		Talk(2, "", "Này chủ gia, ông có thể giúp ta sửa tấm đạo bào này?", "Con trai ta lên Võ Đang sơn hái lá dâu tằm bị sói hoang trong <color=Red>Hỏa Lang động<color> ha đi mất. Ai có thể cứu được con ta?!","Cứu người là khẩn cấp, ta gửi lại đạo bào chỗ ông!")
		SetTask(5, 20*256+50)
		DelItem(66)
		AddNote("Tại Tương Dương đã tìm thấy ông chủ tiệm tạp hóa, được biết con trai của bà ta đã bị sói hoang <color=red>trong động Hỏa Lang<color> tha đi mất. ")
		Msg2Player("Tại Tương Dương đã tìm thấy bà Ông chủ tiệm tạp hóa, được biết con gái của bà ta đã bị sói hoang<color=red> trong động Hỏa Lang<color> tha đi mất. ")
	elseif (UTask_wd == 20*256+50) then
		if (HaveItem(67) == 1) then
			Talk(3,"","Khách quan là ân nhân cứu mạng của con ta, cần ta giúp gì xin cứ nói!","Có thể giúp ta sửa tấm đạo bào này?","Không thành vấn đề! Để đền ơn cứu mạng con ta, ta không lấy tiền công sửa áo!")
			DelItem(67)
			AddEventItem(68)
			Msg2Player("áo đã được vá xong. ")
			SetTask(5, 20*256+80)
			AddNote("Ông chủ tiệm tạp hóa Tương Dương dùng lụa tơ tằm để sửa lại chiếc áo. ")
		else
			Say("Con trai ta lên Võ Đang sơn hái lá dâu tằm bị sói hoang trong <color=Red>Hỏa Lang động<color> ha đi mất. Ai có thể cứu được con ta?!", 2, "Ta chỉ là muốn mua chút ít đồ thôi /yes", "Ta đã biết rồi. /no")
		end
	elseif (UTask_wd == 20*256+80) and (HaveItem(68) == 0) then	
		AddEventItem(68)
		Talk(1,"","Ân nhân, người quên lấy đạo bào rồi!")
	else
		local Buttons = store_sel_extend();
		Say("Khách quan muốn mua thứ gì? Đồ ăn, mặc, hay đồ dùng?", getn(Buttons), Buttons);
	end
end
end;

function yes()
	Sale(11)  	
end;

function BuyChristmasCard()
	Sale(97);
end


function no()
end;
