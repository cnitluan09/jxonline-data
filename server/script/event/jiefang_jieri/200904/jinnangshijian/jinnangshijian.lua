Include("\\script\\lib\\awardtemplet.lua");

function jf0904_getjinnangshijian()
	jf0904_InitTaskctrl();
	
	if (GetTask(jf0904_TSK_jinnangsj) >= 1) then
		Say("Ngươi đã nhận vật phẩm cẩm nang sự kiện rồi mà.", 0);
		return
	end
	
	if (CalcFreeItemCellCount() < 1) then
		Say("Lễ Quan: Hành trang không đủ chỗ trống, hãy để thừa ít nhất 1 chỗ trống!", 0);
		return
	end
	
	if (GetLevel() < 50 or GetExtPoint(0) < 1) then
		Say("Cấp bậc của đại hiệp không đủ 50 hoặc chưa nạp thẻ nên không thể nhận được cẩm nang sự kiện.", 0);
		return
	end
	
	local nIndex = AddItem(6, 1, 1833, 1, 0, 0);
	ITEM_SetExpiredTime(nIndex, jf0904_item_expiredtime);
	SyncItem(nIndex);
	Say("Lễ Quan: Xin nhận lấy!", 0);
	SetTask(jf0904_TSK_jinnangsj, 1);
end