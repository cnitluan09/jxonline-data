IncludeLib("ITEM");
IncludeLib("FILESYS")
Include("\\script\\task\\system\\task_string.lua")

function main()
	GiveItemUI("Sửa trang bị bạch kim", "Hãy bỏ trang bị bạch kim cần sửa vào", "repair_platina", "OnCancel", 1);
	return 1;
end

function repair_platina(nCount)

	if nCount ~= 1 then
		CreateTaskSay({"Số lượng vật phẩm bỏ vào không đúng yêu cầu", "Thành thật xin lỗi, ta sẽ sắp xếp lại/main", "Thật ngại quá, ta sẽ quay lại sau./onCancel"});
		return
	end
	
	local nItemIndex	= GetGiveItemUnit(1)
	local nQuality		= GetItemQuality(nItemIndex);			--品质
	
	if (nQuality ~= 4) then
		CreateTaskSay({"Hãy bỏ trang bị bạch kim cần sửa.", "Thành thật xin lỗi, ta sẽ sắp xếp lại/main", "Thật ngại quá, ta sẽ quay lại sau./onCancel"});
		return
	end

	
	if (GetPlatinaLevel(nItemIndex) < 6) then
		CreateTaskSay({"Chỉ có thể sửa trang bị bạch kim +6 trở lên.", "Thành thật xin lỗi, ta sẽ sắp xếp lại/main", "Thật ngại quá, ta sẽ quay lại sau./onCancel"});
		return
	end
	
	if (GetCurDurability(nItemIndex) == GetMaxDurability(nItemIndex)) then
		CreateTaskSay({"Trang b?này c?đủ độ bền lớn nhất rồi, không cần phải sửa thêm", "Thành thật xin lỗi, ta sẽ sắp xếp lại/main", "Thật ngại quá, ta sẽ quay lại sau./onCancel"});
		return
	end
		
	if (ConsumeItem(3, 1, 6, 1, 2163, 1) ~= 1) then	-- 删除背包中的铁血丹
		WriteLog("[Thiết huyết đơn sửa  độ bền hiện tại]"..GetLocalDate("%Y-%m-%d %H:%M:%S").."\t"..GetAccount().."\t"..GetName().."\tXóa thiết huyết đơn thất bại");
		return
	end
	
	Msg2Player("Sửa chữa thành công!");
	
	SetCurDurability(nItemIndex, GetMaxDurability(nItemIndex));
end