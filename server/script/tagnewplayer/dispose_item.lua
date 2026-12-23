function DisposeItem()
	GiveItemUI("Hủy vật phẩm", "Đại hiệp hãy cẩn trọng trong việc hủy vật phẩm!", "DisposeConfirm", "onCancel", 1);
end

function DisposeConfirm(nCount)
	if (nCount ~= 1) then 
		Talk(1, "", "Mỗi lần chỉ có thể hủy được một vật phẩm!!");
		return
	end
	
	local nItemIndex = GetGiveItemUnit(nCount)	
	local nBindState = GetItemBindState(nItemIndex)
	
	if (nBindState ~= -2) then
		Talk(1, "", "Vật phẩm cần hủy phải là vật phẩm khóa vĩnh viễn!");
		return
	end
	local strItem = GetItemName(nItemIndex)
	RemoveItemByIndex(nItemIndex)
	Talk(1, "", "Đại hiệp có thể sắp xếp lại rương chứa đồ rồi!");
	Msg2Player("Đại hiệp vừa hủy vật phẩm thành công")
	WriteLog(date("%Y%m%d %H%M%S").."\t".." Hủy item ABHKLB "..GetAccount().."\t"..GetName().."\t".." Huỷ item "..strItem)
end

function OnCancel()

end

