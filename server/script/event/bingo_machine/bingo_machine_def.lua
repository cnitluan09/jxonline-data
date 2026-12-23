
BingoMachine = {}

S2C_RESULT = 1
S2C_DATA = 2


C2S_OPERATION_ROTATE = 1
C2S_OPERATION_AWARD = 2
C2S_OPERATION_OPEN = 3
C2S_OPERATION_SHOP = 4

ROTATE_SUCCESS = 0
ROTATE_ERROR_STATUS = 1
ROTATE_ERROR_PRINING = 2

S2C_GET_AWARD_SUCCESS = 0
S2C_GET_AWARD_ERR_NO_SPACE = 1
S2C_GET_AWARD_ERR_OTHER = 2



AWARD_TYPE =
{
	[1] = "A",
	[2] = "B",
	[3] = "C",
	[4] = "D",
	[5] = "E",
}

ODDS2COIN = 
{
	[1] = {1, 2}, --- 2 xu sẽ x1 vật phẩm trúng thưởng
	[2] = {5, 10}, ---- 10 xu sẽ x5 vật phẩm trúng thưởng
	[3] = {10, 20}, ---- 20 xu sẽ x10 vật phẩm trúng thưởng
}

tbBingoMachineAward = { 
	[1] = {szName = "Huyền Tinh 2", 
		[1] = {	
			[1]={szName="Huyền Tinh 2",tbProp={6,1,147,2,0,0,0}, tbParam={60}, nCount=1}, ---nCount=1 số lượng vật phẩm x với số xu đặt cược ở phía trên (nếu nhận xu sẽ không nhận vật phẩm)
			[2]={szName="Huyền Tinh 2",tbProp={6,1,147,2,0,0,0}, tbParam={60}, nCount=3},
			[3]={szName="Huyền Tinh 2",tbProp={6,1,147,2,0,0,0}, tbParam={60}, nCount=10},
			[4]={szName="Huyền Tinh 2",tbProp={6,1,147,2,0,0,0}, tbParam={60}, nCount=35},
			[5]={szName="Huyền Tinh 2",tbProp={6,1,147,2,0,0,0}, tbParam={60}, nCount=120},
	  	[6]={szName="Huyền Tinh 2",tbProp={6,1,147,2,0,0,0}, tbParam={60}, nCount=400},}, 
		[2] = {1, 3, 10, 35, 120, 400}}, --- số xu x với số xu đặt cược phía trên (nếu nhân vật phẩm sẽ không nhận xu)
	[2] = {szName = "Huyền Tinh 3", 
		[1] = {	
			[1]={szName="Huyền Tinh 3",tbProp={6,1,147,3,0,0,0}, tbParam={60}, nCount=1},
			[2]={szName="Huyền Tinh 3",tbProp={6,1,147,3,0,0,0}, tbParam={60}, nCount=3},
			[3]={szName="Huyền Tinh 3",tbProp={6,1,147,3,0,0,0}, tbParam={60}, nCount=10},
			[4]={szName="Huyền Tinh 3",tbProp={6,1,147,3,0,0,0}, tbParam={60}, nCount=35},
			[5]={szName="Huyền Tinh 3",tbProp={6,1,147,3,0,0,0}, tbParam={60}, nCount=120},
	  	[6]={szName="Huyền Tinh 3",tbProp={6,1,147,3,0,0,0}, tbParam={60}, nCount=400},}, 
		[2] = {1, 3, 10, 35, 120, 400}},
	[3] ={szName = "Huyền Tinh 4", 
		[1] = {	
			[1]={szName="Huyền Tinh 4",tbProp={6,1,147,4,0,0,0}, tbParam={60}, nCount=1},
			[2]={szName="Huyền Tinh 4",tbProp={6,1,147,4,0,0,0}, tbParam={60}, nCount=3},
			[3]={szName="Huyền Tinh 4",tbProp={6,1,147,4,0,0,0}, tbParam={60}, nCount=10},
			[4]={szName="Huyền Tinh 4",tbProp={6,1,147,4,0,0,0}, tbParam={60}, nCount=35},
			[5]={szName="Huyền Tinh 4",tbProp={6,1,147,4,0,0,0}, tbParam={60}, nCount=120},
	  	[6]={szName="Huyền Tinh 4",tbProp={6,1,147,4,0,0,0}, tbParam={60}, nCount=400},}, 
		[2] = {1, 3, 10, 35, 120, 400}},
	[4] ={szName = "Phúc Duyên Đại", 
		[1] = {	
			[1]={szName="Phúc Duyên Đại",tbProp={6,1,124,1,0,0}, nCount=1},
			[2]={szName="Phúc Duyên Đại",tbProp={6,1,124,1,0,0}, nCount=3},
			[3]={szName="Phúc Duyên Đại",tbProp={6,1,124,1,0,0}, nCount=10},
			[4]={szName="Phúc Duyên Đại",tbProp={6,1,124,1,0,0}, nCount=35},
			[5]={szName="Phúc Duyên Đại",tbProp={6,1,124,1,0,0}, nCount=120},
	  	[6]={szName="Phúc Duyên Đại",tbProp={6,1,124,1,0,0}, nCount=400},}, 
		[2] = {1, 3, 10, 35, 120, 400}},
	[5] = {szName = "KindBox", 
		[1] = {	
			[1]={szName="Tử Thủy Tinh",tbProp={4,239,1,1,0,0}, tbParam={60}, nCount=3},
			[2]={szName="Chiếu dạ ngọc sư tử",tbProp={0,10,5,10,0,0},nQuality = 1, nCount=1},},
		[2] = {20, 80}},		
}
tbBingoMachineAwardSpace = {
	[1] = {nWidth = 1, nHeight = 1, nFreeItemCellLimit = 0.005},
	[2] = {nWidth = 1, nHeight = 1, nFreeItemCellLimit = 0.005},
	[3] = {nWidth = 1, nHeight = 1, nFreeItemCellLimit = 0.005},
	[4] = {nWidth = 1, nHeight = 1, nFreeItemCellLimit = 0.005},
  [5] = {nWidth = 1, nHeight = 1, nFreeItemCellLimit = 1}}
	
