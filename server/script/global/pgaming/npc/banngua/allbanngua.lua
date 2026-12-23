Include("\\script\\lib\\composeex.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")
Include("\\script\\global\\login_head.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\taskweekly_lib.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\bittask_lib.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")


function scriptbannguaall()
	local tbOpt = {
		{"Mở Shop Bán Đồ",moshopbando},
		{"Mua Ngựa",muangua},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua gì?<color>", tbOpt)
end;
--------------------------------------------------------------------------------
function moshopbando()
Sale(183)
end
--------------------------------------------------------------------------------
function muangua()
	local tbOpt = {
		{"Đồng ý Mua",muangua2},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua gì?<color>", tbOpt)
end
function muangua2()
if( SubWorldIdx2ID( SubWorld ) == 11 ) then
	local tb = {
		"Ngươi muốn mua gì?",
	}
tinsert(tb,"Liệt Hồng Mã Cấp 1./#HongMa(1)") 
tinsert(tb,"Liệt Hồng Mã Cấp 2./#HongMa(2)") 
tinsert(tb,"Hồng Mã Cấp 3./#HongMa(3)") 
tinsert(tb,"Hồng Mã Cấp 4./#HongMa(4)") 
tinsert(tb,"Hồng Ly Cấp 5./#HongMa(5)") 
tinsert(tb,"Hồng Ly Cấp 6./#HongMa(6)") 
tinsert(tb,"Đại Uyển Hãn Huyết Mã 7./#HongMa(7)") 
tinsert(tb,"Đại Uyển Hãn Huyết Mã 8./#HongMa(8)") 
tinsert(tb,"Xích Ký 9./#HongMa(9)") 
tinsert(tb,"Xích Ký 10./#HongMa(10)") 
tinsert(tb,"Thoát./Quit")
	CreateTaskSay(tb)
elseif( SubWorldIdx2ID( SubWorld ) == 78 ) then
	local tb = {
		"Ngươi muốn mua gì?",
	}
tinsert(tb,"Liệt Hắc Mã Cấp 1./#HacMa(1)") 
tinsert(tb,"Liệt Hắc Mã Cấp 2./#HacMa(2)") 
tinsert(tb,"Hắc Mã Cấp 3./#HacMa(3)") 
tinsert(tb,"Hắc Mã Cấp 4./#HacMa(4)") 
tinsert(tb,"Hắc Kỳ Cấp 5./#HacMa(5)") 
tinsert(tb,"Hắc Kỳ Cấp 6./#HacMa(6)") 
tinsert(tb,"Đại Uyển Hắc Mã 7./#HacMa(7)") 
tinsert(tb,"Đại Uyển Hắc Mã 8./#HacMa(8)") 
tinsert(tb,"Ô Chùy 9./#HacMa(9)") 
tinsert(tb,"Ô Chùy 10./#HacMa(10)") 
tinsert(tb,"Thoát./Quit")
CreateTaskSay(tb)
elseif( SubWorldIdx2ID( SubWorld ) == 1 ) then
	local tb = {
		"Ngươi muốn mua gì?",
	}
tinsert(tb,"Liệt Bạch Mã Cấp 1./#BachMa(1)") 
tinsert(tb,"Liệt Bạch Mã Cấp 2./#BachMa(2)") 
tinsert(tb,"Bạch Mã Cấp 3./#BachMa(3)") 
tinsert(tb,"Bạch Mã Cấp 4./#BachMa(4)") 
tinsert(tb,"Ngọc Hoa Thông Cấp 5./#BachMa(5)") 
tinsert(tb,"Ngọc Hoa Thông Cấp 6./#BachMa(6)") 
tinsert(tb,"Đại Uyển Bạch Mã 7./#BachMa(7)") 
tinsert(tb,"Đại Uyển Bạch Mã 8./#BachMa(8)") 
tinsert(tb,"Túc Sương 9./#BachMa(9)") 
tinsert(tb,"Túc Sương 10./#BachMa(10)") 
tinsert(tb,"Thoát./Quit")
CreateTaskSay(tb)
elseif( SubWorldIdx2ID( SubWorld ) == 162 ) then
	local tb = {
		"Ngươi muốn mua gì?",
	}
tinsert(tb,"Liệt Hắc Mã Cấp 1./#HacMa(1)") 
tinsert(tb,"Liệt Hắc Mã Cấp 2./#HacMa(2)") 
tinsert(tb,"Hắc Mã Cấp 3./#HacMa(3)") 
tinsert(tb,"Hắc Mã Cấp 4./#HacMa(4)") 
tinsert(tb,"Hắc Kỳ Cấp 5./#HacMa(5)") 
tinsert(tb,"Hắc Kỳ Cấp 6./#HacMa(6)") 
tinsert(tb,"Đại Uyển Hắc Mã 7./#HacMa(7)") 
tinsert(tb,"Đại Uyển Hắc Mã 8./#HacMa(8)") 
tinsert(tb,"Ô Chùy 9./#HacMa(9)") 
tinsert(tb,"Ô Chùy 10./#HacMa(10)") 
tinsert(tb,"Thoát./Quit")
CreateTaskSay(tb)
elseif( SubWorldIdx2ID( SubWorld ) == 37 ) then
	local tb = {
		"Ngươi muốn mua gì?",
	}
tinsert(tb,"Liệt Bạch Mã Cấp 1./#BachMa(1)") 
tinsert(tb,"Liệt Bạch Mã Cấp 2./#BachMa(2)") 
tinsert(tb,"Bạch Mã Cấp 3./#BachMa(3)") 
tinsert(tb,"Bạch Mã Cấp 4./#BachMa(4)") 
tinsert(tb,"Ngọc Hoa Thông Cấp 5./#BachMa(5)") 
tinsert(tb,"Ngọc Hoa Thông Cấp 6./#BachMa(6)") 
tinsert(tb,"Đại Uyển Bạch Mã 7./#BachMa(7)") 
tinsert(tb,"Đại Uyển Bạch Mã 8./#BachMa(8)") 
tinsert(tb,"Túc Sương 9./#BachMa(9)") 
tinsert(tb,"Túc Sương 10./#BachMa(10)") 
tinsert(tb,"Thoát./Quit")
CreateTaskSay(tb)
elseif( SubWorldIdx2ID( SubWorld ) == 80 ) then
	local tb = {
		"Ngươi muốn mua gì?",
	}
tinsert(tb,"Liệt Thanh Mã Cấp 1./#ThanhMa(1)") 
tinsert(tb,"Liệt Thanh Mã Cấp 2./#ThanhMa(2)") 
tinsert(tb,"Thanh Thông Cấp 3./#ThanhMa(3)") 
tinsert(tb,"Thanh Thông Cấp 4./#ThanhMa(4)") 
tinsert(tb,"Tử Lưu Cấp 5./#ThanhMa(5)") 
tinsert(tb,"Tử Lưu Cấp 6./#ThanhMa(6)") 
tinsert(tb,"Đại Uyển Thanh Mã 7./#ThanhMa(7)") 
tinsert(tb,"Đại Uyển Thanh Mã 8./#ThanhMa(8)") 
tinsert(tb,"Hoa Lưu 9./#ThanhMa(9)") 
tinsert(tb,"Hoa Lưu 10./#ThanhMa(10)") 
tinsert(tb,"Thoát./Quit")
CreateTaskSay(tb)
elseif( SubWorldIdx2ID( SubWorld ) == 176 ) then
	local tb = {
		"Ngươi muốn mua gì?",
	}
tinsert(tb,"Liệt Thanh Mã Cấp 1./#HoangMa(1)") 
tinsert(tb,"Liệt Thanh Mã Cấp 2./#HoangMa(2)") 
tinsert(tb,"Thanh Thông Cấp 3./#HoangMa(3)") 
tinsert(tb,"Thanh Thông Cấp 4./#HoangMa(4)") 
tinsert(tb,"Tử Lưu Cấp 5./#HoangMa(5)") 
tinsert(tb,"Tử Lưu Cấp 6./#HoangMa(6)") 
tinsert(tb,"Đại Uyển Thanh Mã 7./#HoangMa(7)") 
tinsert(tb,"Đại Uyển Thanh Mã 8./#HoangMa(8)") 
tinsert(tb,"Hoa Lưu 9./#HoangMa(9)") 
tinsert(tb,"Hoa Lưu 10./#HoangMa(10)") 
tinsert(tb,"Thoát./Quit")
CreateTaskSay(tb)
else
	Talk(1,"","Tại đây không có bán gì ngươi cần đâu")
	return 1
end
end
--------------------------------------------------------------------------------
function HoangMa(nNum)
if nNum == 1 or nNum == 2 then nGia = 5000
elseif nNum == 3 or nNum == 4 then nGia = 10000
elseif nNum == 5 or nNum == 6 then nGia = 20000
elseif nNum == 7 or nNum == 8 then nGia = 50000
elseif nNum == 9 or nNum == 10 then nGia = 100000
end
	if GetCash() < nGia then
		Talk(1,"","Không đủ ngân "..nGia.." lượng")
		return 1
	end 		
		AddItem(0,10,0,nNum,0,0)
		Pay(nGia)
end
--------------------------------------------------------------------------------
function ThanhMa(nNum)
if nNum == 1 or nNum == 2 then nGia = 5000
elseif nNum == 3 or nNum == 4 then nGia = 10000
elseif nNum == 5 or nNum == 6 then nGia = 20000
elseif nNum == 7 or nNum == 8 then nGia = 50000
elseif nNum == 9 or nNum == 10 then nGia = 100000
end
	if GetCash() < nGia then
		Talk(1,"","Không đủ ngân "..nGia.." lượng")
		return 1
	end 		
		AddItem(0,10,1,nNum,0,0)
		Pay(nGia)
end
--------------------------------------------------------------------------------
function BachMa(nNum)
if nNum == 1 or nNum == 2 then nGia = 5000
elseif nNum == 3 or nNum == 4 then nGia = 10000
elseif nNum == 5 or nNum == 6 then nGia = 20000
elseif nNum == 7 or nNum == 8 then nGia = 50000
elseif nNum == 9 or nNum == 10 then nGia = 100000
end
	if GetCash() < nGia then
		Talk(1,"","Không đủ ngân "..nGia.." lượng")
		return 1
	end 		
		AddItem(0,10,2,nNum,0,0)
		Pay(nGia)
end
--------------------------------------------------------------------------------
function HacMa(nNum)
if nNum == 1 or nNum == 2 then nGia = 5000
elseif nNum == 3 or nNum == 4 then nGia = 10000
elseif nNum == 5 or nNum == 6 then nGia = 20000
elseif nNum == 7 or nNum == 8 then nGia = 50000
elseif nNum == 9 or nNum == 10 then nGia = 100000
end
	if GetCash() < nGia then
		Talk(1,"","Không đủ ngân "..nGia.." lượng")
		return 1
	end 		
		AddItem(0,10,3,nNum,0,0)
		Pay(nGia)
end
--------------------------------------------------------------------------------
function HongMa(nNum)
if nNum == 1 or nNum == 2 then nGia = 5000
elseif nNum == 3 or nNum == 4 then nGia = 10000
elseif nNum == 5 or nNum == 6 then nGia = 20000
elseif nNum == 7 or nNum == 8 then nGia = 50000
elseif nNum == 9 or nNum == 10 then nGia = 100000
end
	if GetCash() < nGia then
		Talk(1,"","Không đủ ngân "..nGia.." lượng")
		return 1
	end 		
		AddItem(0,10,4,nNum,0,0)
		Pay(nGia)
end
--------------------------------------------------------------------------------
function no()
end;
