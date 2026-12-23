/*
if not AMULET then
	Include ("\\script\\item\\hecheng\\amulet.lua")
end

if not PENDANT then
	Include ("\\script\\item\\hecheng\\pendant.lua")
end

if not RING then
	Include ("\\script\\item\\hecheng\\ring.lua")
end
if not SHOSHI then
	SHOUSHI = 1
end
*/

--========类定义====================================--
--类名：Convert
--作者：yfeng
--创建日期：2005-1-26
--最后修改日期：2005-1-26
--功能叙述：
--	负责计算鸡年神秘礼物升级关系的价值量和用鸡年神秘
--礼物兑换奖品的价值量。以及选择奖品。
--
--成员变量：
--	__gifttabfile：神秘礼物价值量tabfile
--	__bonustabfile：奖品的tabfile
--	__giftWorth：神秘礼物升级的价值量表
--	__bonusWorth：奖品的价值量表
--成员函数：
--	:loadSettings()：载入价值量设定文件。
--	:convert(worth)：用worth换取奖品
--
--用例：
--
--
--
--==================================================--

if not STRING_HEAD then
	Include ("\\script\\lib\\string.lua")
end

if not MEM_HEAD then
	Include ("\\script\\lib\\mem.lua")
end

if not KTABFILE_HEAD then
	Include ("\\script\\class\\ktabfile.lua")
end

if not WORTHANALYSE_HEAD then
	Include ("\\script\\item\\hecheng\\worthanalyse.lua")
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
		self.__gifttabfile = new(KTabFile,"/settings/event/juanzhouhecheng/giftslvlup.txt","GIFT")
		self.__ringtabfile = new(KTabFile,"/settings/event/juanzhouhecheng/ringlist.txt","RING")
		self.__amulettabfile = new(KTabFile,"/settings/event/juanzhouhecheng/amuletlist.txt","AMULET")
		self.__pendanttabfile = new(KTabFile,"/settings/event/juanzhouhecheng/pendantlist.txt","PENDANT")
		self.__pendantWorth = new(WorthAnalyse,80)
		self.__amuletWorth = new(WorthAnalyse,80)
		self.__ringWorth = new(WorthAnalyse,80)
		return
	end,
	
	
--========函数定义==================================--
--函数原形：:convert(worth)
--作者：yfeng
--创建日期：2005-1-26
--最后修改日期：2005-1-26
--功能叙述：
--	由价值量worth计算出玩家将要的到的奖励编号。
--参数：
--	worth：神秘礼物的价值量之和。
--返回值：
--	如果成功，则返回所得到奖励的索引，否则为nil
--用例：
--
--==================================================--
	convertring = function(self,worth,mark)
		for i=1,self.__ringtabfile:getRow() do
			if (tonumber(self.__ringtabfile:getCell("Ngũ Hành",i)) == mark or tonumber(self.__ringtabfile:getCell("Ngũ Hành",i)) == 9) then
				self.__ringWorth:addWorth(i, tonumber(self.__ringtabfile:getCell("Worth",i)), tonumber(self.__ringtabfile:getCell("mID",i)))
			else
				self.__ringWorth:addWorth(i, 0, tonumber(self.__ringtabfile:getCell("mID",i)))
			end
		end
		self.__ringWorth:makeBaseP()
		self.__ringWorth:makeWorthP(worth)
		return self.__ringWorth:getFromWorth()
	end,
	convertpendant = function(self,worth, mark)
		for i=1,self.__pendanttabfile:getRow() do
			if (tonumber(self.__pendanttabfile:getCell("Ngũ Hành",i)) == mark or tonumber(self.__pendanttabfile:getCell("Ngũ Hành",i)) == 9) then
				self.__pendantWorth:addWorth(i, tonumber(self.__pendanttabfile:getCell("Worth",i)), tonumber(self.__pendanttabfile:getCell("mID",i)))
			else
				self.__pendantWorth:addWorth(i, 0, tonumber(self.__pendanttabfile:getCell("mID",i)))
			end
		end
		self.__pendantWorth:makeBaseP()
		self.__pendantWorth:makeWorthP(worth)
		return self.__pendantWorth:getFromWorth()
	end,
	convertamulet = function(self,worth, mark)		
		for i=1,self.__amulettabfile:getRow() do
			if (tonumber(self.__amulettabfile:getCell("Ngũ Hành",i)) == mark or tonumber(self.__amulettabfile:getCell("Ngũ Hành",i)) == 9) then
				self.__amuletWorth:addWorth(i, tonumber(self.__amulettabfile:getCell("Worth",i)), tonumber(self.__amulettabfile:getCell("mID",i)))
			else
				self.__amuletWorth:addWorth(i, 0, tonumber(self.__amulettabfile:getCell("mID",i)))
			end
		end
		self.__amuletWorth:makeBaseP()
		self.__amuletWorth:makeWorthP(worth)
		return self.__amuletWorth:getFromWorth()
	end	 
}

--eg.
Convert:loadSettings()
ringmsg = 
	{
		"Hoàng Ngọc Giới Chỉ",
		"Cảm Lãm Thạch Giới Chỉ",
		"Phù Dung Thạch Giới Chỉ",
		"Phỉ Thúy Giới Chỉ",
		"Thúy Lựu Thạch Giới Chỉ",
		"Tổ Mẫu Lục Giới Chỉ",
		"Hải Lam Bảo Thạch Giới Chỉ",
		"Hồng Bảo Thạch Giới Chỉ",
		"Lam Bảo Thạch Giới Chỉ",
		"Toàn Thạch Giới Chỉ"
	}

