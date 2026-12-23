Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\misc\\eventsys\\type\\npc.lua")

function GhepHanhHiepLenh()
	local szTitle = "Ngươi muốn ghép cái gì?";
	local tbOption = {};
		tinsert(tbOption, {"Dùng 1000 HHL đổi lấy Bạch Hổ Lệnh", DoiBachHoLenh})
		tinsert(tbOption, {"Dùng 2000 HHL đổi lấy Xích Lân Lệnh", DoiXichLanLenh})
		tinsert(tbOption, {"Dùng 4000 HHL đổi lấy Minh Phượng Lệnh", DoiMinhPhuongLenh})
		tinsert(tbOption, {"Dùng 500 HHL đổi lấy Túi Phi Phong (cấp 6)", DoiTuiPhiPhongCap6})
		tinsert(tbOption, {"Dùng 1500 HHL đổi lấy Túi Phi Phong (cấp 7)", DoiTuiPhiPhongCap7})
		tinsert(tbOption, {"Dùng 3000 HHL đổi lấy Túi Phi Phong (cấp 8)", DoiTuiPhiPhongCap8})
		tinsert(tbOption, {"Kết thúc đối thoại."})
	CreateNewSayEx(szTitle, tbOption);
end

function  DoiBachHoLenh()
	if (CalcEquiproomItemCount(6,1,2566,-1) < 1000) then
		Talk(1, "", "Bạn không đủ 1000 Hành Hiệp Lệnh để đổi lấy Bạch Hổ Lệnh.")
	return end;
	
	if (ConsumeEquiproomItem(1000,6,1,2566,-1) == 1) then
		AddItem(6,1,4873,1,0,0);
		Msg2Player("Chúc mừng bạn đã đổi 1000 Hành Hiệp Lệnh lấy 1 Bạch Hổ Lệnh thành công!")
	end
end

function  DoiXichLanLenh()
	if (CalcEquiproomItemCount(6,1,2566,-1) < 2000) then
		Talk(1, "", "Bạn không đủ 2000 Hành Hiệp Lệnh để đổi lấy Xích Lân Lệnh.")
	return end;
	
	if (ConsumeEquiproomItem(2000,6,1,2566,-1) == 1) then
		AddItem(6,1,4874,1,0,0);
		Msg2Player("Chúc mừng bạn đã đổi 2000 Hành Hiệp Lệnh lấy 1 Xích Lân Lệnh thành công!")
	end
end

function  DoiMinhPhuongLenh()
	if (CalcEquiproomItemCount(6,1,2566,-1) < 4000) then
		Talk(1, "", "Bạn không đủ 4000 Hành Hiệp Lệnh để đổi lấy Minh Phượng Lệnh.")
	return end;
	
	if (ConsumeEquiproomItem(4000,6,1,2566,-1) == 1) then
		AddItem(6,1,4875,1,0,0);
		Msg2Player("Chúc mừng bạn đã đổi 4000 Hành Hiệp Lệnh lấy 1 Minh Phượng Lệnh thành công!")
	end
end

function  DoiTuiPhiPhongCap6()
	if (CalcEquiproomItemCount(6,1,2566,-1) < 500) then
		Talk(1, "", "Bạn không đủ 500 Hành Hiệp Lệnh để đổi lấy Túi Phi Phong (cấp 6).")
	return end;
	
	if (ConsumeEquiproomItem(500,6,1,2566,-1) == 1) then
		AddItem(6,1,4865,6,0,0);
		Msg2Player("Chúc mừng bạn đã đổi 500 Hành Hiệp Lệnh lấy 1 Túi Phi Phong (cấp 6) thành công!")
	end
end

function  DoiTuiPhiPhongCap7()
	if (CalcEquiproomItemCount(6,1,2566,-1) < 1500) then
		Talk(1, "", "Bạn không đủ 1500 Hành Hiệp Lệnh để đổi lấy Túi Phi Phong (cấp 7).")
	return end;
	
	if (ConsumeEquiproomItem(1500,6,1,2566,-1) == 1) then
		AddItem(6,1,4865,7,0,0);
		Msg2Player("Chúc mừng bạn đã đổi 1500 Hành Hiệp Lệnh lấy 1 Túi Phi Phong (cấp 7) thành công!")
	end
end

function  DoiTuiPhiPhongCap8()
	if (CalcEquiproomItemCount(6,1,2566,-1) < 3000) then
		Talk(1, "", "Bạn không đủ 3000 Hành Hiệp Lệnh để đổi lấy Túi Phi Phong (cấp 8).")
	return end;
	
	if (ConsumeEquiproomItem(3000,6,1,2566,-1) == 1) then
		AddItem(6,1,4865,8,0,0);
		Msg2Player("Chúc mừng bạn đã đổi 3000 Hành Hiệp Lệnh lấy 1 Túi Phi Phong (cấp 8) thành công!")
	end
end
--pEventType:Reg("Lễ Quan", "Ta muốn đổi Hành Hiệp Lệnh lấy vật phẩm", GhepHanhHiepLenh);