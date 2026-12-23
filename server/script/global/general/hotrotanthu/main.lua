
Include("\\script\\lib\\alonelib.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\misc\\eventsys\\type\\npc.lua");
Include("\\script\\lib\\awardtemplet.lua")

Include("\\script\\global\\general\\hotrotanthu\\hotrolandau.lua")
Include("\\script\\global\\general\\hotrotanthu\\phanthuonghotro.lua")
Include("\\script\\global\\general\\hotrotanthu\\vongsangtanthu.lua")

Include("\\script\\global\\general\\thunghiem\\kynangmonphai.lua")

Include("\\script\\event\\bingo_machine\\bingo_machine_gs.lua")
function HoTroTanThu()
	local tbSay = {"<dec>Hỗ trợ người chơi tham gia máy chủ thử nghiệm"};
		tinsert(tbSay, "Vòng quay may mắn/vongquaymayman")
		tinsert(tbSay, "Nhận mốc phần thưởng hỗ trợ theo từng cấp độ/PhanThuongHoTro")
		tinsert(tbSay, "Nhận túi máu hỗ trợ tân thủ/NhanTuiMauTanThu")
		tinsert(tbSay, "Nhận Lệnh bài Tân Thủ/LenhBaiTanThu")
		tinsert(tbSay, "Học tất cả các kỹ năng môn phái/HocKyNangMonPhai")
		tinsert(tbSay, "Nhận vòng sáng tân thủ/VongSangTanThu")
		tinsert(tbSay, "Kết thúc đối thoại./no")
	CreateTaskSay(tbSay)
end

function NhanTuiMauTanThu()
	if (CalcEquiproomItemCount(6,1,4852,-1) > 0) then
		Talk(1, "", "Bạn đã nhận túi máu rồi, hãy kiểm tra lại hành trang!")
	return end
	
	tbAwardTemplet:GiveAwardByList({tbProp={6,1,4852,1,0,0}, nBindState=-2}, "Lệnh bài Tân Thủ")
end

function vongquaymayman()
	OpenBingoMachine()
end

function LenhBaiTanThu()
	if (CalcEquiproomItemCount(6,1,4851,-1) > 0) then
		Talk(1, "", "Ngươi đã có rồi, còn muốn nhận thêm nửa à?")
	return end
	tbAwardTemplet:GiveAwardByList({tbProp={6,1,4851,1,0,0}, nBindState=-2}, "Túi máu Tân Thủ")
end

pEventType:Reg("Hỗ Trợ Tân Thủ", "Hỗ trợ người chơi", HoTroTanThu);