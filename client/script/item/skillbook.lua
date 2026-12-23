-- 技能

-- ItemParticular={MagicID,IniLevel, NeedFaction, BookName, SkillName}
sbook_list = 
	{
		[27]={302, 1,"tangmen", "'Tụ Tiễn thuật. Bạo Vũ Lê Hoa' ", 	"Bạo Vũ Lê Hoa"},
		[28]={351, 0,"tangmen", "'Hãm Tĩnh thuật. Loạn Hoàn Kích' ", 	"Loạn Hoàn Kích"},
		[33]={365, 1,"wudang", "Thái Cực Quyền Phổ- Quyển 3 ", 	"Thiên Địa Vô Cực "},
		[34]={368, 1,"wudang", "'Thái Cực Kiếm Phổ. Quyển 2' ", 	"Nhân Kiếm Hợp Nhất  "},	
		[35]={361, 1,"tianren", "'Vân Long Kích. Mâu pháp' ", 	"Vân Long Kích"},	
		[36]={362, 1,"tianren", "'Lưu Tinh. Đao pháp' ", 	"Thiên Ngoại Lưu Tinh"},
		[37]={325, 1,"tianwang", "'Thiên Vương Chùy Pháp. Quyển 1' ",	"Truy Phong Quyết "},
		[38]={323, 1,"tianwang", "Thiên Vương Thương pháp- Quyển 2 ", 	"Truy Tinh Trục Nguyệt "},
		[39]={322, 1,"tianwang", "Thiên Vương Đao pháp - Quyển 3 ",	"Phá Thiên Trảm "},
		[40]={336, 1,"cuiyan", "'Thúy Yên Đao pháp' ", 		"Băng Tung Vô ảnh "},
		[41]={337, 1,"cuiyan", "'Thúy Yên Song đao' ", 		"Băng Tâm Tiên Tử  "},
		[42]={328, 1,"emei", "'Diệt Kiếm Mật Tịch' ", 	"Tam Nga Tề Tuyết "},
		[43]={380, 1,"emei", "'Nga Mi Phật Quang Chưởng Mật Tịch' ",	"Phong Sương Toái ảnh "},
		[45]={339, 1,"tangmen", "'Phi Đao thuật. Nhiếp Hồn Nguyệt ảnh' ", 	"Nhiếp Hồn Nguyệt ảnh"},
		[46]={342, 1,"tangmen", "'Phi Tiêu thuật. Cửu Cung Phi Tinh' ", 	"Cửu Cung Phi Tinh"},
		[47]={353, 1,"wudu", "'Ngũ Độc Chưởng Pháp. Quyển 1' ", 	"Âm Phong Thực Cốt "},
		[48]={355, 1,"wudu", "'Ngũ Độc Đao pháp. Quyển 2' ", 	"Huyền Âm Trảm "},
		[49]={390, 0,"wudu", "'Ngũ Độc Nhiếp Tâm thuật. Quyển 3' ", 	"Đoạn Cân Hủ Cốt "},
		[50]={372, 1,"kunlun", "'Ngự Phong thuật' ", 	"Ngạo Tuyết Tiêu Phong "},
		[51]={375, 1,"kunlun", "'Ngự Lôi thuật' ", 	"Lôi động Cửu Thiên "},	
		[52]={394, 0,"kunlun", "'Ngự Tâm thuật' ", 	"Túy Tiên Tá Cốt"},	
		[53]={391, 0,"tianren", "Nhiếp Hồn - Trước Chú ", 		"Nhiếp Hồn Loạn Tâm "},
		[54]={357, 1,"gaibang", "'Cái Bang Chưởng Pháp' ", 	"Phi Long Tại Thiên "},
		[55]={359, 1,"gaibang", "Cái Bang Côn Pháp ", 	"Thiên Hạ Vô Cẩu "},	
		[56]={318, 1,"shaolin", "'Thiếu Lâm Quyền Pháp. Quyển 1' ", 	"Đạt Ma Độ Giang"},
		[57]={319, 1,"shaolin", "'Thiếu Lâm Côn pháp. Quyển 2' ", 	"Hoành Tảo Lục Hợp"},		
		[58]={321, 1,"shaolin", "'Thiếu Lâm Đao pháp. Quyển 3' ", 	"Vô Tướng Trảm "},	
		[59]={332, 0,"emei", "'Phổ Độ Mật Tịch' ",	"Phổ Độ Chúng Sinh "},
	};

function LearnSkillByBook(index)
	party = GetLastAddFaction()
	skill = HaveMagic(sbook_list[index][1])
	if(party ~= sbook_list[index][3]) then							-- 不是指定门派
		Msg2Player("Bạn cầm lấy "..sbook_list[index][4].."Nghiên cứu cả nửa ngày, kết quả cũng không lĩnh ngộ được gì ")
		return 1
	end
	if(GetLevel() < 80) then							-- 但未到80级
		Msg2Player("Bạn cầm lấy "..sbook_list[index][4].."Nghiên cứu cả nửa ngày, kết quả lĩnh ngộ rất ít. ")
		return 1
	end
	if(skill ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn đã cầm "..sbook_list[index][4].."Nghiền tới ngẫm lui, nhưng cũng không học được gì trong đó ")
		return 1
	end

	AddMagic(sbook_list[index][1],sbook_list[index][2])										-- 学会技能
	
	WriteLog(date("%H%M%S")..": Tài khoản:"..GetAccount()..", nhân vật:"..GetName()..", Sử dụng: "..sbook_list[index][4].."Đã học được: "..sbook_list[index][5]);
	Msg2Player("Đã học được kỹ năng "..sbook_list[index][5].."'. ")
	return 0
end

function main(sel)
	Genre, DetailType, Particular=GetItemProp(sel)
	return LearnSkillByBook(Particular);
end