pendantmsg = 
	{
		{"Huân Y Hương Nang","Mạt Lị Hương Nang","Nhũ Hương Hương Nang","Lan Hoa Hương Nang","Hợp Hoan Hương Nang","Tử Tô Hương Nang","Trầm Đàn Hương Nang","Tiên Xạ Hương Nang","Già Nam Hương Nang","Long Tiên Hương Nang"},
		{"Du Diên Ngọc Bội ","Kinh Bạch Ngọc Bội ","Đào Hoa Ngọc Bội ","Mai Hoa  Ngọc Bội ","Ngũ Sắc Ngọc Bội ","Thanh Ngọc Ngọc Bội ","Bích Ngọc Ngọc Bội ","Mặc Ngọc Ngọc Bội ","Hoàng Ngọc Ngọc Bội ","Dương Chi Bạch Ngọc"}
	}
	
amuletmsg = 
	{
		{"Đồng Hạng Liên","Ngân Hạng Liên","Kim Hạng Liên","Bạch Kim Hạng Liên","Ngọc Châu Hạng Liên","Lục Tùng Thạch Hạng Liên","Thủy Tinh Hạng Liên ","Khổng Tước Thạch Hạng Liên","Trân Châu Hạng Liên","Toàn Thạch Hạng Liên"},
		{"Lục Tùng Thạch Hộ Thân phù ","San Hô Hộ Thân phù ","Miêu Nhãn Hộ Thân phù ","Hổ Tình Hộ Thân phù ","Thủy Tinh Hộ Thân phù ","Hổ Phách Hộ Thân phù ","Bạch Phỉ Thúy Hộ Thân phù ","Hồng Phỉ Thúy Hộ Thân phù ","Tử Phỉ Thúy Hộ Thân phù ","Lục Phỉ Thúy Hộ Thân phù "}
	}

MAXGIVENUM = 20  --可以给礼物的最大上限
TF_GIFT_WORTH = 3  --giftlvl.txt中worth项的列数

TF_BONUS_WORTH = 3 
TF_BONUS_SEED = 4
TF_BONUS_P1 = 5
TF_BONUS_P2 = 6
TF_BONUS_P3 = 7
TF_BONUS_P4 = 8
TF_BONUS_P5 = 9
TF_BONUS_P6 = 10
TF_BONUS_P7 = 11
TF_BONUS_F = 12



function main()
	Talk(1, "GiveUIForThing", "Hợp thành nhẫn: Mỗi lần bỏ tối đa vào <color=yellow>20<color> lễ vật năm Dậu và một món <color=yellow>vũ khí<color> màu xanh, có thể hợp thành ra đẳng cấp tương ứng, trang sức thuộc tính ngũ hành. Ta càng bỏ nhiều lễ vật năm Dậu vào thuộc tính của nhẫn càng cao.<enter>Cách thức đổi: Vũ khí đổi nhẫn; khăn đội hoặc giày đổi đai thắt; y phục hoặc yêu đái đổi dây chuyền")
end

function GiveUIForThing()
	GiveItemUI("Giao diện hợp thành trang sức","Thanh công cụ phía dưới đặt vào nhiều nhất 20 lễ vật năm dậu và một vũ khí.", "ConvertThing", "onCancel" );
end

function ConvertThing(nCount)
	local worth = 0	--礼物价值量
	local maxCount = 0	--礼物的总数
	local wnum = 0
	local thindex = 0
	if(nCount == 0) then
		Talk(1,"GiveUIForThing","<#> Cái gì cũng không đưa, ngươi muốn làm gì đây!")
		return nil
	end
	for i=1,nCount do
		itemIdx = GetGiveItemUnit( i )
		g, d, p, l, f = GetItemProp(itemIdx)
		if((g ~= 4 or (d < 508 or d > 518)) and (g ~= 0 or (d~=0 and d~=1 and d ~= 2 and d ~= 5 and d ~= 6 and d ~= 7 ))) then --错误道具  --and d~=2 and d~=5 and d~=6 and d~=7
			Talk(1,"GiveUIForThing","<#> Ngươi đưa cho ta cái quái gì thế này?")
			return nil
		end
		if(g == 0 ) then -- 武器装备
		magictype = GetItemMagicAttrib(itemIdx, 1)
			if (not magictype) then
				Talk(1, "GiveUIForThing", "<#> Ngươi đưa ta một vũ khí phải có thuộc tính màu xanh. ")
				return
			end
		if (magictype == 0 ) then
			Talk(1, "GiveUIForThing", "<#> Ngươi đưa ta một vũ khí phải có thuộc tính màu xanh. ")
			return
		end	
			wnum = wnum + 1
			thindex = itemIdx
		else --神秘礼物

		end
	end
	if (wnum > 1) then	--只能放一件装备
		Talk(1, "GiveUIForThing", "<#> Nhiều trang bị quá sao ta làm kịp đây?")
		return nil
	end	
	if (wnum < 1) then
		Talk(1, "GiveUIForThing", "<#> Vũ khí gì cũng không đặt vào sao đổi trang sức đây?")
		return
	end
	gg, dd = GetItemProp(thindex)
	if(gg == 0 and (dd == 0 or dd == 1)) then -- 戒指
		ConvertRing(nCount)
	elseif (gg == 0 and (dd == 2 or dd == 6)) then --颈带
		ConvertAmulet(nCount)
	elseif (gg == 0 and (dd == 7 or dd == 5)) then --腰坠
		ConvertPendant(nCount)
	end
end

function onCancel()
end