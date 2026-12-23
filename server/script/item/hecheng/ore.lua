if not STRING_HEAD then
	Include ("\\script\\lib\\string.lua")
end

if not KTABFILE_HEAD then
	Include ("\\script\\class\\ktabfile.lua")
end

Convert = {
--========函数定义==================================--
--函数原形：:loadSettings()
--作者：yfeng
--创建日期：2005-1-26
--最后修改日期：2005-1-26
--功能叙述：
--	载入配置文件并进行价值量的计算。该函数首先载入
--settings/event/chinesenewyear/giftlvlup.txt和
--settings/event/chinesenewyear/bounslist.txt文件，
--然后根据这两份文件分别计算神秘礼物升级的价值量表和
--神秘礼物兑换奖品的价值量表。
--参数：
--	无
--返回值：
--	无
--用例：
--
--
--
--==================================================--
	loadSettings = function(self)
		self.__oretabfile = new(KTabFile,"/settings/item/004/itemvalue/ore.txt","ORE")
	end	
}

MAXGIVENUM = 50  --可以给最大上限
TF_ORE_WORTH = 2

Convert:loadSettings()

--========函数定义==================================--
--函数原形：ComputeWorth(nCount)
--作者：yfeng
--创建日期：2005-1-26
--最后修改日期：2005-1-26
--功能叙述：
--	根据给与界面的物品，计算出其价值量。
--参数：
--	nCount：给与界面中物件的总数
--返回值：
--	成功则返回价值量，否则返回nil
--用例：
--	无
--==================================================--
function ComputeWorth(nCount)
	local worth = 0	--礼物价值量
	local maxCount = 0	--礼物的总数
	local mark = 0

	if(nCount == 0) then
		Talk(1,"GiveUIForOre","<#> Cái gì cũng không bỏ vào, sao hợp thành đây?")
		return nil
	end
	for i=1,nCount do
		local itemIdx = GetGiveItemUnit(i)
		local g,d,p,lvl = GetItemProp(itemIdx)

		if (mark ~= 0) then
			if (mark ~= lvl) then

				Talk(1,"GiveUIForOre","<#> Ngươi bỏ cái quái gì thế? Đẳng cấp không giống nhau gì hết!")
				return nil
			end
		end
		mark = lvl

		if (lvl > 4) then
			Talk(1, "GiveUIForOre", "<#> Huyền Tinh Khoáng Thạch của ngươi bỏ vào đẳng cấp quá cao, không nằm trong phạm vi năng lực của ta.")
			return nil
		end
		if(g ~= 6 or p ~= 147) then --错误道具
			Talk(1, "GiveUIForOre", "<#> Ngươi bỏ cái quái gì thế? Có phải Huyền Tinh Khoáng Thạch không?")
			return nil
		end
		function checkGiftCount(idx,count)  --检测神秘道具的数量
			local num = GetItemStackCount(idx)
			if(count + num > MAXGIVENUM) then -- 数量太多
				Talk(1,"GiveUIForOre","<#> Ngươi bỏ cái quái gì vô vậy?")
				return nil
			end
			return num
		end
		local num = checkGiftCount(itemIdx,maxCount)
		if(not num) then
			return nil
		else
			maxCount = maxCount + num
			worth = worth + num * tonumber(Convert.__oretabfile:getCell(TF_ORE_WORTH,lvl))
		end

	end

	return worth, mark
end
--========函数定义==================================--
--函数原形：GiveUIForOre()
--作者：yfeng
--创建日期：2005-1-27
--最后修改日期：2005-1-27
--功能叙述：
--	打开给与界面，用于合成鸡年神秘礼物。被礼官的对话
--调用。
--参数：
--	无
--返回值：
--	无
--用例：
--	无
--==================================================--
function GiveUIForOre()
	GiveItemUI("Hợp thành Huyền Tinh Khoáng Thạch","Đem tối đa 50 viên Huyền Tinh Khoáng Thạch có đẳng cấp giống nhau đặt vào thanh vật phẩm thì có thể hợp thành ra số lượng Huyền Tinh Khoáng Thạch cấp cao hơn tương ứng.", "OreLevelUp", "onCancel" );
end

--========函数定义==================================--
--函数原形：OreLevelUp(nCount)
--作者：yfeng
--创建日期：2005-1-26
--最后修改日期：2005-1-26
--功能叙述：
--	玩家选择升级神秘物品之后，弹出给与界面，此函数为
--该给与界面点击确定按钮之后的回调函数。
--参数：
--	给与界面中道具物品的总数，该数量不计算叠加的数量。
--返回值：
--	无
--用例：
--	无
--==================================================--
function OreLevelUp(nCount)
	local worth, lvl = ComputeWorth(nCount)
	if(not worth) then return end
	--已经得到合理的价值量，删除所有物品，选择对应的特殊神秘礼物
	local num, worth2 = ConvertWorth(worth, lvl)
	local lvl2 = lvl + 1
	
	for i=1,nCount do
		RemoveItemByIndex(GetGiveItemUnit( i ))
	end
	if (num < 1) then
		Talk(1, "", "Hừ! Lại thất bại nữa rồi, đem ít Huyền Tinh Khoáng Thạch hợp thành cấp cao có vẻ nguy hiểm đấy!")
		return
	end

	if(not num) then  --失败，没有选出任何东西
		Talk(1,"","<#> Thất bại rồi àh! Liên hệ GM đi! Ta cũng không biết giải quyết sao nữa!")
		print("Error: the number of ore is non.")
		return
	end
	
	AddStackItem(num, 6, 1, 147, lvl2, 1, 1, 1)
	WriteLog(date("%H%M%S")..": Tài khoản"..GetAccount()..", nhân vật"..GetName()..
					", sử dụng"..worth.."Giá trị "..lvl.." Huyền Tinh Khoáng Thạch, hợp thành ra"..
					num.."cái"..lvl2.." Huyền Tinh Khoáng Thạch, hệ thống nhận được"..
					worth-worth2.."Giá trị còn thừa lại.")
	Talk(1, "", "Bạn đã hợp thành ra <color=yellow>"..num.."<color> <color=yellow>"..lvl2.."<color> Huyền Tinh Khoáng Thạch ")
	Msg2Player("Bạn đạt được"..num.." viên Huyền Tinh Khoáng Thạch")
	return
end

function ConvertWorth(worth, lvl)
	local lvlworth = tonumber(Convert.__oretabfile:getCell(TF_ORE_WORTH,lvl + 1))
	count = floor(worth / lvlworth)
	value = count * tonumber(Convert.__oretabfile:getCell(TF_ORE_WORTH,lvl + 1))
	if ( random( lvlworth) < (worth - value) and (worth - value) ~= 0) then
		count = count + 1
	end
	return count, value
end


function main()
	Talk(1, "GiveUIForOre", "Hợp thành Huyền Tinh Khoáng Thạch cấp cao: Mỗi lần bỏ tối đa vào <color=yellow>50<color> viên <color=yellow>đẳng cấp giống nhau<color>, thì có thể hợp thành ra Huyền Tinh Khoáng Thạch cấp cao hơn. Nhưng tối đa chỉ hợp thành ra được Huyền Tinh Khoáng Thạch cấp <color=yellow>5<color> thôi.")
	return
end

function onCancel()
end