function GetDesc(nItem)
	return ""
end

function main(nItem)
	Say("Mở Ngũ Hành Phù sẽ nhận được 4 tấm phù làm giảm năng lực phòng ngự <color=red> Bảo Khố Thủ Hộ Giả <color> Thiên Bảo Khố", 6, 
		"Nhận được 4 Triệt Kim Phù/get_chejinfu",
		"Nhận được 4 Triệt Mộc Phù/get_chemufu", 
		"Nhận được 4 Triệt Thủy Phù/get_cheshuifu", 
		"Nhận được 4 Triệt Hỏa Phù/get_chehuofu", 
		"Nhận được 4 Triệt Thổ Phù/get_chetufu", 
		"Để ta suy nghĩ trước đã/no");
	return 1	
end

function get_chejinfu()
	if (CalcFreeItemCellCount() < 1) then
		Talk(1, "", "<#>Xin hãy sắp xếp lại hành trang ít nhất còn trống 1 ô rồi hãy sử dụng Ngũ Hành Phù")
		return 1
	end
	WriteLog(format("Account:%s[Name:%s] sử dụng Ngũ Hành Phù nhận được 4 Triệt Kim Phù",
				GetAccount(),
				GetName())
			);
	ConsumeEquiproomItem(1, 6, 1, 2806, -1);--扣除五行符
	for i = 1, 4 do
		AddItem(6,1,2807,0,0,0)
	end;
end

function get_chemufu()
	if (CalcFreeItemCellCount() < 1) then
		Talk(1, "", "<#>Xin hãy sắp xếp lại hành trang ít nhất còn trống 1 ô rồi hãy sử dụng Ngũ Hành Phù")
		return 1
	end
	WriteLog(format("Account:%s[Name:%s] sử dụng Ngũ Hành Phù nhận được 4 Triệt Mộc Phù",
				GetAccount(),
				GetName())
			);
	ConsumeEquiproomItem(1, 6, 1, 2806, -1);--扣除五行符
	for i = 1, 4 do
		AddItem(6,1,2808,0,0,0)
	end;
end

function get_cheshuifu()
	if (CalcFreeItemCellCount() < 1) then
		Talk(1, "", "<#>Xin hãy sắp xếp lại hành trang ít nhất còn trống 1 ô rồi hãy sử dụng Ngũ Hành Phù")
		return 1
	end
	WriteLog(format("Account:%s[Name:%s] sử dụng Ngũ Hành Phù nhận được 4 Triệt Thủy Phù",
				GetAccount(),
				GetName())
			);
	ConsumeEquiproomItem(1, 6, 1, 2806, -1);--扣除五行符
	for i = 1, 4 do
		AddItem(6,1,2809,0,0,0)
	end;
end

function get_chehuofu()
	if (CalcFreeItemCellCount() < 1) then
		Talk(1, "", "<#>Xin hãy sắp xếp lại hành trang ít nhất còn trống 1 ô rồi hãy sử dụng Ngũ Hành Phù")
		return 1
	end
	WriteLog(format("Account:%s[Name:%s] sử dụng Ngũ Hành Phù nhận được 4 Triệt Hỏa Phù",
				GetAccount(),
				GetName())
			);
	ConsumeEquiproomItem(1, 6, 1, 2806, -1);--扣除五行符
	for i = 1, 4 do
		AddItem(6,1,2810,0,0,0)
	end;
end

function get_chetufu()
	if (CalcFreeItemCellCount() < 1) then
		Talk(1, "", "<#>Xin hãy sắp xếp lại hành trang ít nhất còn trống 1 ô rồi hãy sử dụng Ngũ Hành Phù")
		return 1
	end
	WriteLog(format("Account:%s[Name:%s] sử dụng Ngũ Hành Phù nhận được 4 Triệt Thổ Phù",
				GetAccount(),
				GetName())
			);
	ConsumeEquiproomItem(1, 6, 1, 2806, -1);--扣除五行符
	for i = 1, 4 do
		AddItem(6,1,2811,0,0,0)
	end;
end

function no()
end