tbEquipList = 
{
	[1] = 
	{
		[1]={szName="Kim Ô Cẩm Lan Tăng Mạo",tbProp={0,2056,},nQuality=1,},
		[2]={szName="Kim Ô Già Lam Tăng Mạo",tbProp={0,2066,},nQuality=1,},
		[3]={szName="Kim Ô Bàn Nhược Tăng Mạo",tbProp={0,2076,},nQuality=1,},
		[4]={szName="Kim Ô Chấn Nhạc Khôi",tbProp={0,2086,},nQuality=1,},
		[5]={szName="Kim Ô Chiếu Đảm Khôi",tbProp={0,2096,},nQuality=1,},
		[6]={szName="Kim Ô Lịch Huyết Khôi",tbProp={0,2106,},nQuality=1,},
		[7]={szName="Kim Ô Vô ý Phát Đái",tbProp={0,2116,},nQuality=1,},
		[8]={szName="Kim Ô Ngưng Sương Phát Đái",tbProp={0,2126,},nQuality=1,},
		[9]={szName="Kim Ô Đinh Hương Trâm",tbProp={0,2136,},nQuality=1,},
		[10]={szName="Kim Ô Anh Lạc Trâm",tbProp={0,2146,},nQuality=1,},
		[11]={szName="Kim Ô U Minh Phát Đái",tbProp={0,2156,},nQuality=1,},
		[12]={szName="Kim Ô Man Đà Phát Đái",tbProp={0,2166,},nQuality=1,},
		[13]={szName="Kim Ô Tuyệt Tình Quán",tbProp={0,2176,},nQuality=1,},
		[14]={szName="Kim Ô Bích Lạc Quán",tbProp={0,2186,},nQuality=1,},
		[15]={szName="Kim Ô Tịch Lịch Phát Quán",tbProp={0,2196,},nQuality=1,},
		[16]={szName="Kim Ô Thiết Cốt Đầu Hoàn",tbProp={0,2206,},nQuality=1,},
		[17]={szName="Kim Ô Long Huyết Đầu Hoàn",tbProp={0,2216,},nQuality=1,},
		[18]={szName="Kim Ô Dạng Phong Khôi",tbProp={0,2226,},nQuality=1,},
		[19]={szName="Kim Ô ánh Huyết Quán Miện",tbProp={0,2236,},nQuality=1,},
		[20]={szName="Kim Ô Lục Hợp Quán",tbProp={0,2246,},nQuality=1,},
		[21]={szName="Kim Ô Thái Hòa Quán",tbProp={0,2256,},nQuality=1,},
		[22]={szName="Kim Ô Nguyệt ảnh Đạo Quán",tbProp={0,2266,},nQuality=1,},
		[23]={szName="Kim Ô Tường Vân Đạo Quán",tbProp={0,2276,},nQuality=1,},
	},
	[2] = 
	{
		[1]={szName="Kim Ô Cẩm Lan Cà Sa",tbProp={0,2060,},nQuality=1,},
		[2]={szName="Kim Ô Già Lam Cà Sa",tbProp={0,2070,},nQuality=1,},
		[3]={szName="Kim Ô Bàn Nhược Cà Sa",tbProp={0,2080,},nQuality=1,},
		[4]={szName="Kim Ô Chấn Nhạc Khải",tbProp={0,2090,},nQuality=1,},
		[5]={szName="Kim Ô Chiếu Đảm Khải",tbProp={0,2100,},nQuality=1,},
		[6]={szName="Kim Ô Lịch Huyết Khải",tbProp={0,2110,},nQuality=1,},
		[7]={szName="Kim Ô Vô ý Sa Y",tbProp={0,2120,},nQuality=1,},
		[8]={szName="Kim Ô Ngưng Sương Sam",tbProp={0,2130,},nQuality=1,},
		[9]={szName="Kim Ô Đinh Hương Sam",tbProp={0,2140,},nQuality=1,},
		[10]={szName="Kim Ô Anh Lạc Sam",tbProp={0,2150,},nQuality=1,},
		[11]={szName="Kim Ô U Minh Cốt Y",tbProp={0,2160,},nQuality=1,},
		[12]={szName="Kim Ô Man Đà Bí Trang",tbProp={0,2170,},nQuality=1,},
		[13]={szName="Kim Ô Tuyệt Tình Giáp Y",tbProp={0,2180,},nQuality=1,},
		[14]={szName="Kim Ô Bích Lạc Giáp Y",tbProp={0,2190,},nQuality=1,},
		[15]={szName="Kim Ô Tịch Lịch Giáp Y",tbProp={0,2200,},nQuality=1,},
		[16]={szName="Kim Ô Thiết Cốt Cái Y",tbProp={0,2210,},nQuality=1,},
		[17]={szName="Kim Ô Long Huyết Cái Y",tbProp={0,2220,},nQuality=1,},
		[18]={szName="Kim Ô Dạng Phong Giáp Y",tbProp={0,2230,},nQuality=1,},
		[19]={szName="Kim Ô ánh Huyết Giáp",tbProp={0,2240,},nQuality=1,},
		[20]={szName="Kim Ô Lục Hợp Đạo Bào",tbProp={0,2250,},nQuality=1,},
		[21]={szName="Kim Ô Thái Hòa Đạo Bào",tbProp={0,2260,},nQuality=1,},
		[22]={szName="Kim Ô Nguyệt ảnh Đạo Bào",tbProp={0,2270,},nQuality=1,},
		[23]={szName="Kim Ô Tường Vân Đạo Bào",tbProp={0,2280,},nQuality=1,},
	},}
tbEquipSize = 
{
	[1] = {nWidth = 2, nHeight = 2, nFreeItemCellLimit = 1},	-- 盔
	[2] = {nWidth = 2, nHeight = 3, nFreeItemCellLimit = 1},  	-- 衣
}
