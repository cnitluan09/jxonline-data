---------------Youtube PGaming---------------
IncludeLib("ITEM")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")
--=========Tiền vạn và EXP 3 mốc event===========--
nTienVanMoc1 = 1000000
nTienVanMoc1HienThi = nTienVanMoc1/10000
nKinhNghiemMoc1 = 10000000
nKinhNghiemMoc1HienThi = nKinhNghiemMoc1/1000000

nTienVanMoc2 = 2000000
nTienVanMoc2HienThi = nTienVanMoc2/10000
nKinhNghiemMoc2 = 20000000
nKinhNghiemMoc2HienThi = nKinhNghiemMoc2/1000000

nTienVanMoc3 = 5000000
nTienVanMoc3HienThi = nTienVanMoc3/10000
nKinhNghiemMoc3 = 50000000
nKinhNghiemMoc3HienThi = nKinhNghiemMoc3/1000000
--================================================--

-------------------------------------Tháng 1----------------------------------------------------------------------------------
local nYear  = tonumber(date("%y"));
local nTime1 = "20"..nYear.."0201"
tbBanhChungThuong = {
	[1] = {
		{nExp_tl=1000000},
	},
	[2] = {
		{szName="Huyền Tinh Cấp 2",tbProp={6,1,147,2,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Mặt nạ - Đầu Ông Địa", tbProp={0, 11, 72, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime1},
		{szName="Mặt nạ - Nam Sư", tbProp={0, 11, 73, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime1},
		{szName="Mặt nạ - Bắc Sư", tbProp={0, 11, 74, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime1},
	},
}

tbBanhChungHaoHan = {
	[1] = {
		{nExp_tl=3000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime1,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 3",tbProp={6,1,147,3,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Mặt nạ - Đầu Ông Địa", tbProp={0, 11, 72, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime1},
		{szName="Mặt nạ - Nam Sư", tbProp={0, 11, 73, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime1},
		{szName="Mặt nạ - Bắc Sư", tbProp={0, 11, 74, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime1},
	},
}

tbBanhChungThuongHan = {
	[1] = {
		{nExp_tl=5000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime1,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 4",tbProp={6,1,147,4,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Tiên Thảo Lộ Đặc Biệt",tbProp={6,1,1181,1,0,0},nCount=1,nExpiredTime=nTime1,nRate=0.5},
		{szName="Lệnh Bài Phong Lăng Độ",tbProp={4,489},nCount=1,nRate=0.1,nExpiredTime=nTime1},
		{szName="Tinh Hồng Bảo Thạch", tbProp={4,353,1,1,0,0},tbParam={60},nCount=1,nRate=0.005},	
		{szName="Lam Thủy Tinh",tbProp={4,238,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Lục Thủy Tinh",tbProp={4,240,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Tử Thủy Tinh",tbProp={4,239,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Mặt nạ - Đầu Ông Địa", tbProp={0, 11, 72, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime1},
		{szName="Mặt nạ - Nam Sư", tbProp={0, 11, 73, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime1},
		{szName="Mặt nạ - Bắc Sư", tbProp={0, 11, 74, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime1},
	},
}
-------------------------------------Tháng 2----------------------------------------------------------------------------------
local nYear  = tonumber(date("%y"));
local nTime2 = "20"..nYear.."0301"
tbPhongPhaoTieuThuong = {
	[1] = {
		{nExp_tl=10000},
	},
	[2] = {
		{szName="Mặt nạ - Đầu Ông Địa", tbProp={0, 11, 72, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime2},
		{szName="Mặt nạ - Nam Sư", tbProp={0, 11, 73, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime2},
		{szName="Mặt nạ - Bắc Sư", tbProp={0, 11, 74, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime2},
	},
}

tbPhongPhaoTrungThuong = {
	[1] = {
		{nExp_tl=300000},
	},
	[2] = {
		{szName="Huyền Tinh Cấp 2",tbProp={6,1,147,2,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Mặt nạ - Đầu Ông Địa", tbProp={0, 11, 72, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime2},
		{szName="Mặt nạ - Nam Sư", tbProp={0, 11, 73, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime2},
		{szName="Mặt nạ - Bắc Sư", tbProp={0, 11, 74, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime2},
	},
}

tbPhongPhaoDaiThuong = {
	[1] = {
		{nExp_tl=500000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime2,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 3",tbProp={6,1,147,3,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Mặt nạ - Đầu Ông Địa", tbProp={0, 11, 72, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime2},
		{szName="Mặt nạ - Nam Sư", tbProp={0, 11, 73, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime2},
		{szName="Mặt nạ - Bắc Sư", tbProp={0, 11, 74, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime2},
	},
}

tbPhongPhaoTieuDB = {
	[1] = {
		{nExp_tl=1000000},
	},
	[2] = {
		{szName="Huyền Tinh Cấp 2",tbProp={6,1,147,2,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Mặt nạ - Đầu Ông Địa", tbProp={0, 11, 72, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime2},
		{szName="Mặt nạ - Nam Sư", tbProp={0, 11, 73, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime2},
		{szName="Mặt nạ - Bắc Sư", tbProp={0, 11, 74, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime2},
	},
}

tbPhongPhaoTrungDB = {
	[1] = {
		{nExp_tl=3000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime2,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 3",tbProp={6,1,147,3,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Mặt nạ - Đầu Ông Địa", tbProp={0, 11, 72, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime2},
		{szName="Mặt nạ - Nam Sư", tbProp={0, 11, 73, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime2},
		{szName="Mặt nạ - Bắc Sư", tbProp={0, 11, 74, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime2},
	},
}

tbPhongPhaoDaiDB = {
	[1] = {
		{nExp_tl=5000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime2,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 4",tbProp={6,1,147,4,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Tiên Thảo Lộ Đặc Biệt",tbProp={6,1,1181,1,0,0},nCount=1,nExpiredTime=nTime2,nRate=0.5},
		{szName="Lệnh Bài Phong Lăng Độ",tbProp={4,489},nCount=1,nRate=0.1,nExpiredTime=nTime2},
		{szName="Tinh Hồng Bảo Thạch", tbProp={4,353,1,1,0,0},tbParam={60},nCount=1,nRate=0.005},	
		{szName="Lam Thủy Tinh",tbProp={4,238,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Lục Thủy Tinh",tbProp={4,240,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Tử Thủy Tinh",tbProp={4,239,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Mặt nạ - Đầu Ông Địa", tbProp={0, 11, 72, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime2},
		{szName="Mặt nạ - Nam Sư", tbProp={0, 11, 73, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime2},
		{szName="Mặt nạ - Bắc Sư", tbProp={0, 11, 74, 1, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime2},
	},
}
-------------------------------------Tháng 3----------------------------------------------------------------------------------
local nYear  = tonumber(date("%y"));
local nTime3 = "20"..nYear.."0401"
tbBoHoaCuc = {
	[1] = {
		{nExp_tl=2000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime3,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 3",tbProp={6,1,147,3,0,0,0}, tbParam={60},nCount=1,nRate=30},
	},
}

tbBoHoaHong = {
	[1] = {
		{nExp_tl=5000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime3,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 4",tbProp={6,1,147,4,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Tiên Thảo Lộ Đặc Biệt",tbProp={6,1,1181,1,0,0},nCount=1,nExpiredTime=nTime3,nRate=0.5},
		{szName="Lệnh Bài Phong Lăng Độ",tbProp={4,489},nCount=1,nRate=0.1,nExpiredTime=nTime3},
		{szName="Tinh Hồng Bảo Thạch", tbProp={4,353,1,1,0,0},tbParam={60},nCount=1,nRate=0.005},	
		{szName="Lam Thủy Tinh",tbProp={4,238,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Lục Thủy Tinh",tbProp={4,240,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Tử Thủy Tinh",tbProp={4,239,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
	},
}
-------------------------------------Tháng 4----------------------------------------------------------------------------------
local nYear  = tonumber(date("%y"));
local nTime4 = "20"..nYear.."0501"
tbLaCoChienThang = {
	[1] = {
		{nExp_tl=5000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime4,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 4",tbProp={6,1,147,4,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Tiên Thảo Lộ Đặc Biệt",tbProp={6,1,1181,1,0,0},nCount=1,nExpiredTime=nTime4,nRate=0.5},
		{szName="Lệnh Bài Phong Lăng Độ",tbProp={4,489},nCount=1,nRate=0.1,nExpiredTime=nTime4},
		{szName="Tinh Hồng Bảo Thạch", tbProp={4,353,1,1,0,0},tbParam={60},nCount=1,nRate=0.005},	
		{szName="Lam Thủy Tinh",tbProp={4,238,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Lục Thủy Tinh",tbProp={4,240,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Tử Thủy Tinh",tbProp={4,239,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
	},
}
-------------------------------------Tháng 5----------------------------------------------------------------------------------
local nYear  = tonumber(date("%y"));
local nTime5 = "20"..nYear.."0601"
tbBanhChayThuong = {
	[1] = {
		{nExp_tl=2000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime5,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 3",tbProp={6,1,147,3,0,0,0}, tbParam={60},nCount=1,nRate=30},
	},
}

tbBanhChayDB = {
	[1] = {
		{nExp_tl=5000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime5,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 4",tbProp={6,1,147,4,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Tiên Thảo Lộ Đặc Biệt",tbProp={6,1,1181,1,0,0},nCount=1,nExpiredTime=nTime5,nRate=0.5},
		{szName="Lệnh Bài Phong Lăng Độ",tbProp={4,489},nCount=0.1,nRate=3,nExpiredTime=nTime5},
		{szName="Tinh Hồng Bảo Thạch", tbProp={4,353,1,1,0,0},tbParam={60},nCount=1,nRate=0.005},	
		{szName="Lam Thủy Tinh",tbProp={4,238,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Lục Thủy Tinh",tbProp={4,240,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Tử Thủy Tinh",tbProp={4,239,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
	},
}
-------------------------------------Tháng 6----------------------------------------------------------------------------------
local nYear  = tonumber(date("%y"));
local nTime6 = "20"..nYear.."0701"
tbBanhKemNhuY = {
	[1] = {
		{nExp_tl=3000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime6,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 3",tbProp={6,1,147,3,0,0,0}, tbParam={60},nCount=1,nRate=30},
	},
}

tbBanhKemCatTuong = {
	[1] = {
		{nExp_tl=5000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime6,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 4",tbProp={6,1,147,4,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Tiên Thảo Lộ Đặc Biệt",tbProp={6,1,1181,1,0,0},nCount=1,nExpiredTime=nTime6,nRate=0.5},
		{szName="Lệnh Bài Phong Lăng Độ",tbProp={4,489},nCount=1,nRate=0.1,nExpiredTime=nTime6},
		{szName="Tinh Hồng Bảo Thạch", tbProp={4,353,1,1,0,0},tbParam={60},nCount=1,nRate=0.005},	
		{szName="Lam Thủy Tinh",tbProp={4,238,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Lục Thủy Tinh",tbProp={4,240,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Tử Thủy Tinh",tbProp={4,239,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
	},
}
-------------------------------------Tháng 7----------------------------------------------------------------------------------
local nYear  = tonumber(date("%y"));
local nTime7 = "20"..nYear.."0801"
tbThuyTuHoTien = {
	[1] = {
		{nExp_tl=5000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime7,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 4",tbProp={6,1,147,4,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Tiên Thảo Lộ Đặc Biệt",tbProp={6,1,1181,1,0,0},nCount=1,nExpiredTime=nTime7,nRate=0.5},
		{szName="Lệnh Bài Phong Lăng Độ",tbProp={4,489},nCount=1,nRate=0.1,nExpiredTime=nTime7},
		{szName="Tinh Hồng Bảo Thạch", tbProp={4,353,1,1,0,0},tbParam={60},nCount=1,nRate=0.005},	
		{szName="Lam Thủy Tinh",tbProp={4,238,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Lục Thủy Tinh",tbProp={4,240,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Tử Thủy Tinh",tbProp={4,239,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
	},
}
-------------------------------------Tháng 8----------------------------------------------------------------------------------
local nYear  = tonumber(date("%y"));
local nTime8 = "20"..nYear.."0901"
tbRuongBac = {
	[1] = {
		{nExp_tl=2000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime8,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 3",tbProp={6,1,147,3,0,0,0}, tbParam={60},nCount=1,nRate=30},
	},
}

tbHoangKimBaoHap = {
	[1] = {
		{nExp_tl=5000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime8,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 4",tbProp={6,1,147,4,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Tiên Thảo Lộ Đặc Biệt",tbProp={6,1,1181,1,0,0},nCount=1,nExpiredTime=nTime8,nRate=0.5},
		{szName="Lệnh Bài Phong Lăng Độ",tbProp={4,489},nCount=1,nRate=0.1,nExpiredTime=nTime8},
		{szName="Tinh Hồng Bảo Thạch", tbProp={4,353,1,1,0,0},tbParam={60},nCount=1,nRate=0.005},	
		{szName="Lam Thủy Tinh",tbProp={4,238,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Lục Thủy Tinh",tbProp={4,240,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Tử Thủy Tinh",tbProp={4,239,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
	},
}
-------------------------------------Tháng 9----------------------------------------------------------------------------------
local nYear  = tonumber(date("%y"));
local nTime9 = "20"..nYear.."1001"
tbHuyChuongQuocKhanh = {
	[1] = {
		{nExp_tl=5000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime9,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 4",tbProp={6,1,147,4,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Tiên Thảo Lộ Đặc Biệt",tbProp={6,1,1181,1,0,0},nCount=1,nExpiredTime=nTime9,nRate=0.5},
		{szName="Lệnh Bài Phong Lăng Độ",tbProp={4,489},nCount=1,nRate=0.1,nExpiredTime=nTime9},
		{szName="Tinh Hồng Bảo Thạch", tbProp={4,353,1,1,0,0},tbParam={60},nCount=1,nRate=0.005},	
		{szName="Lam Thủy Tinh",tbProp={4,238,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Lục Thủy Tinh",tbProp={4,240,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Tử Thủy Tinh",tbProp={4,239,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
	},
}
-------------------------------------Tháng 10----------------------------------------------------------------------------------
local nYear  = tonumber(date("%y"));
local nTime10 = "20"..nYear.."1101"
tbBanhTrungThuThuong = {
	[1] = {
		{nExp_tl=100000},
	},
	[2] = {
		{szName="Huyền Tinh Cấp 1",tbProp={6,1,147,1,0,0,0}, tbParam={60},nCount=1,nRate=30},
	},
}

tbBanhTrungThuDauXanh = {
	[1] = {
		{nExp_tl=200000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime10,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 1",tbProp={6,1,147,1,0,0,0}, tbParam={60},nCount=1,nRate=30},
	},
}

tbBanhTrungThuNhanTrung = {
	[1] = {
		{nExp_tl=500000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime10,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 2",tbProp={6,1,147,2,0,0,0}, tbParam={60},nCount=1,nRate=30},
	},
}

tbBanhTrungThuDB = {
	[1] = {
		{nExp_tl=1000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime10,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 2",tbProp={6,1,147,2,0,0,0}, tbParam={60},nCount=1,nRate=30},
	},
}

tbBanhTrungThuHatSen = {
	[1] = {
		{nExp_tl=2000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime10,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 3",tbProp={6,1,147,3,0,0,0}, tbParam={60},nCount=1,nRate=30},
	},
}

tbBanhTrungThuConHeo = {
	[1] = {
		{nExp_tl=5000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime10,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 4",tbProp={6,1,147,4,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Tiên Thảo Lộ Đặc Biệt",tbProp={6,1,1181,1,0,0},nCount=1,nExpiredTime=nTime10,nRate=0.5},
		{szName="Lệnh Bài Phong Lăng Độ",tbProp={4,489},nCount=1,nRate=0.1,nExpiredTime=nTime10},
		{szName="Tinh Hồng Bảo Thạch", tbProp={4,353,1,1,0,0},tbParam={60},nCount=1,nRate=0.005},	
		{szName="Lam Thủy Tinh",tbProp={4,238,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Lục Thủy Tinh",tbProp={4,240,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Tử Thủy Tinh",tbProp={4,239,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
	},
}
-------------------------------------Tháng 11----------------------------------------------------------------------------------
local nYear  = tonumber(date("%y"));
local nTime11 = "20"..nYear.."1201"
tbBiKiep = {
	[1] = {
		{nExp_tl=5000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime11,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 4",tbProp={6,1,147,4,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Tiên Thảo Lộ Đặc Biệt",tbProp={6,1,1181,1,0,0},nCount=1,nExpiredTime=nTime11,nRate=0.5},
		{szName="Lệnh Bài Phong Lăng Độ",tbProp={4,489},nCount=1,nRate=0.1,nExpiredTime=nTime11},
		{szName="Tinh Hồng Bảo Thạch", tbProp={4,353,1,1,0,0},tbParam={60},nCount=1,nRate=0.005},	
		{szName="Lam Thủy Tinh",tbProp={4,238,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Lục Thủy Tinh",tbProp={4,240,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Tử Thủy Tinh",tbProp={4,239,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
	},
}
-------------------------------------Tháng 12----------------------------------------------------------------------------------
local nYear  = tonumber(date("%y"));
local nYear2  = nYear+1
local nTime12 = "20"..nYear2.."0101"
tbNguoiTuyetDB = {
	[1] = {
		{nExp_tl=1000000},
	},
	[2] = {
		{szName="Huyền Tinh Cấp 2",tbProp={6,1,147,2,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Mặt nạ - Ông già noel", tbProp={0, 11, 70, 0, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime12},
		{szName="Mặt nạ - Thiên sứ giáng sinh", tbProp={0, 11, 71, 0, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime12},
		{szName="Mặt nạ - Tuần Lộc", tbProp={0,11,247,0,0,0},nCount=1,nRate = 30,nExpiredTime=nTime12},
		{szName="Mặt nạ - Tinh Linh", tbProp={0, 11, 248, 0, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime12},
	},
}

tbNguoiTuyetKhanChoangXanhDB = {
	[1] = {
		{nExp_tl=3000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime12,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 3",tbProp={6,1,147,3,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Mặt nạ - Ông già noel", tbProp={0, 11, 70, 0, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime12},
		{szName="Mặt nạ - Thiên sứ giáng sinh", tbProp={0, 11, 71, 0, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime12},
		{szName="Mặt nạ - Tuần Lộc", tbProp={0,11,247,0,0,0},nCount=1,nRate = 30,nExpiredTime=nTime12},
		{szName="Mặt nạ - Tinh Linh", tbProp={0, 11, 248, 0, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime12},
	},
}

tbNguoiTuyetKhanChoangDoDB = {
	[1] = {
		{nExp_tl=5000000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=nTime12,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 4",tbProp={6,1,147,4,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Tiên Thảo Lộ Đặc Biệt",tbProp={6,1,1181,1,0,0},nCount=1,nExpiredTime=nTime12,nRate=0.5},
		{szName="Lệnh Bài Phong Lăng Độ",tbProp={4,489},nCount=1,nRate=0.1,nExpiredTime=nTime12},
		{szName="Tinh Hồng Bảo Thạch", tbProp={4,353,1,1,0,0},tbParam={60},nCount=1,nRate=0.005},	
		{szName="Lam Thủy Tinh",tbProp={4,238,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Lục Thủy Tinh",tbProp={4,240,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Tử Thủy Tinh",tbProp={4,239,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Hạt Hoa hồng",tbProp={6,1,1006,1,0,0},nExpiredTime=nTime12,nCount=1,nRate=0.5},
		{szName="Hạt Thủy Tinh",tbProp={6,1,1007,1,0,0},nExpiredTime=nTime12,nCount=1,nRate=0.5},
		{szName="Hạt Hoàng Kim",tbProp={6,1,1008,1,0,0},nExpiredTime=nTime12,nCount=1,nRate=0.5},
		{szName="Hạt May Mắn",tbProp={6,1,1005,1,0,0},nExpiredTime=nTime12,nCount=1,nRate=0.5},
		{szName="Mặt nạ - Ông già noel", tbProp={0, 11, 70, 0, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime12},
		{szName="Mặt nạ - Thiên sứ giáng sinh", tbProp={0, 11, 71, 0, 0, 0},nCount=1,nRate = 30,nExpiredTime=nTime12},
		{szName="Mặt nạ - Tuần Lộc", tbProp={0,11,405,0,0,0},nQuality = 1,nCount=1,nRate = 30,nExpiredTime=nTime12},
		{szName="Mặt nạ - Tinh Linh", tbProp={0, 11, 248, 0, 0, 0},nQuality = 1,nCount=1,nRate = 30,nExpiredTime=nTime12},
	},
}
--------------------------------------------------------------------------------------------------------------------------------------------------
--																Mốc Event																		--
--------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------Moc 500-------------------------------------------------------------------------------------------------------------------------------------------

function Moc500()
	local nTienMoc1 = nJxb
	local nKinhNghiemMoc1 = nExp_tl
	if (CalcFreeItemCellCount() < 30) then
		Talk(1,"","Hãy Để Trống 30 Ô Rồi Nhận Thưởng")
		return
	end
	local tbAward = {
		[1] = {
		{szName="Ngân Lượng",nJxb=nTienVanMoc1,nCount=1},
		{szName="Kinh Nghiệm",nExp_tl=nKinhNghiemMoc1,nCount=1},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=43200,nRate=10},	
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=30},
		{szName="Huyền Tinh Cấp 2",tbProp={6,1,147,2,0,0,0}, tbParam={60},nCount=3,nRate=60},
	},

	}
	tbAwardTemplet:GiveAwardByList(tbAward,"Phần Thưởng Mốc "..nGioiHanMoc1.."") SetTask(NHANTHUONGMOC1,1)
	AddGlobalNews("<color=green>Chúc Mừng "..myplayersex().." "..GetName().." Đã Nhận Thưởng Mốc "..nGioiHanMoc1.." Event<color>")
end
--------------------------------------------------------Moc 1000---------------------------------------------------------------------------------------
function Moc1000()
	if (CalcFreeItemCellCount() < 30) then
		Talk(1,"","Hãy Để Trống 30 Ô Rồi Nhận Thưởng")
		return
	end
	local tbAward = {
	[1] = {
		{szName="Ngân Lượng",nJxb=nTienVanMoc2,nCount=1},
		{szName="Kinh Nghiệm",nExp_tl=nKinhNghiemMoc2,nCount=1},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=2,nExpiredTime=43200,nRate=10},	
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=30},
		{szName="Huyền Tinh Cấp 4",tbProp={6,1,147,4,0,0,0}, tbParam={60},nCount=3,nRate=60},
		},
	}
	tbAwardTemplet:GiveAwardByList(tbAward,"Phần Thưởng Mốc 1000") SetTask(NHANTHUONGMOC2,1)
	AddGlobalNews("<color=green>Chúc Mừng "..myplayersex().." "..GetName().." Đã Nhận Thưởng Mốc "..nGioiHanMoc2.." Event<color>")
end
----------------------------------------------------------Moc 2000--------------------------------------------------------------------------------
function Moc1500()
	if (CalcFreeItemCellCount() < 30) then
		Talk(1,"","Hãy Để Trống 30 Ô Rồi Nhận Thưởng")
		return
	end
	local tbAward = {
			[1] = {
		{szName="Ngân Lượng",nJxb=nTienVanMoc3,nCount=1},
		{szName="Kinh Nghiệm",nExp_tl=nKinhNghiemMoc3,nCount=1},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=5,nExpiredTime=43200,nRate=40},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=3,nRate=25},
		{szName="Huyền Tinh Cấp 5",tbProp={6,1,147,5,0,0,0}, tbParam={60},nCount=3,nRate=5},
		{szName="Tiên Thảo Lộ Đặc Biệt",tbProp={6,1,1181,1,0,0},nCount=1,nExpiredTime=43200,nRate=5},	
		{szName="Tinh Hồng Bảo Thạch", tbProp={4,353,1,1,0,0},nCount=1,nRate=5},	
		{szName="Lam Thủy Tinh",tbProp={4,238,1,1,0,0}, tbParam={60},nCount=1,nRate=5},
		{szName="Lục Thủy Tinh",tbProp={4,240,1,1,0,0}, tbParam={60},nCount=1,nRate=5},
		{szName="Tử Thủy Tinh",tbProp={4,239,1,1,0,0}, tbParam={60},nCount=1,nRate=5},
		{szName="Chiếu Dạ Ngọc Sư Tử ", tbProp={0,10,5,10,0,0},nCount=1,nRate = 1},
		{szName="Xích Thố ", tbProp={0,10,5,7,0,0},nCount=1,nRate = 1},
		{szName="Đích Lô ", tbProp={0,10,5,9,0,0},nCount=1,nRate = 1},
		{szName="Ô Vân Đạp Tuyết", tbProp={0,10,5,6,0,0},nCount=1,nRate = 1},
		{szName="Tuyệt ảnh", tbProp={0,10,5,8,0,0},nCount=1,nRate = 1},
		},
	}
	tbAwardTemplet:GiveAwardByList(tbAward,"Phần Thưởng Mốc 2000") SetTask(NHANTHUONGMOC3,1)
	AddGlobalNews("<color=green>Chúc Mừng "..myplayersex().." "..GetName().." Đã Nhận Thưởng Mốc "..nGioiHanMoc3.." Event<color>")
end