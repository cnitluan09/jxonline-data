--------------------------------------------------------------------
-- 玩家操作脚本，主要响应界面操作
--------------------------------------------------------------------
TIME_2000_1_1 = 946656000;
function BIND_ITEM(itemIdx)
	local g = GetItemProp(itemIdx)
	--必须是装备或损坏的装备
	if g ~= 0 and g ~= 7 then
		Say("Chỉ có thể khóa bảo hiểm cho trang bị!", 0)
		return
	end
	--生成回调参数
	local szFunStep2 = "/#BIND_ITEM_2("..itemIdx..","..GetItemGenTime(itemIdx)..")"
	local nBindState = GetItemBindState(itemIdx)
	if nBindState < 0 then
		Say("Vật phẩm này đã ở trạng thái khóa bảo hiểm, không cần phải khóa nữa!", 0)
	elseif nBindState > 0 then
		
		if (nBindState > (floor((GetCurServerTime() - TIME_2000_1_1) / 3600)) ) then
			Say("Thời gian đợi khóa của vật phẩm này <color=green> vượt qua 168 tiếng <color>, tạm thời không thể mở khóa lại!", 0)
			return
		end
		
		Say("Vật phẩm này đang trong giai đoạn đã mở khóa bảo hiểm, có muốn khóa tiếp tục không?", 2, "Đồng ý"..szFunStep2, "Không muốn/cancel")
	else
		Say("Khi trang bị được khóa thì không thể giao dịch, bày bán, vứt bỏ hoặc đặt vào hộp đối thoại. Đồng thời không cho phép chế tạo, khảm nạm, đặc biệt là khi PK sẽ không bị rơi ra. Trang bị được khóa bảo hiểm vẫn có tác dụng như bình thường, việc mặc vào, cởi bỏ, sửa chữa phải thông qua việc <color=yellow>mở khóa bảo hiểm<color> (nút 'Tháo' trên giao diện trang bị). Tuy nhiên, sau <color=green>168 giờ <color> mới có thể hoàn toàn được mở khóa.", 
			2, "Ta muốn khóa bảo hiểm trang bị này"..szFunStep2, "Để ta xem lại/cancel")
	end
end

function BIND_ITEM_2(itemIdx, nGenTime)
	--校验是否先前的物品
	if GetItemGenTime(itemIdx) ~= nGenTime then
		return
	end
	if IsMyItem(itemIdx) ~= 1 then
		
		return 
	end
	if BindItem(itemIdx) == 1 then
		WriteLog("ITEM_BIND\t"..date("%Y-%m-%d %X\t")..GetItemName(itemIdx).."\tBind\t"..GetAccount().."\t"..GetName())
		Msg2Player("Bạn đã khóa bảo hiểm thành công một trang bị!")
	end
end

function UNBIND_ITEM(itemIdx)
	--生成回调参数
	local szFunStep2 = "/#UNBIND_ITEM_2("..itemIdx..","..GetItemGenTime(itemIdx)..")"
	local nBindState = GetItemBindState(itemIdx)
	if nBindState == 0 then
		Say("Vật phẩm này chưa được khóa bảo hiểm!", 0)
	elseif nBindState > 0 then
		Say("Vật phẩm này đang ở trạng thái mở khóa bảo hiểm, không cần phải mở khóa nữa!", 0)
	elseif nBindState == -1 then
		Say("Sau khi nhấp nút 'Tháo' để mở khóa bảo hiểm, cần phải đợi <color=green>168 giờ<color> sau thì khóa mới có thể hoàn toàn được mở.", 
			2, "Ta đồng ý mở khóa bảo hiểm"..szFunStep2, "Để ta xem lại/cancel")
	else
		Say("Vật phẩm này được khóa bảo hiểm vĩnh viễn, không thể mở khóa!", 0)
	end
end

function UNBIND_ITEM_2(itemIdx, nGenTime)
	--校验是否先前的物品
	if GetItemGenTime(itemIdx) ~= nGenTime then
		return
	end
	if IsMyItem(itemIdx) ~= 1 then
		return 
	end
	if UnBindItem(itemIdx) == 1 then
		WriteLog("ITEM_BIND\t"..date("%Y-%m-%d %X\t")..GetItemName(itemIdx).."\tUnBind\t"..GetAccount().."\t"..GetName())
		Msg2Player("Yêu cầu mở khóa bảo hiểm đã được gởi đi. Sau 168 giờ khóa sẽ tự động được mở hoàn toàn.")
	end
end

function cancel()
end