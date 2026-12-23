Include("\\script\\lib\\awardtemplet.lua")
-- [stripped post-SHXT] Include("\\script\\vng_event\\change_request_baoruong\\exp_award.lua")

function GetDesc(nItem)
	return ""
end

function main(nItem)
	if (CalcFreeItemCellCount() < 10) then
		Talk(1, "", "<#>Xin hãy sắp xếp lại hành trang ít nhất còn trống 10 ô rồi hãy mở Bảo Rương")
		return 1
	end
	local nCount = CalcItemCount(3, 6, 1, 4261, -1)
	if nCount >= 5 then
		--Fix lỗi không mất chìa khóa như ý khi bỏ trong rương - Modified by DinhHQ -20110812
    		if ConsumeItem(3, 5, 6, 1, 4261, -1) ~= 1 then
    			Msg2Player("Cần có 5 Chìa Khóa Hoàng Kim mới mở được Bảo Rương")
			return 1
    		end
    	--ConsumeEquiproomItem(1, 6, 2812, 1, -1);--扣除信使宝箱
    	local tbAward = 
    	{
		{szName="Vinh Diệu Chi Y",tbProp={0,214},nQuality = 1,nExpiredTime=10800},
		{szName="Tinh Chuẩn Chi Ngoa ",tbProp={0,215},nQuality = 1,nExpiredTime=10800},
    	}
    	
    	tbAwardTemplet:GiveAwardByList(tbAward, format("USE %s", "Bảo Rương Hoàng Kim"))
    	return
	else
		Msg2Player("Cần có một Chìa Khóa Hoàng Kim mới mở được Bảo Rương")
		return 1
	end
end
