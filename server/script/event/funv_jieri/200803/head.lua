--制作物品lib
--by 小浪多多
--2007-09-06

tbclassname = {}
tbclassname.DA_START = 0803080000	--开始时间
tbclassname.DA_END 	= 0803162400	--结束时间
tbclassname.LIMIT_LEVEL = 50		--等级限制

tbclassname.tb_content =
{
	sztalk1 = "Lễ quan: Quốc tế phụ nữ ư? Hoạt động đã kết thúc rồi.",
	sztalk2 = "<dec>Lễ quan: Ngày quốc tế phụ nữ 08/03 đã đến rồi, chúc tất cả phụ nữ trong thiên hạ sức khỏe vui vẻ tràn đầy hạnh phúc, hoạt động lần này gồm có:\n    <color=yellow>1.Gói hoa<color>\n        <color=red>(Thời gian hoạt động: từ 08-03-2008 đến 24:00 ngày 16-03-2008)<color>\n    <color=yellow>2.Tặng hoa<color>\n        <color=red>(Thời gian hoạt động: từ 08-03-2008 đến 24:00 ngày 31-03-2008)<color>\n    <color=yellow>3. Nhiệm vụ Bắc Đẩu Lão Nhân.<color>\n        <color=red>(Thời gian hoạt động: từ 08-03-2008 đến 24:00 ngày 16-03-2008)<color> \nTa đây rất vui giúp các vị gói hoa.",
	nselectsum = 2,
	szselect1 = "Ta muốn gói thành bó hoa hồng./#tbclassname:getmakeitemsign(1)",
	szselect2 = "Ta muốn gói thành bó hoa cúc./#tbclassname:getmakeitemsign(2)",
	--szselect3 = "我想做一个普通粽子/#tbclassname:getmakeitemsign(3)",
	--szselect4 = "我想做一个烤猪月饼/#tbclassname:getmakeitemsign(4)",
	--szselect5 = "我想做一个月饼礼盒/#tbclassname:getmakeitemsign(5)",
	szno = "Nhân tiện ghé qua thôi/NoChoice",
	szmakeItemUI = " Đúng! Xin sư phụ trổ tài!/#tbclassname:makeItemUI(%d)",
	szlevel = "Thật đáng tiếc, đẳng cấp không đủ 50, không thể tham gia hoạt động này.",
	szmoney = "Thật đáng tiếc, ngân lượng mang theo không đủ.",
	szpay = "Xin lỗi, bạn vẫn chưa nạp thẻ, không thể gói hoa.",
	szremake = "Trở lại/main",
	szitemfree="Không đủ chỗ trống, hãy sắp xếp lại hành trang.",
}

--制作需要材料
tbclassname.tb_Mareial =
{
	select1 = {
		{G=6,D=1,P=1681,szname="Bó hoa hồng",num=1,nMoney=100000},
		{G=6,D=1,P=1679,szname="Cành hoa hồng",num=10},
		},
	select2 = {
		{G=6,D=1,P=1682,szname="Bó hoa cúc",num=1,nMoney=50000},
		{G=6,D=1,P=1680,szname="Cành hoa cúc",num=10},
		},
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
					sztalkmake = format("Lễ quan: Muốn gói %d<color=red>%s<color>, cần ",
							 	tbtemp[1].num,
							 	tbtemp[1].szname)
			else
				  sztalkmake = format("%s%d <color=red>%s<color>,",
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