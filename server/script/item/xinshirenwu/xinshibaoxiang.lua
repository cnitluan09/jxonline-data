Include("\\script\\lib\\awardtemplet.lua")
-- [stripped post-SHXT] Include("\\script\\vng_event\\change_request_baoruong\\exp_award.lua")

function GetDesc(nItem)
	return ""
end

function main(nItem)
	if (CalcFreeItemCellCount() < 1) then
		Talk(1, "", "<#>Xin hãy sắp xếp lại hành trang ít nhất còn trống 1 ô rồi hãy mở Bảo Rương")
		return 1
	end
	local nCount = CalcItemCount(3, 6, 1, 2744, -1)
	if nCount >= 1 then
		--Fix lỗi không mất chìa khóa như ý khi bỏ trong rương - Modified by DinhHQ -20110812
    		if ConsumeItem(3, 1, 6, 1, 2744, -1) ~= 1 then
    			Msg2Player("Cần có một Chìa Khóa Như Y mới mở được Bảo Rương")
			return 1
    		end
    	--ConsumeEquiproomItem(1, 6, 2812, 1, -1);--扣除信使宝箱
    	local tbAward = 
    	{
    		{szName = "Đồ Phổ Tử Mãng Khôi", tbProp = {6, 1,2714,1,0,0}, nRate = 0.03},
		{szName = "Đồ Phổ Tử Mãng Y", tbProp = {6, 1,2715,1,0,0}, nRate = 0.03},
		{szName = "Đồ Phổ Tử Mãng Yêu Đái", tbProp = {6, 1,2717,1,0,0}, nRate = 0.03},
		{szName = "Đồ Phổ Tử Mãng Hộ Uyển", tbProp = {6, 1,2718,1,0,0}, nRate = 0.07},
		{szName = "Đồ Phổ Tử Mãng Hạng Liên", tbProp = {6, 1,2719,1,0,0}, nRate = 0.02},
		{szName = "Đồ Phổ Tử Mãng Bội", tbProp = {6, 1,2720,1,0,0}, nRate = 0.07},
		{szName = "Đồ Phổ Tử Mãng Hài", tbProp = {6, 1,2716,1,0,0}, nRate = 0.07},
		{szName = "Đồ Phổ Tử Mãng Thượng Giới Chỉ", tbProp = {6, 1,2721,1,0,0}, nRate = 0.01},
		{szName = "Đồ Phổ Tử Mãng Hạ Giới Chỉ", tbProp = {6, 1,2722,1,0,0}, nRate = 0.01},
		{szName = "Đồ Phổ Tử Mãng Khí Giới", tbProp = {6, 1,2723,1,0,0}, nRate = 0.01},
		{szName = "Tử Mãng Lệnh", tbProp = {6, 1,2350,1,0,0}, nRate = 0.01},
		{szName = "Huyền Viên Lệnh", tbProp = {6, 1,2351,1,0,0}, nRate = 0.2},
		{szName="3.000.000 Exp", 
			pFun = function (tbItem, nItemCount, szLogTitle)
				%tbvng_ChestExpAward:ExpAward(3000000, "Tín Sứ Bảo Rương")
			end,
			nRate = 63.34,
		},
		{szName="5.000.000 Exp", 
			pFun = function (tbItem, nItemCount, szLogTitle)
				%tbvng_ChestExpAward:ExpAward(5000000, "Tín Sứ Bảo Rương")
			end,
			nRate = 30,
		},
		{szName="8.000.000 Exp", 
			pFun = function (tbItem, nItemCount, szLogTitle)
				%tbvng_ChestExpAward:ExpAward(8000000, "Tín Sứ Bảo Rương")
			end,
			nRate = 5,
		},
		{szName="12.000.000 Exp", 
			pFun = function (tbItem, nItemCount, szLogTitle)
				%tbvng_ChestExpAward:ExpAward(12000000, "Tín Sứ Bảo Rương")
			end,
			nRate = 1,
		},
		{szName = "Thiên Bảo Khố Lệnh", tbProp = {6, 1,2813,1,0,0}, nRate = 0.1},
    	}
    	
--    	local tbAward2 = {
--    		{szName = "紫蟒盔图谱", tbProp = {6, 1, 2714 , 1, 0 ,0}, nRate = 0.17,},--
--    		{szName = "紫蟒衣图谱", tbProp={6,1,2715,1,0,0}, nRate = 0.17,},--
--    		{szName = "紫蟒靴图谱", tbProp = {6, 1, 2716 , 1, 0 ,0}, nRate = 0.17,},--
--    		{szName = "紫蟒腰带图谱", tbProp = {6, 1, 2717 , 1, 0 ,0}, nRate = 0.17,},--
--    		{szName = "紫蟒护腕图谱", tbProp = {6, 1, 2718 , 1, 0 ,0}, nRate = 0.17,},--
--    		{szName = "紫蟒项链图谱", tbProp = {6, 1, 2719 , 1, 0 ,0}, nRate = 0.17,},--
--    		{szName = "紫蟒佩图谱", tbProp = {6, 1, 2720 , 1, 0 ,0}, nRate = 0.17,},--
--    		{szName = "紫蟒上戒图谱", tbProp = {6, 1, 2721 , 1, 0 ,0}, nRate = 0.17,},--
--    		{szName = "紫蟒下戒图谱", tbProp = {6, 1, 2722 , 1, 0 ,0}, nRate = 0.17,},--
--    		{szName = "紫蟒武器图谱", tbProp = {6, 1, 2723 , 1, 0 ,0}, nRate = 0.17,},--
--    		{szName = "紫晶矿石", tbProp = {6, 1, 30040 , 1, 0 ,0}, nRate = 20,},
--    		{szName = "精炼石", tbProp = {6, 1, 2280 , 1, 0 ,0}, nRate = 20,},
--    		{szName = "紫蟒归元符", tbProp = {6, 1, 2735 , 1, 0 ,0}, nRate = 0.5,},
--    		{szName = "紫蟒鉴定符", tbProp = {6, 1, 2734 , 1, 0 ,0}, nRate = 0.5,},
--    		{szName = "神贵补血丹（小）", tbProp = {6, 1, 2583 , 1, 0 ,0}, nCount = 10, nRate = 27.3,},
--    		{szName = "神贵补血丹（中）", tbProp = {6, 1, 2582 , 1, 0 ,0}, nCount = 10, nRate = 20,},
--    		{szName = "神贵补血丹（大）", tbProp = {6, 1, 2581 , 1, 0 ,0}, nCount = 10, nRate = 10,},
--    	}
    	tbAwardTemplet:GiveAwardByList(tbAward, format("USE %s", "Tín Sứ Bảo Rương"))
    	return
	else
		Msg2Player("Cần có một Chìa Khóa Như Y mới mở được Bảo Rương")
		return 1
	end
end
