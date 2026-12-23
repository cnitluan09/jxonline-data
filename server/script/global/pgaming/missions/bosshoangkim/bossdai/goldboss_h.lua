Include("\\script\\global\\pgaming\\missions\\bosshoangkim\\bossdai\\lib\\serverlib.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
BIGBOSS_SERVER_INFO  = 
{ --tên boss,id boss, tỷ lệ rơi đồ,series boss,nLevel
	[1]={	szName = "Huyền Giác Đại Sư",		nBossId = 740,	nRate = 322,	nSeries = 0,	nLevel = 95},
	[2]={	szName = "Đường Bất Nhiễm",			nBossId = 741,	nRate = 336,	nSeries = 1,	nLevel = 95},
	[3]={	szName = "Bạch Doanh Doanh",		nBossId = 742,	nRate = 336,	nSeries = 1,	nLevel = 95},
	[4]={	szName = "Thanh Tuyệt Sư Thái",		nBossId = 743,	nRate = 341,	nSeries = 2,	nLevel = 95},
	[5]={	szName = "Yên Hiểu Trái",			nBossId = 744,	nRate = 336,	nSeries = 2,	nLevel = 95},
	[6]={	szName = "Hà Nhân Ngã",				nBossId = 745,	nRate = 321,	nSeries = 3,	nLevel = 95},
	[7]={	szName = "Từ Đại Nhạc",				nBossId = 746,	nRate = 341,	nSeries = 4,	nLevel = 95},
	[8]={	szName = "Tuyền Cơ Tử",				nBossId = 747,	nRate = 341,	nSeries = 4,	nLevel = 95},
	[9]={	szName = "Thanh Liên Tử",			nBossId = 1368,	nRate = 200,	nSeries = 4,	nLevel = 95},
	[10]={	szName = "Đoạn Mộc Duệ",			nBossId = 565,	nRate = 227,	nSeries = 3,	nLevel = 95},
	[11]={	szName = "Cổ Bách",					nBossId = 566,	nRate = 200,	nSeries = 0,	nLevel = 95},
	[12]={	szName = "Đường Phi Yến",			nBossId = 1366,	nRate = 200,	nSeries = 1,	nLevel = 95},	
	[13]={	szName = "Hà Linh Phiêu",			nBossId = 568,	nRate = 200,	nSeries = 2,	nLevel = 95},
	[14]={	szName = "Lam Y Y",					nBossId = 582,	nRate = 200,	nSeries = 1,	nLevel = 95},
	[15]={	szName = "Mạnh Thương Lương",		nBossId = 583,	nRate = 200,	nSeries = 3,	nLevel = 95},
	[16]={	szName = "Gia Luật Tị Ly",			nBossId = 563,	nRate = 200,	nSeries = 3,	nLevel = 95},
	[17]={	szName = "Đạo Thanh Chân Nhân",		nBossId = 562,	nRate = 200,	nSeries = 4,	nLevel = 95},
	[18]={	szName = "Vương Tá",				nBossId = 739,	nRate = 200,	nSeries = 0,	nLevel = 95},
	[19]={	szName = "Huyền Nan Đại Sư",		nBossId = 1365,	nRate = 200,	nSeries = 0,	nLevel = 95},
	[20]={	szName = "Chung Linh Tú",			nBossId = 567,	nRate = 200,	nSeries = 2,	nLevel = 95},
}

BIGBOSS_FILE_POS = 
{
	"\\settings\\bosshoangkim\\maps\\bigboss\\bienkinh.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\daily.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\duongchau.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\laman.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\phuongtuong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\tuongduong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\thanhdo.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\duongtrungdong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\khoalangdong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\luongthuydong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\maccaoquat.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\nhanthachdong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\phithiendong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\phonglangdo.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\phudungdong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\samac1.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\samac2.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\samac3.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\samacdiabieu.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\sonbaodong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\thanhkhedong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\truongbachsonbac.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\truongbachsonnam.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\vodanhdong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\vulangdong.txt",
}


BIGBOSS_AWARD = 
{	
	[739]= --Thiên vương.
	{	---"Vương Tá",739,341
		szNameDoPho = 
		{
			"Đồ phổ Hoàng Kim - Hám Thiên Kim Hoàn Đại Nhãn Thần Chùy","Đồ phổ Hoàng Kim - Hám Thiên Vũ Thần Tương Kim Giáp","Đồ phổ Hoàng Kim - Hám Thiên Uy Vũ Thúc Yêu Đái","Đồ phổ Hoàng Kim - Hám Thiên Hổ Đầu Khẩn Thúc Uyển","Đồ phổ Hoàng Kim - Hám Thiên Thừa Long Chiến Ngoa",
			"Đồ phổ Hoàng Kim - Kế Nghiệp Bôn Lôi Toàn Long Thương","Đồ phổ Hoàng Kim - Kế Nghiệp Huyền Vũ Hoàng Kim Khải","Đồ phổ Hoàng Kim - Kế Nghiệp Bạch Hổ Vô Song Khấu","Đồ phổ Hoàng Kim - Kế Nghiệp Hỏa Vân Kỳ Lân thủ ","Đồ phổ Hoàng Kim - Kế Nghiệp Chu Tước Lăng Vân Ngoa",
			"Đồ phổ Hoàng Kim - Ngự Long Lượng Ngân Bảo Đao","Đồ phổ hoàng kim - Ngự Long Chiến Thần Qua Trụy","Đồ phổ Hoàng Kim - Ngự Long Thiên Môn Thúc Yêu Hoàn","Đồ phổ Hoàng Kim - Ngự Long Tấn Phong Phát Cơ","Đồ phổ Hoàng Kim - Ngự Long Tuyệt Mệnh Chỉ Hoàn",
		},
		tbPropDoPho = 
		{
			{6,1,254,1,0,0},{6,1,255,1,0,0},{6,1,256,1,0,0},{6,1,257,1,0,0},{6,1,258,1,0,0},
			{6,1,259,1,0,0},{6,1,260,1,0,0},{6,1,261,1,0,0},{6,1,262,1,0,0},{6,1,263,1,0,0},
			{6,1,264,1,0,0},{6,1,265,1,0,0},{6,1,266,1,0,0},{6,1,267,1,0,0},{6,1,268,1,0,0},
		},
		tbItemIDTime = {16,17,18,19,20,21,22,23,24,25,26,27,28,29,30},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Thiên Vương Chùy Pháp. Quyển 1","Thiên Vương Thương Pháp. Quyển 2","Thiên Vương Đao Pháp","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,37,1,0,0},{6,1,38,1,0,0},{6,1,39,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5,
		nRate = 90,
	},
	[740]= ---thiếu lâm.
	{--"Huyền Giác Đại Sư",740,322
		szNameDoPho = 
		{
			"Đồ phổ Hoàng Kim - Mộng Long Chính Hoàng Tăng Mão","Đồ phổ Hoàng Kim - Mộng Long Kim Ti Chính Hồng Cà Sa","Đồ phổ Hoàng Kim - Mộng Long Huyền Ti Pháp Đái","Đồ phổ Hoàng Kim - Mộng Long Phật Pháp Huyền Bội","Đồ phổ Hoàng Kim - Mộng Long Tử Kim Bát Nhã Giới",
			"Đồ phổ Hoàng Kim - Phục Ma Tử Kim Côn","Đồ phổ Hoàng Kim - Phục Ma Vô Lượng Kim Cang Uyển","Đồ phổ Hoàng Kim - Phục Ma Ô Kim Nhuyễn Điều","Đồ phổ Hoàng Kim - Phục Ma Phật Tâm Nhuyễn Khấu","Đồ phổ Hoàng Kim - Phục Ma Phổ Độ Tăng Hài",
			"Đồ phổ Hoàng Kim - Tứ Không Giáng Ma Giới Đao","Đồ phổ Hoàng Kim - Tứ Không Đạt Ma Tăng Hài","Đồ phổ Hoàng Kim - Tứ Không Hộ Pháp Yêu Đái","Đồ phổ Hoàng Kim - Tứ Không Nhuyễn Bì Hộ Uyển","Đồ phổ Hoàng Kim - Tứ Không Giới Luật Pháp Giới",
		},
		tbPropDoPho = 
		{
			{6,1,239,1,0,0},{6,1,240,1,0,0},{6,1,241,1,0,0},{6,1,242,1,0,0},{6,1,243,1,0,0},
			{6,1,244,1,0,0},{6,1,245,1,0,0},{6,1,246,1,0,0},{6,1,247,1,0,0},{6,1,248,1,0,0},
			{6,1,249,1,0,0},{6,1,250,1,0,0},{6,1,251,1,0,0},{6,1,252,1,0,0},{6,1,253,1,0,0},
		},
		tbItemIDTime = {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Thiếu Lâm Quyền Pháp. Quyển 1","Thiếu Lâm Côn Pháp. Quyển 2","Thiếu Lâm Đao Pháp. Quyển 3","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,56,1,0,0},{6,1,57,1,0,0},{6,1,58,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5,
		nRate = 90,
	},
	[741]= ---đường môn.
	{ --"Đường Bất Nhiễm",741,336
		szNameDoPho = 
		{
			"Đồ phổ Hoàng Kim - Băng Hàn Đơn Chỉ Phi Đao","Đồ phổ Hoàng Kim - Băng Hàn Huyền Y Thúc Giáp","Đồ phổ Hoàng Kim - Băng Hàn Tâm Tiễn Yêu Khấu","Đồ phổ Hoàng Kim - Băng Hàn Huyền Thiên Băng Hỏa Bội","Đồ phổ Hoàng Kim - Băng Hàn Nguyệt ảnh Ngoa",
			"Đồ phổ Hoàng Kim - Thiên Quang Hoa Vũ Mạn Thiên","Đồ phổ Hoàng Kim - Thiên Quang Định Tâm Ngưng Thần phù ","Đồ phổ Hoàng Kim - Thiên Quang Sâm La Thúc Yêu","Đồ phổ Hoàng Kim - Thiên Quang Địa Hành Thiên Lý Ngoa","Đồ phổ Hoàng Kim - Thiên Quang Thúc Thiên Phược Địa Hoàn",
			"Đồ phổ Hoàng Kim - Sâm Hoang Phi Tinh Đoạt Hồn","Đồ phổ Hoàng Kim - Sâm Hoang Kim Tiền Liên Hoàn Giáp","Đồ phổ Hoàng Kim - Sâm Hoang Hồn Giảo Yêu Thúc","Đồ phổ Hoàng Kim - Sâm Hoang Huyền Thiết Tương Ngọc Bội","Đồ phổ Hoàng Kim - Sâm Hoang Tinh Vẫn Phi Lý ",
			"Đồ phổ Hoàng Kim - Địa Phách Ngũ Hành Liên Hoàn Quán","Đồ phổ Hoàng Kim - Địa Phách Hắc Diệm Xung Thiên Liên","Đồ phổ Hoàng Kim - Địa Phách Tích Lịch Lôi Hỏa Giới","Đồ phổ Hoàng Kim - Địa Phách Khấu Tâm Trạc","Đồ phổ Hoàng Kim - Địa Phách Phong Hàn Thúc Yêu",
		},
		tbPropDoPho = 
		{
			{6,1,309,1,0,0},{6,1,310,1,0,0},{6,1,311,1,0,0},{6,1,312,1,0,0},{6,1,313,1,0,0},
			{6,1,314,1,0,0},{6,1,315,1,0,0},{6,1,316,1,0,0},{6,1,317,1,0,0},{6,1,318,1,0,0},
			{6,1,319,1,0,0},{6,1,320,1,0,0},{6,1,321,1,0,0},{6,1,322,1,0,0},{6,1,323,1,0,0},
			{6,1,324,1,0,0},{6,1,325,1,0,0},{6,1,326,1,0,0},{6,1,327,1,0,0},{6,1,328,1,0,0},
		},
		tbItemIDTime = {71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Bạo Vũ Lê Hoa","Loạn Hoàn Kích","Nhiếp Hồn Nguyệt Anh","Cửu Cung Phi Tinh","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,27,1,0,0},{6,1,28,1,0,0},{6,1,45,1,0,0},{6,1,46,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5,
		nRate = 90,
	},
	[742]= --ngũ độc.
	{---"Bạch Doanh Doanh",742,336
		szNameDoPho = 
		{
			"Đồ phổ Hoàng Kim - U Lung Kim Xà Phát Đái","Đồ phổ Hoàng Kim - U Lung Xích Hiết Mật Trang","Đồ phổ Hoàng Kim - U Lung Thanh Ngô Triền Yêu","Đồ phổ Hoàng Kim - U Lung Ngân Thiềm Hộ Uyển","Đồ phổ Hoàng Kim - U Lung Mặc Thù Nhuyễn Lý",
			"Đồ phổ Hoàng Kim - Minh ảo Tà Sát Độc Nhận","Đồ phổ Hoàng Kim - Minh ảo U Cổ ám Y","Đồ phổ Hoàng Kim - Minh ảo Thanh Hiết Chỉ Hoàn","Đồ phổ Hoàng Kim - Minh ảo Hủ Cốt Hộ Uyển","Đồ phổ Hoàng Kim - Minh Hoan Song Hoàn Xà Khấu",
			"Đồ phổ Hoàng Kim - Chú Phược Phá Giáp Đầu Hoàn","Đồ phổ Hoàng Kim - Chú Phược Diệt Lôi Cảnh Phù ","Đồ phổ Hoàng Kim - Chú Phược U ảo Chỉ Hoàn","Đồ phổ Hoàng Kim - Chú Phược Xuyên Tâm Độc Uyển","Đồ phổ Hoàng Kim - Chú Phọc Thực Cốt Ngọc Bội",
		},
		tbPropDoPho = 
		{
			{6,1,294,1,0,0},{6,1,295,1,0,0},{6,1,296,1,0,0},{6,1,297,1,0,0},{6,1,298,1,0,0},
			{6,1,299,1,0,0},{6,1,300,1,0,0},{6,1,301,1,0,0},{6,1,302,1,0,0},{6,1,303,1,0,0},
			{6,1,304,1,0,0},{6,1,305,1,0,0},{6,1,306,1,0,0},{6,1,307,1,0,0},{6,1,308,1,0,0},
		},
		tbItemIDTime = {56,57,58,59,60,61,62,63,64,65,66,67,68,69,70},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Ngũ Độc Chưởng Pháp","Ngũ Độc Đao Pháp","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,47,1,0,0},{6,1,48,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5,
		nRate = 90,
	},
	[743]= --nga my.
	{---"Thanh Tuyệt Sư Thái",743,341
		szNameDoPho = 
		{
			"Đồ phổ Hoàng Kim - Vô Gian ỷ Thiên Kiếm","Đồ phổ Hoàng Kim - Vô gian Thanh phong nhuyễn lữ","Đồ phổ Hoàng Kim - Vô Gian Phất Vân Ti Đái","Đồ phổ Hoàng Kim - Vô Gian Cầm Vận Hộ Uyển","Đồ phổ Hoàng Kim - Vô Gian Bạch Ngọc Bàn Chỉ ",
			"Đồ phổ Hoàng Kim - Vô Ma Ma Ni Quán","Đồ phổ Hoàng Kim - Vô ma thu thủy lưu quang đai","Đồ phổ Hoàng Kim - Vô Ma Băng Tinh Chỉ Hoàn","Đồ phổ Hoàng Kim - Vô Ma Tẩy Tượng Ngọc Khấu",
			"Đồ phổ Hoàng Kim - Vô Trần Ngọc Nữ Tố Tâm Quán","Đồ phổ Hoàng Kim - Vô Trần Thanh Tâm Hướng Thiện Châu","Đồ phổ Hoàng Kim - Vô Trần Từ Bi Ngọc Bàn Chỉ","Đồ phổ Hoàng Kim - Vô Trần Tịnh ảnh Lưu Tô","Đồ phổ hoàng kim - Vô Trần Phật Quang Chỉ Hoàn",
		},
		tbPropDoPho = 
		{
			{6,1,269,1,0,0},{6,1,270,1,0,0},{6,1,271,1,0,0},{6,1,272,1,0,0},{6,1,273,1,0,0},
			{6,1,274,1,0,0},{6,1,275,1,0,0},{6,1,276,1,0,0},{6,1,277,1,0,0},
			{6,1,279,1,0,0},{6,1,280,1,0,0},{6,1,281,1,0,0},{6,1,282,1,0,0},{6,1,283,1,0,0},
		},
		tbItemIDTime = {31,32,33,34,35,36,37,38,39,40,41,42,43,44,45},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Diệt Kiếm Mật Tịch","Nga Mi Phật Quan Chưởng Mật Tịch","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,42,1,0,0},{6,1,43,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5,
		nRate = 90,
	},
	[744]= --thúy yên
	{---"Yên Hiểu Trái",744,336
		szNameDoPho = 
		{
			"Đồ phổ Hoàng Kim - Tê Hoàng Phụng Nghi Đao","Đồ phổ Hoàng Kim - Thê Hoàng Huệ Tâm Trường Sinh Khấu","Đồ phổ Hoàng Kim - Tê Hoàng Phong Tuyết Bạch Vân Thúc Đái","Đồ phổ Hoàng Kim - Tê Hoàng Băng Tung Cẩm Uyển","Đồ phổ Hoàng Kim - Tê Hoàng Thúy Ngọc Chỉ Hoàn",
			"Đồ phổ Hoàng Kim - Bích Hải Uyên Ương Liên Hoàn đao","Đồ phổ Hoàng Kim - Bích Hải Hoàn Châu Tuyên Thanh Cân","Đồ phổ Hoàng Kim - Bích Hải Hồng Linh Kim Ti Đái","Đồ phổ Hoàng Kim - Bích Hải Hồng Lăng Ba","Đồ phổ Hoàng Kim - Bích Hải Khiên Tế Chỉ Hoàn",
		},
		tbPropDoPho = 
		{
			{6,1,284,1,0,0},{6,1,285,1,0,0},{6,1,286,1,0,0},{6,1,287,1,0,0},{6,1,288,1,0,0},
			{6,1,289,1,0,0},{6,1,290,1,0,0},{6,1,291,1,0,0},{6,1,292,1,0,0},{6,1,293,1,0,0},
		},
		tbItemIDTime = {46,47,48,49,50,51,52,53,54,55},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Thúy Yên Đao Pháp","Thúy Yên Song Đao","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,40,1,0,0},{6,1,41,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5, 
		nRate = 90,
	},
	[745]= --cái bang.
	{---"Hà Nhân Ngã",745,321
		szNameDoPho = 
		{
			"Đồ phổ Hoàng Kim - Đồng Cừu Ngự Long Ngọc Bội","Đồ phổ Hoàng Kim - Đồng Cừu Giáng Long Cái Y","Đồ phổ Hoàng Kim - Đồng Cừu Tiềm Long Yêu Đái","Đồ phổ Hoàng Kim - Đồng Cừu Kháng Long Hộ Uyển","Đồ phổ Hoàng Kim - Đồng Cừu Kiến Long Ban Chỉ",
			"Đồ phổ Hoàng Kim - Địch Khái Lục Ngọc Trượng","Đồ phổ Hoàng Kim - Địch Khái Cửu Đại Cái Y","Đồ phổ Hoàng Kim - Địch Khái Triền Mãng Yêu Đái","Đồ phổ Hoàng Kim - Địch Khái Cẩu Tích Bì Hộ Uyển","Đồ phổ Hoàng Kim - Địch Khái Thảo Gian Thạch Giới",
		},
		tbPropDoPho = 
		{
			{6,1,329,1,0,0},{6,1,330,1,0,0},{6,1,331,1,0,0},{6,1,332,1,0,0},{6,1,333,1,0,0},
			{6,1,334,1,0,0},{6,1,335,1,0,0},{6,1,336,1,0,0},{6,1,337,1,0,0},{6,1,338,1,0,0},
		},
		tbItemIDTime = {91,92,93,94,95,96,97,98,99,100},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Cái Bang Chưởng Pháp","Cái Bang Côn Pháp","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,54,1,0,0},{6,1,55,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5, 
		nRate = 90,
	},
	[747]= --côn lôn.
	{---"Tuyền Cơ Tử",747,341
		szNameDoPho = 
		{
			"Đồ phổ Hoàng Kim - Sương Tinh Thiên Niên Hàn Thiết","Đồ phổ Hoàng Kim - Sương Tinh Lưu Tinh Cản Nguyệt Khấu","Đồ phổ Hoàng Kim - Sương Tinh Thanh Phong Lũ Đái","Đồ phổ Hoàng Kim - Sương Tinh Thiên Thanh Băng Tinh Thủ","Đồ phổ Hoàng Kim - Sương Tinh Phong Bạo Chỉ Hoàn",
			"Đồ phổ Hoàng Kim - Lôi Khung Hàn Tùng Băng Bách Quan","Đồ phổ Hoàng Kim - Lôi Khung Thiên Địa Hộ Phù","Đồ phổ Hoàng Kim - Lôi Khung Phong Lôi Thanh Cẩm Đái","Đồ phổ Hoàng Kim - Lôi Khung Linh Ngọc Ôn Lôi","Đồ phổ Hoàng Kim - Lôi Khung Cửu Thiên Dẫn Lôi Giới",
			"Đồ phổ Hoàng Kim - Vụ ảo Bắc Minh Đạo Quán","Đồ phổ Hoàng Kim - Vụ Hoan Thái Uyên chân Vũ Liên","Đồ phổ Hoàng Kim - Vụ ảo Thúc Tâm Chỉ Hoàn","Đồ phổ Hoàng Kim - Vụ ảo Thanh ảnh Huyền Ngọc Bội","Đồ phổ Hoàng Kim - Vụ ảo Tung Phong Tuyết ảnh ngoa",
		},
		tbPropDoPho = 
		{
			{6,1,364,1,0,0},{6,1,365,1,0,0},{6,1,366,1,0,0},{6,1,367,1,0,0},{6,1,368,1,0,0},
			{6,1,369,1,0,0},{6,1,370,1,0,0},{6,1,371,1,0,0},{6,1,372,1,0,0},{6,1,373,1,0,0},
			{6,1,374,1,0,0},{6,1,375,1,0,0},{6,1,376,1,0,0},{6,1,377,1,0,0},{6,1,378,1,0,0},
		},
		tbItemIDTime = {126,127,128,129,130,131,132,133,134,135,136,137,138,139,140},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Ngự Phong Thuật","Ngự Lôi Thuật","Ngự Tâm Thuật","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,50,1,0,0},{6,1,51,1,0,0},{6,1,52,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5,
		nRate = 90,		
	},
	[746]= ---võ đang.+ côn lôn
	{--"Đơn Tử Nam",746,342
		szNameDoPho = 
		{
			"Đồ phổ hoàng kim - Lăng Nhạc Thái Cực Kiếm","Đồ phổ Hoàng Kim - Lăng Nhạc Vô Ngã Thúc Đái","Đồ phổ hoàng kim - Lăng Nhạc Nộ Lôi Pháp Giới","Đồ phổ Hoàng Kim - Lăng Nhạc Vô Cực Huyền Ngọc Bội","Đồ phổ Hoàng Kim - Lăng Nhạc Thiên Địa Huyền Hoàng giới",
			"Đồ phổ Hoàng Kim - Cập Phong Chân Vũ Kiếm","Đồ phổ Hoàng Kim - Cập Phong Tam Thanh Phù ","Đồ phổ Hoàng Kim - Cập Phong Huyền Ti Tam Đoạn Cẩm","Đồ phổ Hoàng Kim - Cập Phong Thúy NGọc Huyền Hoàng Uyển","Đồ phổ Hoàng Kim - Cập Phong Thanh Tùng Pháp Giới",
		},
		tbPropDoPho = 
		{
			{6,1,354,1,0,0},{6,1,355,1,0,0},{6,1,356,1,0,0},{6,1,357,1,0,0},{6,1,358,1,0,0},
			{6,1,359,1,0,0},{6,1,360,1,0,0},{6,1,361,1,0,0},{6,1,362,1,0,0},{6,1,363,1,0,0},
		},
		tbItemIDTime = {116,117,118,119,120,121,122,123,124,125},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Thái Cực Quyền Phổ Quyển 3","Thái Cực Kiếm Phổ Quyển 2","Ngự Phong Thuật","Ngự Lôi Thuật","Ngự Tâm Thuật","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,33,1,0,0},{6,1,34,1,0,0},{6,1,50,1,0,0},{6,1,51,1,0,0},{6,1,52,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5,
		nRate = 90,
	},
	[748]= --cái bang. + Thiên nhẫn
	{---"Hàn Mông",748,321
		szNameDoPho = 
		{
			"Đồ phổ An Bang Băng Tinh Thạch Hạng Liên Mảnh 1","Đồ phổ An Bang Băng Tinh Thạch Hạng Liên Mảnh 2","Đồ phổ An Bang Băng Tinh Thạch Hạng Liên Mảnh 3","Đồ phổ An Bang Băng Tinh Thạch Hạng Liên Mảnh 4","Đồ phổ An Bang Băng Tinh Thạch Hạng Liên Mảnh 5",
			"Đồ phổ An Bang Cúc Hoa Thạch Chỉ Hoàn Mảnh 1","Đồ phổ An Bang Cúc Hoa Thạch Chỉ Hoàn Mảnh 2","Đồ phổ An Bang Cúc Hoa Thạch Chỉ Hoàn Mảnh 3","Đồ phổ An Bang Cúc Hoa Thạch Chỉ Hoàn Mảnh 4","Đồ phổ An Bang Cúc Hoa Thạch Chỉ Hoàn Mảnh 5",
			"Đồ phổ An Bang Điền Hoàng Thạch Ngọc Bội Mảnh 1","Đồ phổ An Bang Điền Hoàng Thạch Ngọc Bội Mảnh 2","Đồ phổ An Bang Điền Hoàng Thạch Ngọc Bội Mảnh 3","Đồ phổ An Bang Điền Hoàng Thạch Ngọc Bội Mảnh 4","Đồ phổ An Bang Điền Hoàng Thạch Ngọc Bội Mảnh 5",
			"Đồ phổ An Bang Kê Huyết Thạch Giới Chỉ Mảnh 1","Đồ phổ An Bang Kê Huyết Thạch Giới Chỉ Mảnh 2","Đồ phổ An Bang Kê Huyết Thạch Giới Chỉ Mảnh 3","Đồ phổ An Bang Kê Huyết Thạch Giới Chỉ Mảnh 4","Đồ phổ An Bang Kê Huyết Thạch Giới Chỉ Mảnh 5",
		},
		tbPropDoPho = 
		{
			{6,1,4353,1,0,0},{6,1,4354,1,0,0},{6,1,4355,1,0,0},{6,1,4356,1,0,0},{6,1,4357,1,0,0},
			{6,1,4358,1,0,0},{6,1,4359,1,0,0},{6,1,4360,1,0,0},{6,1,4361,1,0,0},{6,1,4362,1,0,0},
			{6,1,4363,1,0,0},{6,1,4364,1,0,0},{6,1,4365,1,0,0},{6,1,4366,1,0,0},{6,1,4367,1,0,0},
			{6,1,4368,1,0,0},{6,1,4369,1,0,0},{6,1,4370,1,0,0},{6,1,4371,1,0,0},{6,1,4372,1,0,0},
		},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Cái Bang Chưởng Pháp","Cái Bang Côn Pháp","Vân Long Kích","Lưu Tinh Đao Pháp","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,54,1,0,0},{6,1,55,1,0,0},{6,1,35,1,0,0},{6,1,36,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5, 
		nRate = 90,
	},
	[565]= --thiên nhẫn.
	{--"Đoạn Mộc Duệ",565,227
		szNameDoPho = 
		{
			"Đồ phổ Hoàng Kim - Ma Sát Quỷ Cốc U Minh Thương","Đồ phổ Hoàng Kim - Ma Sát Tàn Dương ánh Huyết Giáp","Đồ phổ Hoàng Kim - Ma Sát Xích Ký Tỏa Yêu Khấu","Đồ phổ Hoàng Kim - Ma Sát Cử Hỏa Liêu Thiên Hoàn","Đồ phổ Hoàng Kim - Ma Sát Vân Long Thổ Châu Giới",
			"Đồ phổ Hoàng Kim - Ma Thị Liệt Diệm Quán Miện","Đồ phổ Hoàng Kim - Ma Thị Lệ Ma Phệ Tâm Đái","Đồ phổ Hoàng Kim - Ma Thị Nghiệp Hỏa U Minh Giới","Đồ phổ Hoàng Kim - Ma Thị Huyết Ngọc Thất Sát Bội","Đồ phổ Hoàng Kim - Ma Thị sơn  Hải Phi Hồng Lý",
			"Đồ phổ Hoàng Kim - Ma Hoàng Kim Giáp Khôi","Đồ phổ Hoàng Kim - Ma Hoàng án Xuất Hổ Hạng Khuyên","Đồ phổ Hoàng Kim - Ma Hoàng Khê Cốc Thúc Yêu Đái","Đồ phổ Hoàng Kim - Ma Hoàng Huyết Y Thú Trạc","Đồ phổ Hoàng Kim - Ma Hoàng Dung Kim Đoạn Nhật Giới",
		},
		tbPropDoPho = 
		{
			{6,1,339,1,0,0},{6,1,340,1,0,0},{6,1,341,1,0,0},{6,1,342,1,0,0},{6,1,343,1,0,0},
			{6,1,344,1,0,0},{6,1,345,1,0,0},{6,1,346,1,0,0},{6,1,347,1,0,0},{6,1,348,1,0,0},
			{6,1,349,1,0,0},{6,1,350,1,0,0},{6,1,351,1,0,0},{6,1,352,1,0,0},{6,1,353,1,0,0},
		},
		tbItemIDTime = {101,102,103,104,105,106,107,108,109,110,111,112,113,114,115},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Vân Long Kích","Lưu Tinh Đao Pháp","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,35,1,0,0},{6,1,36,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5,
		nRate = 90,
	},
	[567]= --thúy yên.
	{--"Chung Linh Tú",567,181
		szNameDoPho = 
		{
			"Đồ phổ Hoàng Kim - Tê Hoàng Phụng Nghi Đao","Đồ phổ Hoàng Kim - Thê Hoàng Huệ Tâm Trường Sinh Khấu","Đồ phổ Hoàng Kim - Tê Hoàng Phong Tuyết Bạch Vân Thúc Đái","Đồ phổ Hoàng Kim - Tê Hoàng Băng Tung Cẩm Uyển","Đồ phổ Hoàng Kim - Tê Hoàng Thúy Ngọc Chỉ Hoàn",
			"Đồ phổ Hoàng Kim - Bích Hải Uyên Ương Liên Hoàn đao","Đồ phổ Hoàng Kim - Bích Hải Hoàn Châu Tuyên Thanh Cân","Đồ phổ Hoàng Kim - Bích Hải Hồng Linh Kim Ti Đái","Đồ phổ Hoàng Kim - Bích Hải Hồng Lăng Ba","Đồ phổ Hoàng Kim - Bích Hải Khiên Tế Chỉ Hoàn",
		},
		tbPropDoPho = 
		{
			{6,1,284,1,0,0},{6,1,285,1,0,0},{6,1,286,1,0,0},{6,1,287,1,0,0},{6,1,288,1,0,0},
			{6,1,289,1,0,0},{6,1,290,1,0,0},{6,1,291,1,0,0},{6,1,292,1,0,0},{6,1,293,1,0,0},
		},
		tbItemIDTime = {46,47,48,49,50,51,52,53,54,55},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Thúy Yên Đao Pháp","Thúy Yên Song Đao","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,40,1,0,0},{6,1,41,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5, 
		nRate = 90,
	},
	[583]= --cái bang.
	{--"Mạnh Thương Lương",583,181
		szNameDoPho = 
		{
			"Đồ phổ Hoàng Kim - Đồng Cừu Ngự Long Ngọc Bội","Đồ phổ Hoàng Kim - Đồng Cừu Giáng Long Cái Y","Đồ phổ Hoàng Kim - Đồng Cừu Tiềm Long Yêu Đái","Đồ phổ Hoàng Kim - Đồng Cừu Kháng Long Hộ Uyển","Đồ phổ Hoàng Kim - Đồng Cừu Kiến Long Ban Chỉ",
			"Đồ phổ Hoàng Kim - Địch Khái Lục Ngọc Trượng","Đồ phổ Hoàng Kim - Địch Khái Cửu Đại Cái Y","Đồ phổ Hoàng Kim - Địch Khái Triền Mãng Yêu Đái","Đồ phổ Hoàng Kim - Địch Khái Cẩu Tích Bì Hộ Uyển","Đồ phổ Hoàng Kim - Địch Khái Thảo Gian Thạch Giới",
		},
		tbPropDoPho = 
		{
			{6,1,329,1,0,0},{6,1,330,1,0,0},{6,1,331,1,0,0},{6,1,332,1,0,0},{6,1,333,1,0,0},
			{6,1,334,1,0,0},{6,1,335,1,0,0},{6,1,336,1,0,0},{6,1,337,1,0,0},{6,1,338,1,0,0},
		},
		tbItemIDTime = {91,92,93,94,95,96,97,98,99,100},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Cái Bang Chưởng Pháp","Cái Bang Côn Pháp","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,54,1,0,0},{6,1,55,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5, 
		nRate = 90,
	},
	[1365]= ---thiếu lâm.
	{--"Huyền Nan Đại Sư",1365,342
		szNameDoPho = 
		{
			"Đồ phổ Hoàng Kim - Mộng Long Chính Hoàng Tăng Mão","Đồ phổ Hoàng Kim - Mộng Long Kim Ti Chính Hồng Cà Sa","Đồ phổ Hoàng Kim - Mộng Long Huyền Ti Pháp Đái","Đồ phổ Hoàng Kim - Mộng Long Phật Pháp Huyền Bội","Đồ phổ Hoàng Kim - Mộng Long Tử Kim Bát Nhã Giới",
			"Đồ phổ Hoàng Kim - Phục Ma Tử Kim Côn","Đồ phổ Hoàng Kim - Phục Ma Vô Lượng Kim Cang Uyển","Đồ phổ Hoàng Kim - Phục Ma Ô Kim Nhuyễn Điều","Đồ phổ Hoàng Kim - Phục Ma Phật Tâm Nhuyễn Khấu","Đồ phổ Hoàng Kim - Phục Ma Phổ Độ Tăng Hài",
			"Đồ phổ Hoàng Kim - Tứ Không Giáng Ma Giới Đao","Đồ phổ Hoàng Kim - Tứ Không Đạt Ma Tăng Hài","Đồ phổ Hoàng Kim - Tứ Không Hộ Pháp Yêu Đái","Đồ phổ Hoàng Kim - Tứ Không Nhuyễn Bì Hộ Uyển","Đồ phổ Hoàng Kim - Tứ Không Giới Luật Pháp Giới",
		},
		tbPropDoPho = 
		{
			{6,1,239,1,0,0},{6,1,240,1,0,0},{6,1,241,1,0,0},{6,1,242,1,0,0},{6,1,243,1,0,0},
			{6,1,244,1,0,0},{6,1,245,1,0,0},{6,1,246,1,0,0},{6,1,247,1,0,0},{6,1,248,1,0,0},
			{6,1,249,1,0,0},{6,1,250,1,0,0},{6,1,251,1,0,0},{6,1,252,1,0,0},{6,1,253,1,0,0},
		},
		tbItemIDTime = {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Thiếu Lâm Quyền Pháp. Quyển 1","Thiếu Lâm Côn Pháp. Quyển 2","Thiếu Lâm Đao Pháp. Quyển 3","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,56,1,0,0},{6,1,57,1,0,0},{6,1,58,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5,
		nRate = 90,
	},
	[1368]= ---côn lôn.
	{---"Thanh Liên Tử",1368,875
		szNameDoPho = 
		{
			"Đồ phổ Hoàng Kim - Sương Tinh Thiên Niên Hàn Thiết","Đồ phổ Hoàng Kim - Sương Tinh Lưu Tinh Cản Nguyệt Khấu","Đồ phổ Hoàng Kim - Sương Tinh Thanh Phong Lũ Đái","Đồ phổ Hoàng Kim - Sương Tinh Thiên Thanh Băng Tinh Thủ","Đồ phổ Hoàng Kim - Sương Tinh Phong Bạo Chỉ Hoàn",
			"Đồ phổ Hoàng Kim - Lôi Khung Hàn Tùng Băng Bách Quan","Đồ phổ Hoàng Kim - Lôi Khung Thiên Địa Hộ Phù","Đồ phổ Hoàng Kim - Lôi Khung Phong Lôi Thanh Cẩm Đái","Đồ phổ Hoàng Kim - Lôi Khung Linh Ngọc Ôn Lôi","Đồ phổ Hoàng Kim - Lôi Khung Cửu Thiên Dẫn Lôi Giới",
			"Đồ phổ Hoàng Kim - Vụ ảo Bắc Minh Đạo Quán","Đồ phổ Hoàng Kim - Vụ Hoan Thái Uyên chân Vũ Liên","Đồ phổ Hoàng Kim - Vụ ảo Thúc Tâm Chỉ Hoàn","Đồ phổ Hoàng Kim - Vụ ảo Thanh ảnh Huyền Ngọc Bội","Đồ phổ Hoàng Kim - Vụ ảo Tung Phong Tuyết ảnh ngoa",
		},
		tbPropDoPho = 
		{
			{6,1,364,1,0,0},{6,1,365,1,0,0},{6,1,366,1,0,0},{6,1,367,1,0,0},{6,1,368,1,0,0},
			{6,1,369,1,0,0},{6,1,370,1,0,0},{6,1,371,1,0,0},{6,1,372,1,0,0},{6,1,373,1,0,0},
			{6,1,374,1,0,0},{6,1,375,1,0,0},{6,1,376,1,0,0},{6,1,377,1,0,0},{6,1,378,1,0,0},
		},
		tbItemIDTime = {126,127,128,129,130,131,132,133,134,135,136,137,138,139,140},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Ngự Phong Thuật","Ngự Lôi Thuật","Ngự Tâm Thuật","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,50,1,0,0},{6,1,51,1,0,0},{6,1,52,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5,
		nRate = 90,		
	},
	[1366]= --đường môn.
	{--"Đường Phi Yến",1366,342
		szNameDoPho = 
		{
			"Đồ phổ Hoàng Kim - Băng Hàn Đơn Chỉ Phi Đao","Đồ phổ Hoàng Kim - Băng Hàn Huyền Y Thúc Giáp","Đồ phổ Hoàng Kim - Băng Hàn Tâm Tiễn Yêu Khấu","Đồ phổ Hoàng Kim - Băng Hàn Huyền Thiên Băng Hỏa Bội","Đồ phổ Hoàng Kim - Băng Hàn Nguyệt ảnh Ngoa",
			"Đồ phổ Hoàng Kim - Thiên Quang Hoa Vũ Mạn Thiên","Đồ phổ Hoàng Kim - Thiên Quang Định Tâm Ngưng Thần phù ","Đồ phổ Hoàng Kim - Thiên Quang Sâm La Thúc Yêu","Đồ phổ Hoàng Kim - Thiên Quang Địa Hành Thiên Lý Ngoa","Đồ phổ Hoàng Kim - Thiên Quang Thúc Thiên Phược Địa Hoàn",
			"Đồ phổ Hoàng Kim - Sâm Hoang Phi Tinh Đoạt Hồn","Đồ phổ Hoàng Kim - Sâm Hoang Kim Tiền Liên Hoàn Giáp","Đồ phổ Hoàng Kim - Sâm Hoang Hồn Giảo Yêu Thúc","Đồ phổ Hoàng Kim - Sâm Hoang Huyền Thiết Tương Ngọc Bội","Đồ phổ Hoàng Kim - Sâm Hoang Tinh Vẫn Phi Lý ",
			"Đồ phổ Hoàng Kim - Địa Phách Ngũ Hành Liên Hoàn Quán","Đồ phổ Hoàng Kim - Địa Phách Hắc Diệm Xung Thiên Liên","Đồ phổ Hoàng Kim - Địa Phách Tích Lịch Lôi Hỏa Giới","Đồ phổ Hoàng Kim - Địa Phách Khấu Tâm Trạc","Đồ phổ Hoàng Kim - Địa Phách Phong Hàn Thúc Yêu",
		},
		tbPropDoPho = 
		{
			{6,1,309,1,0,0},{6,1,310,1,0,0},{6,1,311,1,0,0},{6,1,312,1,0,0},{6,1,313,1,0,0},
			{6,1,314,1,0,0},{6,1,315,1,0,0},{6,1,316,1,0,0},{6,1,317,1,0,0},{6,1,318,1,0,0},
			{6,1,319,1,0,0},{6,1,320,1,0,0},{6,1,321,1,0,0},{6,1,322,1,0,0},{6,1,323,1,0,0},
			{6,1,324,1,0,0},{6,1,325,1,0,0},{6,1,326,1,0,0},{6,1,327,1,0,0},{6,1,328,1,0,0},
		},
		tbItemIDTime = {71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Bạo Vũ Lê Hoa","Loạn Hoàn Kích","Nhiếp Hồn Nguyệt Anh","Cửu Cung Phi Tinh","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,27,1,0,0},{6,1,28,1,0,0},{6,1,45,1,0,0},{6,1,46,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5,
		nRate = 90,
	},
	[1367]= ---võ đang.
	{--"Từ Đại Nhạc",1367,342	
		szNameDoPho = 
		{
			"Đồ phổ hoàng kim - Lăng Nhạc Thái Cực Kiếm","Đồ phổ Hoàng Kim - Lăng Nhạc Vô Ngã Thúc Đái","Đồ phổ hoàng kim - Lăng Nhạc Nộ Lôi Pháp Giới","Đồ phổ Hoàng Kim - Lăng Nhạc Vô Cực Huyền Ngọc Bội","Đồ phổ Hoàng Kim - Lăng Nhạc Thiên Địa Huyền Hoàng giới",
			"Đồ phổ Hoàng Kim - Cập Phong Chân Vũ Kiếm","Đồ phổ Hoàng Kim - Cập Phong Tam Thanh Phù ","Đồ phổ Hoàng Kim - Cập Phong Huyền Ti Tam Đoạn Cẩm","Đồ phổ Hoàng Kim - Cập Phong Thúy NGọc Huyền Hoàng Uyển","Đồ phổ Hoàng Kim - Cập Phong Thanh Tùng Pháp Giới",
		},
		tbPropDoPho = 
		{
			{6,1,354,1,0,0},{6,1,355,1,0,0},{6,1,356,1,0,0},{6,1,357,1,0,0},{6,1,358,1,0,0},
			{6,1,359,1,0,0},{6,1,360,1,0,0},{6,1,361,1,0,0},{6,1,362,1,0,0},{6,1,363,1,0,0},
		},
		tbItemIDTime = {116,117,118,119,120,121,122,123,124,125},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Thái Cực Quyền Phổ Quyển 3","Thái Cực Kiếm Phổ Quyển 2","Ngự Phong Thuật","Ngự Lôi Thuật","Ngự Tâm Thuật","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,33,1,0,0},{6,1,34,1,0,0},{6,1,50,1,0,0},{6,1,51,1,0,0},{6,1,52,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5,
		nRate = 90,
	},
	[566]= --Thiên vương.
	{	---"Cổ Bách",739,341
		szNameDoPho = 
		{
			"Đồ phổ Hoàng Kim - Hám Thiên Kim Hoàn Đại Nhãn Thần Chùy","Đồ phổ Hoàng Kim - Hám Thiên Vũ Thần Tương Kim Giáp","Đồ phổ Hoàng Kim - Hám Thiên Uy Vũ Thúc Yêu Đái","Đồ phổ Hoàng Kim - Hám Thiên Hổ Đầu Khẩn Thúc Uyển","Đồ phổ Hoàng Kim - Hám Thiên Thừa Long Chiến Ngoa",
			"Đồ phổ Hoàng Kim - Kế Nghiệp Bôn Lôi Toàn Long Thương","Đồ phổ Hoàng Kim - Kế Nghiệp Huyền Vũ Hoàng Kim Khải","Đồ phổ Hoàng Kim - Kế Nghiệp Bạch Hổ Vô Song Khấu","Đồ phổ Hoàng Kim - Kế Nghiệp Hỏa Vân Kỳ Lân thủ ","Đồ phổ Hoàng Kim - Kế Nghiệp Chu Tước Lăng Vân Ngoa",
			"Đồ phổ Hoàng Kim - Ngự Long Lượng Ngân Bảo Đao","Đồ phổ hoàng kim - Ngự Long Chiến Thần Qua Trụy","Đồ phổ Hoàng Kim - Ngự Long Thiên Môn Thúc Yêu Hoàn","Đồ phổ Hoàng Kim - Ngự Long Tấn Phong Phát Cơ","Đồ phổ Hoàng Kim - Ngự Long Tuyệt Mệnh Chỉ Hoàn",
		},
		tbPropDoPho = 
		{
			{6,1,254,1,0,0},{6,1,255,1,0,0},{6,1,256,1,0,0},{6,1,257,1,0,0},{6,1,258,1,0,0},
			{6,1,259,1,0,0},{6,1,260,1,0,0},{6,1,261,1,0,0},{6,1,262,1,0,0},{6,1,263,1,0,0},
			{6,1,264,1,0,0},{6,1,265,1,0,0},{6,1,266,1,0,0},{6,1,267,1,0,0},{6,1,268,1,0,0},
		},
		tbItemIDTime = {16,17,18,19,20,21,22,23,24,25,26,27,28,29,30},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Thiên Vương Chùy Pháp. Quyển 1","Thiên Vương Thương Pháp. Quyển 2","Thiên Vương Đao Pháp","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,37,1,0,0},{6,1,38,1,0,0},{6,1,39,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5,
		nRate = 90,
	},
	[568]= --Nga My.
	{	---"Hà Linh Phiêu",739,341
		szNameDoPho = 
		{
			"Đồ phổ Hoàng Kim - Vô Gian ỷ Thiên Kiếm","Đồ phổ Hoàng Kim - Vô gian Thanh phong nhuyễn lữ","Đồ phổ Hoàng Kim - Vô Gian Phất Vân Ti Đái","Đồ phổ Hoàng Kim - Vô Gian Cầm Vận Hộ Uyển","Đồ phổ Hoàng Kim - Vô Gian Bạch Ngọc Bàn Chỉ ",
			"Đồ phổ Hoàng Kim - Vô Ma Ma Ni Quán","Đồ phổ Hoàng Kim - Vô ma thu thủy lưu quang đai","Đồ phổ Hoàng Kim - Vô Ma Băng Tinh Chỉ Hoàn","Đồ phổ Hoàng Kim - Vô Ma Tẩy Tượng Ngọc Khấu",
			"Đồ phổ Hoàng Kim - Vô Trần Ngọc Nữ Tố Tâm Quán","Đồ phổ Hoàng Kim - Vô Trần Thanh Tâm Hướng Thiện Châu","Đồ phổ Hoàng Kim - Vô Trần Từ Bi Ngọc Bàn Chỉ","Đồ phổ Hoàng Kim - Vô Trần Tịnh ảnh Lưu Tô","Đồ phổ hoàng kim - Vô Trần Phật Quang Chỉ Hoàn",
		},
		tbPropDoPho = 
		{
			{6,1,269,1,0,0},{6,1,270,1,0,0},{6,1,271,1,0,0},{6,1,272,1,0,0},{6,1,273,1,0,0},
			{6,1,274,1,0,0},{6,1,275,1,0,0},{6,1,276,1,0,0},{6,1,277,1,0,0},
			{6,1,279,1,0,0},{6,1,280,1,0,0},{6,1,281,1,0,0},{6,1,282,1,0,0},{6,1,283,1,0,0},
		},
		tbItemIDTime = {31,32,33,34,35,36,37,38,39,40,41,42,43,44,45},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Diệt Kiếm Mật Tịch","Nga Mi Phật Quan Chưởng Mật Tịch","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,42,1,0,0},{6,1,43,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5,
		nRate = 90,
	},
	[582]= --Ngũ Độc.
	{	---"Lam Y Y",739,341
			szNameDoPho = 
		{
			"Đồ phổ Hoàng Kim - U Lung Kim Xà Phát Đái","Đồ phổ Hoàng Kim - U Lung Xích Hiết Mật Trang","Đồ phổ Hoàng Kim - U Lung Thanh Ngô Triền Yêu","Đồ phổ Hoàng Kim - U Lung Ngân Thiềm Hộ Uyển","Đồ phổ Hoàng Kim - U Lung Mặc Thù Nhuyễn Lý",
			"Đồ phổ Hoàng Kim - Minh ảo Tà Sát Độc Nhận","Đồ phổ Hoàng Kim - Minh ảo U Cổ ám Y","Đồ phổ Hoàng Kim - Minh ảo Thanh Hiết Chỉ Hoàn","Đồ phổ Hoàng Kim - Minh ảo Hủ Cốt Hộ Uyển","Đồ phổ Hoàng Kim - Minh Hoan Song Hoàn Xà Khấu",
			"Đồ phổ Hoàng Kim - Chú Phược Phá Giáp Đầu Hoàn","Đồ phổ Hoàng Kim - Chú Phược Diệt Lôi Cảnh Phù ","Đồ phổ Hoàng Kim - Chú Phược U ảo Chỉ Hoàn","Đồ phổ Hoàng Kim - Chú Phược Xuyên Tâm Độc Uyển","Đồ phổ Hoàng Kim - Chú Phọc Thực Cốt Ngọc Bội",
		},
		tbPropDoPho = 
		{
			{6,1,294,1,0,0},{6,1,295,1,0,0},{6,1,296,1,0,0},{6,1,297,1,0,0},{6,1,298,1,0,0},
			{6,1,299,1,0,0},{6,1,300,1,0,0},{6,1,301,1,0,0},{6,1,302,1,0,0},{6,1,303,1,0,0},
			{6,1,304,1,0,0},{6,1,305,1,0,0},{6,1,306,1,0,0},{6,1,307,1,0,0},{6,1,308,1,0,0},
		},
		tbItemIDTime = {56,57,58,59,60,61,62,63,64,65,66,67,68,69,70},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Ngũ Độc Chưởng Pháp","Ngũ Độc Đao Pháp","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,47,1,0,0},{6,1,48,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5,
		nRate = 90,
	},
	[563]= --Thiên Nhẫn
	{	---"Gia Luật Tị Ly",739,341
		szNameDoPho = 
		{
			"Đồ phổ Hoàng Kim - Ma Sát Quỷ Cốc U Minh Thương","Đồ phổ Hoàng Kim - Ma Sát Tàn Dương ánh Huyết Giáp","Đồ phổ Hoàng Kim - Ma Sát Xích Ký Tỏa Yêu Khấu","Đồ phổ Hoàng Kim - Ma Sát Cử Hỏa Liêu Thiên Hoàn","Đồ phổ Hoàng Kim - Ma Sát Vân Long Thổ Châu Giới",
			"Đồ phổ Hoàng Kim - Ma Thị Liệt Diệm Quán Miện","Đồ phổ Hoàng Kim - Ma Thị Lệ Ma Phệ Tâm Đái","Đồ phổ Hoàng Kim - Ma Thị Nghiệp Hỏa U Minh Giới","Đồ phổ Hoàng Kim - Ma Thị Huyết Ngọc Thất Sát Bội","Đồ phổ Hoàng Kim - Ma Thị sơn  Hải Phi Hồng Lý",
			"Đồ phổ Hoàng Kim - Ma Hoàng Kim Giáp Khôi","Đồ phổ Hoàng Kim - Ma Hoàng án Xuất Hổ Hạng Khuyên","Đồ phổ Hoàng Kim - Ma Hoàng Khê Cốc Thúc Yêu Đái","Đồ phổ Hoàng Kim - Ma Hoàng Huyết Y Thú Trạc","Đồ phổ Hoàng Kim - Ma Hoàng Dung Kim Đoạn Nhật Giới",
		},
		tbPropDoPho = 
		{
			{6,1,339,1,0,0},{6,1,340,1,0,0},{6,1,341,1,0,0},{6,1,342,1,0,0},{6,1,343,1,0,0},
			{6,1,344,1,0,0},{6,1,345,1,0,0},{6,1,346,1,0,0},{6,1,347,1,0,0},{6,1,348,1,0,0},
			{6,1,349,1,0,0},{6,1,350,1,0,0},{6,1,351,1,0,0},{6,1,352,1,0,0},{6,1,353,1,0,0},
		},
		tbItemIDTime = {101,102,103,104,105,106,107,108,109,110,111,112,113,114,115},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Vân Long Kích","Lưu Tinh Đao Pháp","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,35,1,0,0},{6,1,36,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5,
		nRate = 90,
	},
	[562]= --Võ Đang.
	{	---"Đạo Thanh Chân Nhân",739,341
		szNameDoPho = 
		{
			"Đồ phổ hoàng kim - Lăng Nhạc Thái Cực Kiếm","Đồ phổ Hoàng Kim - Lăng Nhạc Vô Ngã Thúc Đái","Đồ phổ hoàng kim - Lăng Nhạc Nộ Lôi Pháp Giới","Đồ phổ Hoàng Kim - Lăng Nhạc Vô Cực Huyền Ngọc Bội","Đồ phổ Hoàng Kim - Lăng Nhạc Thiên Địa Huyền Hoàng giới",
			"Đồ phổ Hoàng Kim - Cập Phong Chân Vũ Kiếm","Đồ phổ Hoàng Kim - Cập Phong Tam Thanh Phù ","Đồ phổ Hoàng Kim - Cập Phong Huyền Ti Tam Đoạn Cẩm","Đồ phổ Hoàng Kim - Cập Phong Thúy NGọc Huyền Hoàng Uyển","Đồ phổ Hoàng Kim - Cập Phong Thanh Tùng Pháp Giới",
		},
		tbPropDoPho = 
		{
			{6,1,354,1,0,0},{6,1,355,1,0,0},{6,1,356,1,0,0},{6,1,357,1,0,0},{6,1,358,1,0,0},
			{6,1,359,1,0,0},{6,1,360,1,0,0},{6,1,361,1,0,0},{6,1,362,1,0,0},{6,1,363,1,0,0},
		},
		tbItemIDTime = {116,117,118,119,120,121,122,123,124,125},
		szName = {"Võ Lâm Mật Tịch","Tẩy Tuỷ Kinh","Lam Thủy Tinh","Tử Thủy Tinh","Lục Thủy Tinh","Tinh Hồng Bảo Thạch","Tiên Thảo Lộ","Thái Cực Quyền Phổ Quyển 3","Thái Cực Kiếm Phổ Quyển 2","Ngự Phong Thuật","Ngự Lôi Thuật","Ngự Tâm Thuật","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Thiết la hán","Phi Phong"},
		nProp = {{6,1,26,1,0,0},{6,1,22,1,0,0},{4,238,1,1,0,0},{4,239,1,1,0,0},{4,240,1,1,0,0},{4,353,1,1,0,0},{6,1,71,1,0,0},{6,1,33,1,0,0},{6,1,34,1,0,0},{6,1,50,1,0,0},{6,1,51,1,0,0},{6,1,52,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,23,1,0,0},{6,1,15,1,0,0}},
		nCount = 5,
		nRate = 90,
	},
}


BOSS_DEATH_SCRIPT = "\\script\\global\\pgaming\\missions\\bosshoangkim\\bossdai\\goldboss_death.lua";
TIME_BIGBOSS_REMOVE = 180*60*18;

BossDataSave = {};

function bigboss_toworld(nNumBoss)
	if not nNumBoss then 
		return 
	end
	
	local nTime = tonumber(GetLocalDate("%H"));
	for k=1,nNumBoss do 
		boss_pak = bigboss_getaboss();
		local nNpcIndex = AddNpcEx(unpack(boss_pak));
		SetNpcParam(nNpcIndex,1,boss_pak[1]); --lưu id boss.
		SetNpcDeathScript(nNpcIndex,BOSS_DEATH_SCRIPT);
		SetNpcTimer(nNpcIndex, TIME_BIGBOSS_REMOVE);
		local map_name = BossDataSave[nTime].record_boss[boss_pak[4] * 1000];
		local szMsg = format("Giang hồ đồn rằng %s đã xuất hiện ở %s ! Giang hồ ắt hẳn sẽ có một trận đẫm máu!",boss_pak[8],map_name);
		local szSub = format("<color=gold>%s<color> đã xuất hiện tại map: <color=green>%s (%d,%d) <color>",boss_pak[8],map_name,floor((boss_pak[5]/32)/8),floor((boss_pak[6]/32)/16));
		AddGlobalNews(szMsg)
		Msg2SubWorld(szSub);
	end
end

function bigboss_remove()
	for k,v in BossDataSave do 
		BossDataSave[k] = nil;
	end
end

--create new boss table
function bigboss_newboss(nTime)
	if not BossDataSave[nTime] then 
		BossDataSave[nTime] = {record_boss = {},new_boss = {}};
	end
end


--tạo 1 table boss.
function bigboss_getaboss()
	local ncount = getn(BIGBOSS_FILE_POS);
	local m_loop = 0;
	local szFile = "";
	local nTime = tonumber(GetLocalDate("%H"));
	
	local nTimeIndex = bigboss_newboss(nTime);
	if nTimeIndex == 0 then 
		print("BUG CREATE BIGBOSS_NEWBOSS FUNCTION");
		return 
	end
	
	local item = BossDataSave[nTime];
	
	--record_boss = {},new_boss = {}
	--lấy toạ độ map boss, và map name.
	while (1) do 
		m_loop = m_loop + 1;
		if m_loop == 1000 then break end;
		local nRFile = random(1,ncount);
		if not item.record_boss[nRFile*10] then 
			item.record_boss[nRFile*10] = nRFile;
			szFile =  BIGBOSS_FILE_POS[nRFile];
			break;
		end
	end
	
	local nMapBoss,nXBoss,nYBoss,zMapName = _getadata(szFile);
	m_loop = 0;
	
	--print(nMapBoss,nXBoss,nYBoss,zMapName,SubWorldID2Idx(nMapBoss)*1000,"show info case");
	--lưu map name.
	if not item.record_boss[SubWorldID2Idx(nMapBoss) * 1000]  then 
		item.record_boss[SubWorldID2Idx(nMapBoss) * 1000] = zMapName;
	end
	
	local boss_info = {};
	---lấy boss info id tên ..
	while (1) do 
		m_loop = m_loop + 1;
		if m_loop == 1000 then break end;
		local nRBoss = random(1,getn(BIGBOSS_SERVER_INFO));
		
		if not item.new_boss[nRBoss*10] then 
			item.new_boss[nRBoss*10] = nRBoss;
			boss_info = BIGBOSS_SERVER_INFO[nRBoss];
			break;
		end
	end
	--	[1]={	szName = "Huyền Giác Đại Sư",		nBossId = 740,	nRate = 322,	nSeries = 0,	nLevel = 95},

	local nBossID,nBossLevel,nBossSeries,szBossName = boss_info.nBossId,boss_info.nLevel,boss_info.nSeries,boss_info.szName;
	return {nBossID,nBossLevel,nBossSeries,SubWorldID2Idx(tonumber(nMapBoss)),tonumber(nXBoss)*32,tonumber(nYBoss)*32,1,szBossName,1};
end

--/**VINA-GAME**/
function _getadata(file)
	local totalcount = _GetTabFileHeight(file) - 1;
	id = random(totalcount);
	w = _GetTabFileData(file,id + 1,1);
	x = _GetTabFileData(file, id + 1, 2);
	y = _GetTabFileData(file, id + 1, 3);
	z = _GetTabFileData(file, id + 1, 4);
	print(y,z,"get data");
	return w,x,y,z;
end

function _GetIniFileData(mapfile, sect, key)
	if (IniFile_Load(mapfile, mapfile) == 0) then 
		print("Load IniFile Error!"..mapfile)
		return ""
	else
		return IniFile_GetData(mapfile, sect, key)	
	end
end

function _GetTabFileHeight(mapfile)
	if (TabFile_Load(mapfile, mapfile) == 0) then
		print("Load TabFileError!"..mapfile);
		return 0
	end
	return TabFile_GetRowCount(mapfile)
end;

function _GetTabFileData(mapfile, row, col)
	if (TabFile_Load(mapfile, mapfile) == 0) then
		print("Load TabFile Error!"..mapfile)
		return 0
	else
		if type( tonumber(TabFile_GetCell(mapfile, row, col)) ) == "number" then --number
			return tonumber(TabFile_GetCell(mapfile, row, col));
		else --string 
			return TabFile_GetCell(mapfile, row, col);
		end
	end
end
