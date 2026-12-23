IncludeLib("ITEM")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")
IncludeLib("TASKSYS")
Include("\\script\\global\\signet_head.lua")
Include("\\script\\missions\\basemission\\lib.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\lib\\objbuffer_head.lua")
Include("\\script\\task\\system\\task_string.lua");
IncludeLib("LEAGUE")
IncludeLib("ITEM")
Include("\\script\\lib\\droptemplet.lua")
Include("\\script\\lib\\progressbar.lua")

local tbNewItemAwardMP = 
{
	[4879]={	
		{szName="Hám Thiên Kim Hoàn Đại Nhãn Thần Chùy",tbProp={0,16},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Hám Thiên Vũ Thần Tương Kim Giáp",tbProp={0,17},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Kế Nghiệp Bôn Lôi Toàn Long thương",tbProp={0,21},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Kế Nghiệp Huyền Vũ Hoàng Kim Khải",tbProp={0,22},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Ngự Long Lượng Ngân Bảo đao",tbProp={0,26},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Ngự Long Chiến Thần Phi Quải giáp",tbProp={0,27},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Hám Thiên Uy Vũ Thúc yêu đái",tbProp={0,18},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Kế Nghiệp Bạch Hổ Vô Song khấu",tbProp={0,23},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Ngự Long Thiên Môn Thúc Yêu hoàn",tbProp={0,28},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Hám Thiên Hổ đầu Khẩn Thúc Uyển",tbProp={0,19},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Kế Nghiệp HỏaVân Kỳ Lân Thủ ",tbProp={0,24},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Ngự Long Tấn Phong Hộ yển",tbProp={0,29},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Hám Thiên Thừa Long Chiến Ngoa",tbProp={0,20},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Kế Nghiệp Chu Tước Lăng Vân Ngoa",tbProp={0,25},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Ngự Long Tuyệt Mệnh Chỉ hoàn",tbProp={0,30},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Ngự Long Tấn Phong Phát Cơ",tbProp={0,793},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
	},
	[4880]={	
		{szName="U Lung Xích Yết Mật trang",tbProp={0,57},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Minh ảo Tà Sát Độc Nhận",tbProp={0,61},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Chú Phược Phá giáp đầu hoàn",tbProp={0,66},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="U Lung Kim Xà Phát đái",tbProp={0,56},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=3.14},
		{szName="Minh ảo U Độc ám Y",tbProp={0,62},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=3.14},
		{szName="Chú Phược Diệt Lôi Cảnh Phù ",tbProp={0,67},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=3.14},
		{szName="U Lung Thanh Ngô Triền yêu",tbProp={0,58},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.14},
		{szName="Minh ảo Độc Yết Chỉ Hoàn",tbProp={0,63},nCount=1,	nQuality = 1,nExpiredTime=10080,nRate=7.14},
		{szName="Chú Phược U ảo Chỉ Hoàn",tbProp={0,68},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.14},
		{szName="U Lung Ngân Thềm Hộ Uyển",tbProp={0,59},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.14},
		{szName="Minh ảo Hủ Cốt Hộ uyển",tbProp={0,64},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.14},
		{szName="Chú Phược Xuyên Tâm Độc Uyển",tbProp={0,69},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.14},
		{szName="U Lung Mặc Thù Nhuyễn Lý ",tbProp={0,60},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.14},
		{szName="Minh ảo Song Hoàn Xà Hài",tbProp={0,65},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.14},
		{szName="Chú Phược Băng Hỏa Thực Cốt Ngoa",tbProp={0,70},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.14},
		{szName="Minh Hoan Song Hoàn Xà Khấu",tbProp={0,829},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.14},
		{szName="Chú Phọc Trùng Cốt Ngọc Bội",tbProp={0,834},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.14},
	},
	[4881]={	
		{szName="Tê Hoàng Phụng Nghi đao",tbProp={0,46},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=5},
		{szName="Tê Hoàng Tuệ Tâm Khinh Sa Y",tbProp={0,47},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=5},
		{szName="Bích Hải Uyên Ương Liên Hoàn đao",tbProp={0,51},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=5},
		{szName="Bích Hải Hoàn Châu Vũ Liên",tbProp={0,52},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=5},	
		{szName="Tê Hoàng Phong Tuyết Bạch Vân Thúc Đái",tbProp={0,48},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.5},
		{szName="Bích Hải Hồng Linh Kim Ti đái",tbProp={0,53},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.5},
		{szName="Tê Hoàng Băng Tung Cẩm uyển",tbProp={0,49},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.5},
		{szName="Bích Hải Hồng Lăng Ba",tbProp={0,54},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=12.5},
		{szName="Tê Hoàng Thúy Ngọc Chỉ Hoàn",tbProp={0,50},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.5},
		{szName="Bích Hải Khiên Tế Chỉ hoàn",tbProp={0,55},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=12.5},
		{szName="Thê Hoàng Huệ Tâm Trường Sinh Khấu",tbProp={0,811},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=12.5},
		{szName="Bích Hải Hoàn Châu Tuyên Thanh Cân",tbProp={0,816},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=12.5},
	},
	[4882]={	
		{szName="Sương Tinh Thiên Niên Hàn Thiết",tbProp={0,126},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Sương Tinh Ngạo Sương đạo bào",tbProp={0,127},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Lôi Khung Hàn Tung Băng Bạch quan",tbProp={0,131},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Lôi Khung Thiên Địa Hộ phù ",tbProp={0,132},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},		
		{szName="Vụ ảo Ki Bán phù chú ",tbProp={0,137},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Sương Tinh Thanh Phong Lũ đái",tbProp={0,128},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=3.7},
		{szName="Lôi Khung Phong Lôi Thanh Cẩm đái",tbProp={0,133},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=3.7},
		{szName="Vụ ảo Bắc Minh Đạo quán",tbProp={0,136},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=3.7},
		{szName="Sương Tinh Thiên Tinh Băng Tinh thủ ",tbProp={0,129},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=3.7},
		{szName="Lôi Khung Linh Ngọc Uẩn Lôi",tbProp={0,134},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=3.7},
		{szName="Vụ ảo Thúc Tâm chỉ hoàn",tbProp={0,138},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.7},
		{szName="Sương Tinh Phong Bạo chỉ hoàn",tbProp={0,130},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.7},
		{szName="Lôi Khung Cửu Thiên Dẫn Lôi giới",tbProp={0,135},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.7},
		{szName="Vụ ảo Thanh ảnh Huyền Ngọc Bội",tbProp={0,139},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.7},
		{szName="Sương Tinh Lưu Tinh Cản Nguyệt Khấu",tbProp={0,891},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.7},
		{szName="Lôi Khung Linh Ngọc ẩn Lôi Uyển",tbProp={0,898},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.7},
		{szName="Vụ ảo Tung Phong Tuyết ảnh ngoa",tbProp={0,140},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.7},
		{szName="Vụ Hoan Thái Uyên Chân Vũ Liên",tbProp={0,901},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=7.7},
	},
	[4883]={	
		{szName="Ma Sát Quỷ Cốc U Minh Thương",tbProp={0,101},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Ma Sát Tàn Dương ảnh Huyết Giáp",tbProp={0,102},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Ma Hoàng Kim Giáp Khôi",tbProp={0,106},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Ma Hoàng án Xuất Hổ Hạng Khuyên",tbProp={0,107},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},		
		{szName="Ma Thị Liệt Diệm Quán Miện",tbProp={0,111},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Ma Thị Lệ Ma Phệ Tâm Liên",tbProp={0,112},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Ma Sát Xích Ký Tỏa Yêu Khấu",tbProp={0,103},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4.34},
		{szName="Ma Hoàng Khê Cốc Thúc yêu đái",tbProp={0,108},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4.34},
		{szName="Ma Thị Nghiệp Hỏa U Minh Giới",tbProp={0,113},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4.34},
		{szName="Ma Sát Cử Hỏa Liêu Thiên uyển",tbProp={0,104},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4.34},
		{szName="Ma Hoàng Huyết Y Thú Trạc",tbProp={0,109},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4.34},
		{szName="Ma Thị Huyết Ngọc Thất Sát Bội",tbProp={0,114},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4.34},
		{szName="Ma Sát Vân Long Thổ Châu giới",tbProp={0,105},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=8.34},
		{szName="Ma Hoàng Đăng Đạp Ngoa",tbProp={0,110},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=8.34},
		{szName="Ma Thị sơn  Hải Phi Hồng Lý ",tbProp={0,115},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=8.34},
		{szName="Ma Sát Cử Hỏa Liêu Thiên Hoàn",tbProp={0,868},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=8.34},
		{szName="Ma Hoàng Dung Kim Đoạn Nhật Giới",tbProp={0,874},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=8.34},
		{szName="Ma Thị Lệ Ma Phệ Tâm Đái",tbProp={0,876},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=8.34},
	},
	[4884]={	
		{szName="Mộng Long Chính Hồng Tăng Mão",tbProp={0,1},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Mộng Long Kim Ti Chính Hồng Cà Sa",tbProp={0,2},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Phục Ma Tử Kim Côn",tbProp={0,6},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Phục Ma Huyền Hoàng Cà Sa",tbProp={0,7},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},	
		{szName="Tứ Không Giáng Ma Giới đao",tbProp={0,11},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Tứ Không Tử Kim Cà Sa",tbProp={0,12},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Mộng Long Huyền Ti Phát đái",tbProp={0,3},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4.34},
		{szName="Phục Ma Ô Kim Nhuyễn Điều",tbProp={0,8},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4.34},
		{szName="Tứ Không Hộ pháp Yêu đái",tbProp={0,13},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4.34},
		{szName="Mộng Long Phật Pháp Huyền Bội",tbProp={0,4},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4.34},
		{szName="Phục Ma Phật Tâm Nhuyễn Khấu",tbProp={0,9},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4.34},
		{szName="Tứ Không Nhuyễn Bì Hộ Uyển",tbProp={0,14},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4.34},
		{szName="Mộng Long Đạt Ma Tăng hài",tbProp={0,5},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=8.34},
		{szName="Phục Ma Phổ Độ Tăng hài",tbProp={0,10},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=8.34},
		{szName="Tứ Không Đạt Ma Tăng Hài",tbProp={0,776},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=8.34},
		{szName="Mộng Long Tử Kim Bát Nhã Giới",tbProp={0,769},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=8.34},
		{szName="Phục Ma Vô Lượng Kim Cang Uyển",tbProp={0,771},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=8.34},
		{szName="Tứ Không Giới Luật Pháp giới",tbProp={0,15},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=8.34},
	},
	[4885]={	
		{szName="Băng Hàn Đơn Chỉ Phi Đao",tbProp={0,71},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=3},
		{szName="Thiên Quang Hoa Vũ Mạn Thiên",tbProp={0,76},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=3},
		{szName="Thiên Quang Định Tâm Ngưng Thần Phù ",tbProp={0,77},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=3},	
		{szName="Sâm Hoang Phi Tinh Đoạt Hồn",tbProp={0,81},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=3},
		{szName="Địa Phách Ngũ hành Liên Hoàn Quán",tbProp={0,86},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=3},
		{szName="Địa Phách Hắc Diệm Xung Thiên Liên",tbProp={0,87},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=3},
		{szName="Băng Hàn Huyền Y Thúc Giáp",tbProp={0,72},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=3.25},
		{szName="Băng Hàn Tâm Tiễn Yêu Khấu",tbProp={0,73},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=3.25},
		{szName="Thiên Quang Sâm La Thúc Đái",tbProp={0,78},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=3.25},
		{szName="Thiên Quang Song Bạo Hàn Thiết Trạc",tbProp={0,79},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=3.25},
		{szName="Địa Phách Tích Lịch Lôi Hỏa Giới",tbProp={0,88},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=3.25},
		{szName="Địa Phách Khấu Tâm trạc",tbProp={0,89},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=3.25},
		{szName="Sâm Hoang Huyền Thiết Tương Ngọc Bội",tbProp={0,84},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Sâm Hoang Tinh Vẫn Phi Lý ",tbProp={0,85},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Băng Hàn Huyền Thiên Băng Hỏa Bội",tbProp={0,74},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Băng Hàn Nguyệt ảnh Ngoa",tbProp={0,75},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Thiên Quang Thúc Thiên Phược Địa Hoàn",tbProp={0,80},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Thiên Quang Địa Hành Thiên Lý  Ngoa",tbProp={0,843},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Sâm Hoang KimTiền Liên Hoàn Giáp",tbProp={0,82},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Sâm Hoang Hồn Giảo Yêu Thúc",tbProp={0,83},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Địa Phách Địa Hành Thiên Lý Ngoa",tbProp={0,90},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},
		{szName="Địa Phách Phong Hàn Thúc Yêu",tbProp={0,854},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.25},	
	},
	[4886]={	
		{szName="Vô Gian ỷ Thiên Kiếm",tbProp={0,31},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Vô Gian Thanh Phong Truy Y",tbProp={0,32},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Vô Ma Ma Ni quán",tbProp={0,36},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Vô Ma Tử Khâm Cà Sa",tbProp={0,37},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},		
		{szName="Vô Trần Ngọc Nữ Tố Tâm quán",tbProp={0,41},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Vô Trần Thanh Tâm Hướng Thiện Châu",tbProp={0,42},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4},
		{szName="Vô Gian Phất Vân Ti đái",tbProp={0,33},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4.34},
		{szName="Vô Ma Băng Tinh Chỉ Hoàn",tbProp={0,38},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4.34},
		{szName="Vô Trần Từ Bi Ngọc Ban Chỉ ",tbProp={0,43},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4.34},
		{szName="Vô Gian Cầm Vận Hộ Uyển",tbProp={0,34},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4.34},
		{szName="Vô Ma Tẩy Tượng Ngọc Khấu ",tbProp={0,39},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4.34},
		{szName="Vô Trần Phật Quang Chỉ Hoàn",tbProp={0,45},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=4.34},
		{szName="Vô Gian Bạch Ngọc Bàn Chỉ ",tbProp={0,35},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=8.34},
		{szName="Vô Ma Hồng Truy Nhuyễn Tháp hài",tbProp={0,40},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=8.34},
		{szName="Vô Trần Tịnh ảnh Lưu Tô",tbProp={0,808},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=8.34},
		{szName="Vô Gian Thanh Phong Nhuyễn Kịch",tbProp={0,796},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=8.34},
		{szName="Vô Yểm Thu Thủy Lưu Quang Đái",tbProp={0,801},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=8.34},
		{szName="Vô Trần Phật Tâm Từ Hữu Yêu Phối",tbProp={0,44},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=8.34},
	},
	[4887]={	
		{szName="Lăng Nhạc Thái Cực Kiếm",tbProp={0,116},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6},
		{szName="Lăng Nhạc Vô Ngã đạo bào",tbProp={0,117},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6},
		{szName="Cập Phong Chân Vũ Kiếm",tbProp={0,121},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6},
		{szName="Cập Phong Tam Thanh Phù ",tbProp={0,122},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6},	
		{szName="Lăng Nhạc Nộ Lôi Giới",tbProp={0,118},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.5},
		{szName="Cập Phong Huyền Ti Tam Đoạn cẩm",tbProp={0,123},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.5},
		{szName="Lăng Nhạc Vô Cực Huyền Ngọc Bội",tbProp={0,119},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.5},	
		{szName="Cập Phong Thanh Tùng Pháp giới",tbProp={0,125},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.5},
		{szName="Lăng Nhạc Thiên Địa Huyền Hoàng giới",tbProp={0,120},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=12.5},
		{szName="Cập Phong Thúy Ngọc Huyền Hoàng Bội",tbProp={0,124},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=12.5},
		{szName="Lăng Nhạc Vô Ngã Thúc Đái",tbProp={0,881},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=12.5},
		{szName="Cập Phong Thúy Ngọc Huyền Hoàng Uyển",tbProp={0,888},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=12.5},
	},
	[4888]={	
		{szName="Đồng Cừu Phi Long Đầu hoàn",tbProp={0,91},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6},
		{szName="Đồng Cừu Giáng Long Cái Y",tbProp={0,92},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6},
		{szName="Địch Khái Lục Ngọc Trượng",tbProp={0,96},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6},		
		{szName="Đồng Cừu Tiềm Long Yêu Đái",tbProp={0,93},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.5},
		{szName="Địch Khái Cửu Đại Cái Y",tbProp={0,97},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.5},
		{szName="Đồng Cừu Kháng Long Hộ Uyển",tbProp={0,94},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=6.5},
		{szName="Đồng Cừu Ngự Long Ngọc Bội",tbProp={0,855},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=12.5},
		{szName="Đồng Cừu Kiến Long Ban Chỉ ",tbProp={0,95},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=12.5},
		{szName="Địch Khái Triền Mãng yêu đái",tbProp={0,98},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=12.5},
		{szName="Địch Khái Cẩu Tích Bì Hộ uyển",tbProp={0,98},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=12.5},
		{szName="Địch Khái Thảo Gian Thạch giới",tbProp={0,100},nCount=1,nQuality = 1,nExpiredTime=10080,nRate=12.5},
	},
}

local _GetFruit = function(nItemIndex,P)
	if ConsumeItem(3, 1, 6, 1, 4889, -1) ~= 1 then
		Talk(1, "", "Cần <color=green>Chìa Khóa Hoàng Kim<color> mới mở được <color=yellow>Rương Hoàng Kim<color>");
		return
    	end

	RemoveItemByIndex(nItemIndex)

	local tbTranslog = {strFolder ="item/", nPromID = 19, nResult = 1}
	tbAwardTemplet:Give(%tbNewItemAwardMP[P], 1,{"TinhNang_RuongHoangKimMonPhai", "SuDungRuongHoangKimMonPhai", tbTranslog})
	local msg = format("Chúc mừng <color=green>%s<color=pink> mở rương <color=yellow>Bảo rương Hoàng Kim <color> nhận được  <color=yellow>%s<color>",GetName(),GetItemName(nItemIndex))
	Msg2SubWorld(msg);
	AddGlobalNews(msg)
end
local _OnBreak = function()
	Msg2Player("Mở rương gián đoạn!")
end
function main(nItemIndex)
	dofile("script/global/pgaming/item/ruonghoangkim.lua")
	local G,D,P,nLevel = GetItemProp(nItemIndex);
	local nExPiredTime = ITEM_GetExpiredTime(nItemIndex);
	local nLeftTime = nExPiredTime - GetCurServerTime();
	if nExPiredTime ~= 0 and nLeftTime <= 60 then
		Msg2Player("Vật phẩm đã quá hạn sử dụng")
		return 0;
	end
	nLeftTime = floor((nLeftTime)/60);
	
	if (G ~= 6) then
		return 1;
	end

	if (0 == nPlayerfaction ) then
		Msg2Player("Bạn chưa gia nhập môn phái, không thể mở rương.")
		return
	end

	if CalcFreeItemCellCount() < 40 then
		Talk(1, "", "Xin hãy sắp xếp lại hành trang! Nhớ để trống 40 ô trở lên nhé.");
		return 1;
	end
	if P >= 4879 and P <= 4888 then
		local nCount = CalcItemCount(3, 6, 1, 4889, -1)
		if nCount >= 1 then
			tbProgressBar:OpenByConfig(11, %_GetFruit,{nItemIndex,P}, %_OnBreak)
		else
			Talk(1, "", "Cần <color=green>Chìa Khóa Hoàng Kim<color> mới mở được <color=yellow>Bảo Rương Hoàng Kim Môn Phái<color>");
			return 1;
		end
	end
	
	return 1;
end