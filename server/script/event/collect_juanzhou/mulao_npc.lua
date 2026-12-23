
Include("\\script\\lib\\pay.lua");	--充值的判断

function main()
	local nDate = tonumber(GetLocalDate("%y%m%d"));
	if (nDate >= 70314 and nDate <= 70321) then
		Say("Lão phu đang thu thập các mảnh mật đồ thần bí, nếu các vị có thể giúp ta tìm, lão phu nhất định sẽ trả công hậu hĩ", 3,
					"Đổi10 mật đồ thần bí lấy Rương bạc/sure2takeboxaward",
					"Đổi 10 mật đồ thần bí và Kim thạch lấy Rương vàng/sure2takeboxaward",
					"Ta còn việc khác phải làm/OnCancel");
	else
		Say("Nếu có thể thu thập được mảnh bản đồ thần bí, sẽ phát hiện ra thêm nhiều được kho tàng bí ẩn",  0);
	end;
end;

function sure2takeboxaward(nSel)
	local nboxtype = nSel;
	local nmylevel = GetLevel();
	if (nmylevel < 50 or IsCharged() ~= 1) then
		Say("Thật ngại quá! Chỉ có người chơi <color=yellow>cấp từ 50 trở lên<color> đã nạp thẻ mới có thể tham gia hoạt động này.", 0);
		return
	end;
	
	local njuanzhou = CalcEquiproomItemCount(6,1,196,-1);
	if (njuanzhou < 10) then
		Say("Tìm đủ 10 tấm mật đồ thần bí rồi quay lại tìm Lão phu nhé!", 0);
		return
	end;
	
	if (CalcFreeItemCellCount() < 6) then
		Say("Xin sắp xếp lại hành trang trước đã!", 0);
		return
	end;
	--卷轴够了，看要什么宝箱
	if (nboxtype == 1) then	--黄金
		if (CalcEquiproomItemCount(6,1,1376,-1) >= 1) then
			ConsumeEquiproomItem(1,6,1,1376,-1);
			ConsumeEquiproomItem(10, 6, 1, 196, -1)	--删除叠加的神秘卷轴count个
			AddItem(6,1,1377,1,0,0);
			Msg2Player("Nhận được <color=yellow>Rương vàng");
			WriteLog(format("[Hoạt động thu thập mảnh mật đồ thần bí] \t %s\t Tên:%s\t Account: %s\t nhận được một rương vàng",
														GetLocalDate("%Y-%m-%d %H:%M"),GetName(), GetAccount()));
		else
			Say("Không có Kim thạch chỉ có thể đổi lấy Rương bạc, đồng ý chứ?", 2, 
						"Đổi10 mật đồ thần bí lấy Rương bạc/sure2takeboxaward", 
						"Để ta sắp lại hành trang đã/OnCancel");
			return
		end;
	else										--白银
		ConsumeEquiproomItem(10, 6, 1, 196, -1)	--删除叠加的神秘卷轴count个
		AddItem(6,1,1378,1,0,0);
		Msg2Player("Nhận được <color=yellow>Rương bạc");
		WriteLog(format("[Hoạt động thu thập mảnh mật đồ thần bí]\t %s\t Name: %s\t Account: %s\t nhận được 1 Rương bạc",
														GetLocalDate("%Y-%m-%d %H:%M"),GetName(), GetAccount()));
	end;
	Say("Vất vả quá! Đây là chút lòng thành của lão phu, xin hãy nhận lấy!", 0);
end;

function OnCancel()
end;