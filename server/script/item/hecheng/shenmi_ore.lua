MAXNUM_GIFT = 10

function main()
	Talk(1, "GiveUIForShenmi_Ore", "Hợp thành Khoáng thạch thần bí: Mỗi lần đặt vào <color=yellow>10<color> viên <color=yellow>cấp 10<color> Lễ vật năm Dậu, thì có thể hợp thành một khoáng thạch thần bí.")
	return
end

function GiveUIForShenmi_Ore()
		GiveItemUI("Hợp thành Khoáng thạch thần bí ","Tại thanh vật phẩm phía dưới đặt vào 10 cái Lễ vật năm Dậu cấp 10 thì có thể hợp thành một khoáng thạch thần bí.", "Covert_ShenmiOre", "onCancel" );
end

function Covert_ShenmiOre(nCount)
	local q = 0
	local d = 0
	local num = 0
	local maxCount = 0
	if (nCount == 0) then
		Talk(1, "GiveUIForShenmi_Ore", "<#> Cái gì cũng không đưa, ngươi muốn làm gì đây!")
		return 
	end
	if (nCount >10 ) then
		Talk(1, "GiveUIForShenmi_Ore", "<#> Số lượng vật phẩm ngươi đặt vào hình như không đúng, kiểm tra lại đi!")
		return l
	end
	
	for i = 1, nCount do
		local itemIdx = GetGiveItemUnit( i )
		local g,d,_ = GetItemProp(itemIdx)
		if(g ~= 4 or d ~= 518) then
			Talk(1, "GiveUIForShenmi_Ore","<#> Ngươi đưa ta cái quái gì thế này?" )
			return 
		end
			function checkGiftCount(idx,count)  --检测神秘道具的数量
				local num = GetItemStackCount(idx)
				if(count + num > MAXNUM_GIFT) then -- 数量太多
					Talk(1, "GiveUIForShenmi_Ore", "<#> Ngươi đặt vào nhiều quá! Ta không biết phải làm sao!")
					return nil
				end
				return num
			end
		num = checkGiftCount(itemIdx,maxCount)
		if (not num) then
			return 
		else
			maxCount = maxCount + num
		end
	end
	if (maxCount ~= 10) then
		Talk(1, "GiveUIForShenmi_Ore", "<#> Số lượng Lễ vật năm Dậu ngươi đưa không đủ rồi!")
		return 
	else
		for i=1,nCount do
			RemoveItemByIndex(GetGiveItemUnit( i ))
		end
		AddItem(6, 1, 398, 1, 1, 1, 1)
		Talk(1, "", "Chúc mừng bạn hợp thành được một khoáng thạch thần bí!")
		Msg2Player("Bạn nhận được một khoáng thạch thần bí ")
		return
	end
end

function onCancel()
end