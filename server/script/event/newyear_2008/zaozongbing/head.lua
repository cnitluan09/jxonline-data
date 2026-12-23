--制作物品lib
--by 小浪多多
--2007-09-06
newyear2008_makezongzi = {}
tbclassname = newyear2008_makezongzi
tbclassname.TITLE = "Làm bánh chưng"
tbclassname.DA_START = 0802020000	--开始时间
tbclassname.DA_END 	= 2003022400	--结束时间
tbclassname.LIMIT_LEVEL = 50		--等级限制

--月饼制作需要材料
tbclassname.tb_Mareial =
{
	select1 = {
		{G=6,D=1,P=1662,szname="Bánh chưng thượng hạng",num=1,nMoney=0},
		{G=6,D=1,P=1653,szname="Lá bánh",num=4},
		{G=6,D=1,P=1654,szname="Gạo nếp",num=3},
		{G=6,D=1,P=1655,szname="Đậu xanh",num=2},
		{G=6,D=1,P=1656,szname="Thịt heo ",num=1},
		{G=6,D=1,P=1660,szname="Bí quyết làm bánh chưng thượng hạng",num=1},
		},
	select2 = {
		{G=6,D=1,P=1663,szname="Bánh chưng hảo hạng",num=1,nMoney=0},
		{G=6,D=1,P=1653,szname="Lá bánh",num=4},
		{G=6,D=1,P=1654,szname="Gạo nếp",num=3},
		{G=6,D=1,P=1655,szname="Đậu xanh",num=2},
		{G=6,D=1,P=1656,szname="Thịt heo ",num=1},
		{G=6,D=1,P=1661,szname="Bí quyết làm bánh chưng hảo hạng",num=1}
		},
	select3 = {
		{G=6,D=1,P=1664,szname="Bánh chưng thường",num=1,nMoney=20000},
		{G=6,D=1,P=1653,szname="Lá bánh",num=4},
		{G=6,D=1,P=1654,szname="Gạo nếp",num=3},
		{G=6,D=1,P=1655,szname="Đậu xanh",num=2},
		{G=6,D=1,P=1656,szname="Thịt heo ",num=1},
		},
--	select4 = {
--		{G=6,D=1,P=1513,szname="烤猪月饼",num=1,nMoney=200000},
--		{G=6,D=1,P=1503,szname="粉包",num=4},
--		{G=6,D=1,P=1504,szname="糖包",num=4},
--		{G=6,D=1,P=1505,szname="鸡蛋包",num=4},
--		{G=6,D=1,P=1509,szname="猪肉包",num=1},
--		},
--	select5 = {
--		{G=6,D=1,P=1514,szname="月饼礼盒",num=1,nMoney=300000},
--		{G=6,D=1,P=1510,szname="绿豆月饼",num=1},
--		{G=6,D=1,P=1511,szname="莲子月饼",num=1},
--		{G=6,D=1,P=1512,szname="烤鸡月饼",num=1},
--		{G=6,D=1,P=1513,szname="烤猪月饼",num=1},
--		},		
}

tbclassname.tb_content =
{
	sztalk1 = "Thợ bánh: Đang rảnh, dạo này sau ta không có việc gì làm nhỉ!",
	sztalk2 = "Thợ bánh: Thời gian qua thật nhanh, chớp mắt đã đến tết rồi, tay nghề làm bánh chưng của ta vẫn nổi tiếng xưa nay. Mỗi năm đều không ít người đến nhờ ta làm giùm, vị khách quan này chẳng hay muốn làm loại nào?",
	nselectsum = 3,
	szselect1 = format("Ta muốn làm 1 cái %s/#tbclassname:getmakeitemsign(1)",tbclassname.tb_Mareial.select1[1].szname),
	szselect2 = format("Ta muốn làm 1 cái %s/#tbclassname:getmakeitemsign(2)",tbclassname.tb_Mareial.select2[1].szname),
	szselect3 = format("Ta muốn làm 1 cái %s/#tbclassname:getmakeitemsign(3)",tbclassname.tb_Mareial.select3[1].szname),
	szno = "Nhân tiện ghé qua thôi/NoChoice",
	szmakeItemUI = "Đúng! Xin lão bối trổ tài!/#tbclassname:makeItemUI(%d)",
	szlevel = "Thật đáng tiếc, đẳng cấp không đủ 50, không thể tham gia hoạt động này.",
	szmoney = "Thật đáng tiếc, ngân lượng mang theo không đủ.",
	szpay = "Xin lỗi, tài khoản của bạn chưa nạp thẻ, không thể thưởng thức và chế tạo bánh chưng thơm ngon.",
	szremake = "Trở lại/main",
	szitemfree="Không đủ chỗ trống, hãy sắp xếp lại hành trang."
	
}

function tbclassname:funmsg(nsign)
		local szselect = tbclassname:getTaskItemName(nsign)
		local tbtemp = tbclassname.tb_Mareial[szselect]
		local szmsg = format("Chúc mừng bạn đã nhận được %d <color=yellow>%s<color>.",
							 tbtemp[1].num,
							 tbtemp[1].szname)
		return szmsg
end

function tbclassname:funtalkmake(nsign)
	local sztalkmake = tbclassname:funtalkmareial(nsign)
	sztalkmake = format("%s, bạn muốn làm không?",sztalkmake)
	return sztalkmake
end

function tbclassname:funtalkmlimit(nsign)
		local sztalkmake = tbclassname:funtalkmareial(nsign)
		sztalkmake = format("%s thiếu không thể làm. Hình như nguyên liệu làm bánh chưng không đủ.",sztalkmake)
		return sztalkmake
end

function tbclassname:funtalkmareial(nsign)
		local szselect = tbclassname:getTaskItemName(nsign)
		local tbtemp = tbclassname.tb_Mareial[szselect]
		for ni,nitem in tbtemp do
			if ni ==1 then
					sztalkmake = format("Thợ bánh: Muốn làm %d cái <color=red>%s<color>, cần ",
							 	tbtemp[1].num,
							 	tbtemp[1].szname)
			else
				  sztalkmake = format("%s%d cái <color=red>%s<color>, ",
						  	sztalkmake,
						  	tbtemp[ni].num,
						  	tbtemp[ni].szname)
			end
		end
		if tbtemp[1].nMoney > 0 then
					sztalkmake = format("%s<color=red>%d<color>,",
							sztalkmake,
							tbtemp[1].nMoney)
		end
		return sztalkmake
end

function tbclassname:check_event_date()
	local ndate = tonumber(GetLocalDate("%y%m%d%H%M"))
	if ( ( ndate > tbclassname.DA_START ) and ( ndate < tbclassname.DA_END ) ) then
		return 1
	end
	return 0
end

function tbclassname:check_level()		--判断等级
	if GetLevel() < tbclassname.LIMIT_LEVEL then
		return 0
	end 
	return 1
end

function tbclassname:check_money(nsign)		--判断钱
	szselect = tbclassname:getTaskItemName(nsign)
	if GetCash() < tbclassname.tb_Mareial[szselect][1].nMoney then
		return 0
	end
	return 1
end

function tbclassname:check_pay()		--判断充值用户
	if GetExtPoint(0) <= 0 then
		return 0
	end 
	return 1
end

function tbclassname:pack(...)
	return arg
end

function tbclassname:getTaskItemName(nsign)		--获得tb类别名
	return format("select%s",nsign)
end

function tbclassname:checkFreeCount(ncount) --判断身上剩余格数
	if CalcFreeItemCellCount() < ncount then
		return 0
	end
	return 1
end