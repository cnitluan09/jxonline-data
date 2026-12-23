Include("\\script\\dailogsys\\dailogsay.lua");

SET_EQUIPFACTION = {
	[1] = {
		["Thiếu Lâm (quyền)"] = {
			{szName="Mộng Long Chính Hồng Tăng Mão", nID=1},
			{szName="Mộng Long Kim Ti Chính Hồng Cà Sa", nID=2},
			{szName="Mộng Long Huyền Ti Phát đái", nID=3},
			{szName="Mộng Long Phật Pháp Huyền Bội", nID=4},
			{szName="Mộng Long Đạt Ma Tăng hài", nID=5},
		},
		
		["Thiếu Lâm (côn)"] = {
			{szName="Phục Ma Tử Kim Côn", nID=6},
			{szName="Phục Ma Huyền Hoàng Cà Sa", nID=7},
			{szName="Phục Ma Ô Kim Nhuyễn Điều", nID=8},
			{szName="Phục Ma Phật Tâm Nhuyễn Khấu", nID=9},
			{szName="Phục Ma Phổ Độ Tăng Hài", nID=10},
		},

		["Thiếu Lâm (đao)"] = {
			{szName="Tứ Không Giáng Ma Giới Đao", nID=11},
			{szName="Tứ Không Tử Kim Cà Sa", nID=12},
			{szName="Tứ Không Hộ pháp Yêu Đái", nID=13},
			{szName="Tứ Không Nhuyễn Bì Hộ Uyển", nID=14},
			{szName="Tứ Không Giới Luật Pháp Giới", nID=15},
		},
	},
	
	[2] = {
		["Thiên Vương (chùy)"] = {
			{szName="Hám Thiên Kim Hoàn Đại Nhãn Thần Chùy", nID=16},
			{szName="Hám Thiên Vũ Thần Tương Kim Giáp", nID=17},
			{szName="Hám Thiên Uy Vũ Thúc yêu Đái", nID=18},
			{szName="Hám Thiên Hổ đầu Khẩn Thúc Uyển", nID=19},
			{szName="Hám Thiên Thừa Long Chiến Ngoa", nID=20},
		},
		
		["Thiên Vương (thương)"] = {
			{szName="Kế Nghiệp Bôn Lôi Toàn Long Thương", nID=21},
			{szName="Kế Nghiệp Huyền Vũ Hoàng Kim Khải", nID=22},
			{szName="Kế Nghiệp Bạch Hổ Vô Song Khấu", nID=23},
			{szName="Kế Nghiệp Hỏa Vân Kỳ Lân Thủ", nID=24},
			{szName="Kế Nghiệp Chu Tước Lăng Vân Ngoa", nID=25},
		},
		
		["Thiên Vương (đao)"] = {
			{szName="Ngự Long Lượng Ngân Bảo Đao", nID=26},
			{szName="Ngự Long Chiến Thần Phi Quải Giáp", nID=27},
			{szName="Ngự Long Thiên Môn Thúc Yêu Hoàn", nID=28},
			{szName="Ngự Long Tấn Phong Hộ Uyển", nID=29},
			{szName="Ngự Long Tuyệt Mệnh Chỉ Hoàn", nID=30},
		},
	},
	
	[3] = {
		["Đường Môn (phi đao)"] = {
			{szName="Băng Hàn Đơn Chỉ Phi Đao", nID=71},
			{szName="Băng Hàn Huyền Y Thúc Giáp", nID=72},
			{szName="Băng Hàn Tâm Tiễn Yêu Khấu", nID=73},
			{szName="Băng Hàn Huyền Thiên Băng Hỏa Bội", nID=74},
			{szName="Băng Hàn Nguyệt ảnh Ngoa", nID=75},
		},
		
		["Đường Môn (tụ tiễn"] = {
			{szName="Thiên Quang Hoa Vũ Mạn Thiên", nID=76},
			{szName="Thiên Quang Định Tâm Ngưng Thần Phù ", nID=77},
			{szName="Thiên Quang Sâm La Thúc Đái", nID=78},
			{szName="Thiên Quang Song Bạo Hàn Thiết Trạc", nID=79},
			{szName="Thiên Quang Thúc Thiên Phược Địa Hoàn", nID=80},
		},
		
		["Đường Môn (phi tiêu)"] = {
			{szName="Sâm Hoang Phi Tinh Đoạt Hồn", nID=81},
			{szName="Sâm Hoang KimTiền Liên Hoàn Giáp", nID=82},
			{szName="Sâm Hoang Hồn Giảo Yêu Thúc", nID=83},
			{szName="Sâm Hoang Huyền Thiết Tương Ngọc Bội", nID=84},
			{szName="Sâm Hoang Tinh Vẫn Phi Lý ", nID=85},
		},
		
		["Đường Môn (bẫy)"] = {
			{szName="Địa Phách Ngũ hành Liên Hoàn Quán", nID=86},
			{szName="Địa Phách Hắc Diệm Xung Thiên Liên", nID=87},
			{szName="Địa Phách Tích Lịch Lôi Hỏa Giới", nID=88},
			{szName="Địa Phách Khấu Tâm trạc", nID=89},
			{szName="Địa Phách Địa Hành Thiên Lý Ngoa", nID=90},
		},
	},
	
	[4] = {
		["Ngũ Độc (chưởng)"] = {
			{szName="U Lung Kim Xà Phát đái", nID=56},
			{szName="U Lung Xích Yết Mật trang", nID=57},
			{szName="U Lung Thanh Ngô Triền yêu", nID=58},
			{szName="U Lung Ngân Thềm Hộ Uyển", nID=59},
			{szName="U Lung Mặc Thù Nhuyễn Lý ", nID=60},
		},
		
		["Ngũ Độc (đao)"] = {
			{szName="Minh ảo Tà Sát Độc Nhận", nID=61},
			{szName="Minh ảo U Độc ám Y", nID=62},
			{szName="Minh ảo Độc Yết Chỉ Hoàn", nID=63},
			{szName="Minh ảo Hủ Cốt Hộ uyển", nID=64},
			{szName="Minh ảo Song Hoàn Xà Hài", nID=65},
		},
		
	[5] = {
		["Nga My (kiếm)"] = {
			{szName="Vô Gian ỷ Thiên Kiếm", nID=31},
			{szName="Vô Gian Thanh Phong Truy Y", nID=32},
			{szName="Vô Gian Phất Vân Ti Đái", nID=33},
			{szName="Vô Gian Cầm Vận Hộ Uyển", nID=34},
			{szName="Vô Gian Bạch Ngọc Bàn Chỉ", nID=35},
		},
		
		["Nga My (chưởng)"] = {
			{szName="Vô Ma Ma Ni Quán", nID=36},
			{szName="Vô Ma Tử Khâm Cà Sa", nID=37},
			{szName="Vô Ma Băng Tinh Chỉ Hoàn", nID=38},
			{szName="Vô Ma Tẩy Tượng Ngọc Khấu", nID=39},
			{szName="Vô Ma Hồng Truy Nhuyễn Tháp Hài", nID=40},
		},
		
		["Nga My (hỗ trợ)"] = {
			{szName="Vô Trần Ngọc Nữ Tố Tâm Quán", nID=41},
			{szName="Vô Trần Thanh Tâm Hướng Thiện Châu", nID=42},
			{szName="Vô Trần Từ Bi Ngọc Ban Chỉ", nID=43},
			{szName="Vô Trần Phật Tâm Từ Hữu Yêu Phối", nID=44},
			{szName="Vô Trần Phật Quang Chỉ Hoàn", nID=45},
		},
	},
	
	[6] = {
		["Thúy Yên (đao)"] = {
			{szName="Tê Hoàng Phụng Nghi Đao", nID=46},
			{szName="Tê Hoàng Tuệ Tâm Khinh Sa Y", nID=47},
			{szName="Tê Hoàng Phong Tuyết Bạch Vân Thúc Đái", nID=48},
			{szName="Tê Hoàng Băng Tung Cẩm Uyển", nID=49},
			{szName="Tê Hoàng Thúy Ngọc Chỉ Hoàn", nID=50},
		},

		["Thúy Yên (song đao)"] = {
			{szName="Bích Hải Uyên Ương Liên Hoàn Đao", nID=51},
			{szName="Bích Hải Hoàn Châu Vũ Liên", nID=52},
			{szName="Bích Hải Hồng Linh Kim Ti Đái", nID=53},
			{szName="Bích Hải Hồng Lăng Ba", nID=54},
			{szName="Bích Hải Khiên Tế Chỉ Hoàn", nID=55},
		},
		
	},
		
		["Ngũ Độc (bùa)"] = {
			{szName="Chú Phược Phá giáp đầu hoàn", nID=66},
			{szName="Chú Phược Diệt Lôi Cảnh Phù ", nID=67},
			{szName="Chú Phược U ảo Chỉ Hoàn", nID=68},
			{szName="Chú Phược Xuyên Tâm Độc Uyển", nID=69},
			{szName="Chú Phược Băng Hỏa Thực Cốt Ngoa", nID=70},
		},
	},
	
	
	[7] = {
		["Cái Bang (chưởng)"] = {
			{szName="Đồng Cừu Phi Long Đầu hoàn", nID=91},
			{szName="Đồng Cừu Giáng Long Cái Y", nID=92},
			{szName="Đồng Cừu Tiềm Long Yêu Đái", nID=93},
			{szName="Đồng Cừu Kháng Long Hộ Uyển", nID=94},
			{szName="Đồng Cừu Kiến Long Ban Chỉ ", nID=95},
		},
		
		["Cái Bang (bổng)"] = {
			{szName="Địch Khái Lục Ngọc Trượng", nID=96},
			{szName="Địch Khái Cửu Đại Cái Y", nID=97},
			{szName="Địch Khái Triền Mãng yêu đái", nID=98},
			{szName="Địch Khái Cẩu Tích Bì Hộ uyển", nID=99},
			{szName="Địch Khái Thảo Gian Thạch giới", nID=100},
		},
	},
	
	[8] = {
		["Thiên Nhẫn (kích)"] = {
			{szName="Ma Sát Quỷ Cốc U Minh Thương", nID=101},
			{szName="Ma Sát Tàn Dương ảnh Huyết Giáp", nID=102},
			{szName="Ma Sát Xích Ký Tỏa Yêu Khấu", nID=103},
			{szName="Ma Sát Cử Hỏa Liêu Thiên uyển", nID=104},
			{szName="Ma Sát Vân Long Thổ Châu giới", nID=105},
		},
		
		["Thiên Nhẫn (đao)"] = {
			{szName="Ma Hoàng Kim Giáp Khôi", nID=106},
			{szName="Ma Hoàng án Xuất Hổ Hạng Khuyên", nID=107},
			{szName="Ma Hoàng Khê Cốc Thúc yêu đái", nID=108},
			{szName="Ma Hoàng Huyết Y Thú Trạc", nID=109},
			{szName="Ma Hoàng Đăng Đạp Ngoa", nID=110},
		},
		
		["Thiên Nhẫn (bùa)"] = {
			{szName="Ma Thị Liệt Diệm Quán Miện", nID=111},
			{szName="Ma Thị Lệ Ma Phệ Tâm Liên", nID=112},
			{szName="Ma Thị Nghiệp Hỏa U Minh Giới", nID=113},
			{szName="Ma Thị Huyết Ngọc Thất Sát Bội", nID=114},
			{szName="Ma Thị sơn  Hải Phi Hồng Lý ", nID=115},
		},
	},
	
	[9] = {
		["Võ Đang (quyền)"] = {
			{szName="Lăng Nhạc Thái Cực Kiếm", nID=116},
			{szName="Lăng Nhạc Vô Ngã đạo bào", nID=117},
			{szName="Lăng Nhạc Nộ Lôi Giới", nID=118},
			{szName="Lăng Nhạc Vô Cực Huyền Ngọc Bội", nID=119},
			{szName="Lăng Nhạc Thiên Địa Huyền Hoàng giới", nID=120},
		},
		
		["Võ Đang (kiếm)"] = {
			{szName="Cập Phong Chân Vũ Kiếm", nID=121},
			{szName="Cập Phong Tam Thanh Phù ", nID=122},
			{szName="Cập Phong Huyền Ti Tam Đoạn cẩm", nID=123},
			{szName="Cập Phong Thúy Ngọc Huyền Hoàng Bội", nID=124},
			{szName="Cập Phong Thanh Tùng Pháp giới", nID=125},
		},
	},
	
	[10] = {
		["Côn Lôn (đao)"] = {
			{szName="Sương Tinh Thiên Niên Hàn Thiết", nID=126},
			{szName="Sương Tinh Ngạo Sương đạo bào", nID=127},
			{szName="Sương Tinh Thanh Phong Lũ đái", nID=128},
			{szName="Sương Tinh Thiên Tinh Băng Tinh thủ ", nID=129},
			{szName="Sương Tinh Phong Bạo chỉ hoàn", nID=130},
		},
		
		["Côn Lôn (sét)"] = {
			{szName="Lôi Khung Hàn Tung Băng Bạch quan", nID=131},
			{szName="Lôi Khung Thiên Địa Hộ phù ", nID=132},
			{szName="Lôi Khung Phong Lôi Thanh Cẩm đái", nID=133},
			{szName="Lôi Khung Linh Ngọc Uẩn Lôi", nID=134},
			{szName="Lôi Khung Cửu Thiên Dẫn Lôi giới", nID=135},
		},
		
		["Côn Lôn (bùa)"] = {
			{szName="Vụ ảo Bắc Minh Đạo quán", nID=136},
			{szName="Vụ ảo Ki Bán phù chú ", nID=137},
			{szName="Vụ ảo Thúc Tâm chỉ hoàn", nID=138},
			{szName="Vụ ảo Thanh ảnh Huyền Ngọc Bội", nID=139},
			{szName="Vụ ảo Tung Phong Tuyết ảnh ngoa", nID=140},
		},
	},
}

function GetGoldEquipFactionByFaction(nFaction)
	if not (SET_EQUIPFACTION[nFaction]) then
		Talk(1, "Bạn chưa gia nhập môn phái, không thể nhận trang bị.")
	return end
	local szTitle = "Bạn muốn nhận trang bị của loại nào?"
	local tbOpt = {}
	for x, y in SET_EQUIPFACTION[nFaction] do
		tinsert(tbOpt, {x, ChooseKindFaction, {nFaction, x}})
	end
		tinsert(tbOpt, {"Đóng.", no})
	CreateNewSayEx(szTitle, tbOpt)
end

function ChooseKindFaction(nFaction, szKind)
	for i = 1, getn(SET_EQUIPFACTION[nFaction][szKind]) do
		AddGoldItem(0, SET_EQUIPFACTION[nFaction][szKind][i].nID)
	end
	Msg2Player(format("Bạn nhận được 1 bộ "..szKind))
end

function no()
end