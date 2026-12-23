-- 文件名　：jinengmiji_90.lua
-- 创建者　：wangjingjun
-- 内容　　：各门派的秘籍， 可以学习90级技能
-- 创建时间：2011-07-12 15:59:01

Include("\\script\\dailogsys\\dailogsay.lua")
--（少林0 天王1  唐门2  五毒3   峨眉4  翠烟5   丐帮6   天忍7   武当8   昆仑9）
sbook_list =
{	-- 格式：{技能ID, 技能等级, 帮派ID, 所需级别, 技能书名称, 技能名称}
	[2959] = {	
		{318, 1, 0, 90, "Thiếu Lâm Mật Tịch", "Thiếu Lâm Chưởng Pháp - Đạt Ma Độ Giang"},
		{319, 1, 0, 90, "Thiếu Lâm Mật Tịch", "Thiếu Lâm Côn Pháp - Hoành Tảo Thiên Quân"},
		{321, 1, 0, 90, "Thiếu Lâm Mật Tịch", "Thiếu Lâm Dao Pháp - Vô Tướng Trảm"},
	},
	[2960] = {	
		{322, 1, 1, 90, "Thiên Vương Mật Tịch", "Thiên Vương Đao Pháp - Phá Thiên Trảm"},
		{323, 1, 1, 90, "Thiên Vương Mật Tịch", "Thiên Vương Thương Pháp - Truy Tinh Trục Nguyệt"},
		{325, 1, 1, 90, "Thiên Vương Mật Tịch", "Thiên Vương Chùy Pháp - Truy Phong Quyết"},
	},
	[2961] = {	 
		{339, 1, 2, 90, "Đường Môn Mật Tịch ", "Đường Môn Phi Đao - Nhiếp Hồn Nguyệt ảnh"},
		{302, 1, 2, 90, "Đường Môn Mật Tịch ", "Đường Môn Tụ Tiễn - Bạo Vũ Lê Hoa"},
		{342, 1, 2, 90, "Đường Môn Mật Tịch ", "Đường Môn Phi Tiêu - Cửu Cung Phi Tinh"},
		{351, 1, 2, 90, "Đường Môn Mật Tịch ", "Đường môn Hảm Tĩnh - Loạn Hoàn Kích"},
	},
	[2962] = {	 
		{353, 1, 3, 90, "Ngũ Độc Mật Tịch", "Ngũ Độc Chưởng Pháp - Âm Phong Thực Cốt"},
		{355, 1, 3, 90, "Ngũ Độc Mật Tịch", "Ngũ Độc Đao Pháp - Huyển Âm Trảm"},
		{390, 1, 3, 90, "Ngũ Độc Mật Tịch", "Ngũ Độc Nhiếp Tâm Thuật - Đoạn Cân Hủ Cốt"},
	},
	[2963] = {	 
		{328, 1, 4, 90, "Nga Mi Mật Tịch", "Nga My Kiếm Pháp - Tam Nga Tễ Tuyết"},
		{380, 1, 4, 90, "Nga Mi Mật Tịch", "Nga My Chưởng Pháp - Phong Sương Toái ảnh"},
		{332, 1, 4, 90, "Nga Mi Mật Tịch", "Nga Mi Phổ Độ - Phổ Độ Chúng Sinh"},
	},
	[2964] = {	 
		{336, 1, 5, 90, "Thúy Yên Mật Tịch", "Thúy Yên Đạo Pháp - Băng Tung Vô ảno"},
		{337, 1, 5, 90, "Thúy Yên Mật Tịch", "Thúy Yên Song Đao - Băng Tâm Tiên Tử"},
	},
	[2965] = {	 
		{357, 1, 6, 90, "Cái Bang Mật Tịch", "Cái Bang Chưởng Pháp - Phi Long Tại Thiên"},
		{359, 1, 6, 90, "Cái Bang Mật Tịch", "Cái Bang Côn Pháp - Thiên Hạ Vô Cẩu"},
	},
	[2966] = {	 
		{361, 1, 7, 90, "Thiên Nhẫn Mật Tịch", "Thiên Nhẫn Mâu Pháp - Vân Long Kích"},
		{362, 1, 7, 90, "Thiên Nhẫn Mật Tịch", "Thiên Nhẫn Đao Pháp - Thiên Ngoại Lưu Tinh"},
		{391, 1, 7, 90, "Thiên Nhẫn Mật Tịch", "Thiên Nhẫn Chú Thuật - Nhiếp Hồn Loạn Tâm"},
	},
	[2967] = {	 
		{365, 1, 8, 90, "Võ Đang Mật Tịch ", "Võ Đang Chưởng Pháp - Thiên Địa Vô Cực"},
		{368, 1, 8, 90, "Võ Đang Mật Tịch ", "Võ Đang Kiếm Pháp - Nhân Kiếm Hợp Nhất"},
	},
	[2968] = {	 
		{372, 1, 9, 90, "Côn Lôn Mật Tịch", "Côn Lôn Ngự Phong - Ngạo Tuyết Tiêu Phong"},
		{375, 1, 9, 90, "Côn Lôn Mật Tịch", "Côn Lôn Ngự Lôi - Lôi Động Cửu Thiên"},
		{394, 1, 9, 90, "Côn Lôn Mật Tịch", "Côn Lôn Ngự Tâm - Túy Tiên Tá Cốt"},
	},
}

function LearnSkillByBook(index, list, nItemIndex, nPlayerIndex)

	if(GetLastFactionNumber() ~= list[index][3]) then							-- 不是指定门派
		Msg2Player("Bạn cầm lấy "..list[index][5].."Nghiên cứu cả nửa ngày, kết quả cũng không lĩnh ngộ được gì ")
		return 1
	end
	if(GetLevel() < list[index][4]) then							-- 但未到指定级别
		Msg2Player("Bạn cầm lấy "..list[index][5].."Nghiên cứu cả nửa ngày, kết quả lĩnh ngộ rất ít. ")
		return 1
	end
	if(HaveMagic(list[index][1]) ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn đã cầm "..list[index][5].."Nghiền tới ngẫm lui, nhưng cũng không học được gì trong đó ")
		return 1
	end
	
	-- 判断当前的物品是否为少林秘籍，是则先删除，后增加技能
	if CallPlayerFunction(nPlayerIndex, IsMyItem, nItemIndex) ~= 1 then
		return 
	end
	if CallPlayerFunction(nPlayerIndex, RemoveItemByIndex, nItemIndex) ~= 1 then
		WriteLog("Hủy Bỏ Thiếu Lâm Mật Tịch thất bại")
		return 
	end
	
	AddMagic(list[index][1], list[index][2])										-- 学会技能

	WriteLog(date("%H%M%S")..": Tài khoản:"..GetAccount()..", nhân vật:"..GetName()..", Sử dụng: "..list[index][5].."Đã học được: "..list[index][6]);
	Msg2Player("Đã học được kỹ năng "..list[index][6].."'. ")
	return 0
end

function selectskill(list, nItemIndex, nPlayerIndex)
	local szTitle = "Đại hiệp muốn học loại kỹ năng nào"
	local tbOpt = {}
	for index,v in list do
		tinsert(tbOpt, {v[6], LearnSkillByBook, {index, list, nItemIndex, PlayerIndex}})
	end
	tinsert(tbOpt, {"Để ta suy nghĩ lại", cancel})
	CreateNewSayEx(szTitle, tbOpt)
end

function main(nItemIndex)
	Genre, DetailType, Particular=GetItemProp(nItemIndex)
	selectskill(sbook_list[Particular], nItemIndex, PlayerIndex)
	return 1
end
