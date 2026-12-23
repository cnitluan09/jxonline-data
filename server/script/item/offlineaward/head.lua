--Phong Vân Lệnh Bài - Điều chỉnh thời gian trùng sinh đối với các tân thủ - Modified By DinhHQ - 20110926
Include("\\script\\activitysys\\config\\1005\\check_func.lua")
BOX_SIHAIXIAOYAO = {
	ID = {6, 1, 2398, 1},
	Name = "Tứ Hải Tiêu Diêu Đơn Lễ Hộp",
	Pill = {
		Name = "Tứ Hải Tiêu Diêu Đơn",
		ID = {6, 1, 2378, 1},
		Count = 10,
		},
}

BOX_WUZHOULINGKONG = {
	ID = {6, 1, 2399, 1},
	Name = "Ngũ Châu Lăng Không Đơn Lễ Hộp",
	Pill = {
		Name = "Ngũ Châu Lăng Không Đơn",
		ID = {6, 1, 2397, 1},
		Count = 10,
		},
}

BOX_JIUTIANYUNYOU = {
	ID = {6, 1, 2400, 1},
	Name = "Cửu Thiên Vân Du Đơn Lễ Hộp",
	Pill = {
		Name = "Cửu Thiên Vân Du Đơn",
		ID = {6, 1, 2379, 1},
		Count = 10,
		},
}

function use(box)
	if (not box) then
		return 1
	end
	local pill = box.Pill
	if (CalcFreeItemCellCount() < 10) then
		Say(format("Cần ít nhất 10 ô trống để chứa <color=red>%s<color>.", pill.Name))
		return 1
	end
	--Phong Vân Lệnh Bài - tân thủ sử dụng ra vật phẩm khóa - Modified By DinhHQ - 20110926
	if tbPVLB_Check:IsNewPlayer() == 1 and tbPVLB_Check:CheckTime() == 1 then
		for i = 1, pill.Count do		
			local nidx = AddItem(pill.ID[1], pill.ID[2], pill.ID[3], pill.ID[4], 0, 0)
			SetItemBindState(nidx, -2)
		end
	else
		for i = 1, pill.Count do		
			AddItem(pill.ID[1], pill.ID[2], pill.ID[3], pill.ID[4], 0, 0)
		end
	end
	
	Msg2Player(format("Bạn nhận được %d %s", pill.Count, pill.Name))
	return 0
end
