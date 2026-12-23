Include("\\script\\lib\\composeex.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")


function shopliendau22()
	local tbOpt = {
		{"Mở An Bang Liên Đấu",anbangliendau},
		{"Mua Định Quốc Liên Đấu",dinhquocliendau},
		{"Mua Bôn Tiêu",muabontieu},
		{"Mua Lệnh Bài Vinh Dự",mualenhbaivinhdu},
		{"Mua Vô Danh",muavodanh},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua thuốc gì?<color>", tbOpt)
end;
--------------------------------------------------------------------------------
function muavodanh()
local szTitle = "Ngươi muốn đổi trang bị nào?";
	local tbOption = {}
		tinsert(tbOption, {"Mua Vô Danh Chỉ Hoàn", vodanhchihoan })
		tinsert(tbOption, {"Mua Vô Danh Giới Chỉ", vodanhgioichi })
		tinsert(tbOption, {"Kết thúc đối thoại."})
	CreateNewSayEx(szTitle, tbOption)
end

function vodanhchihoan()
local nDiemVinhDu=GetTask(2501)
	Describe("Điểm Vinh Dự cần: <color=yellow>: "..nDiemVinhDu.."/1000000<color>",11,
	"Ta đồng ý đổi/vodanhchihoan2",
	"Ta sẽ quay lại sau!/no"
	);
end

function vodanhchihoan2()
local nDiemVinhDu=GetTask(2501)
if (nDiemVinhDu < 1000000) then
	Say("Chưa đủ 1000000 Điểm Vinh Dự, không thể trao đổi.", 1, "ồ! Ta đi chuẩn bị thêm!/no");
return 1
end
AddGoldItem(0, 141)
SetTask(2501,GetTask(2501)-1000000)
end

function vodanhgioichi()
local nDiemVinhDu=GetTask(2501)
	Describe("Điểm Vinh Dự cần: <color=yellow>: "..nDiemVinhDu.."/1000000<color>",11,
	"Ta đồng ý đổi/vodanhgioichi2",
	"Ta sẽ quay lại sau!/no"
	);
end

function vodanhgioichi2()
local nDiemVinhDu=GetTask(2501)
if (nDiemVinhDu < 1000000) then
	Say("Chưa đủ 1000000 Điểm Vinh Dự, không thể trao đổi.", 1, "ồ! Ta đi chuẩn bị thêm!/no");
return 1
end
AddGoldItem(0, 142)
SetTask(2501,GetTask(2501)-1000000)
end
--------------------------------------------------------------------------------
function mualenhbaivinhdu()
local szTitle = "Ngươi muốn đổi trang bị nào?";
	local tbOption = {}
		tinsert(tbOption, {"Lệnh Bài Vinh Dự Hàn Thiết", hanthietlenh })
		tinsert(tbOption, {"Lệnh Bài Vinh Dự Thanh Đồng", thanhdonglenh })
		tinsert(tbOption, {"Lệnh Bài Vinh Dự Bạch Ngân", bachnganlenh })
		tinsert(tbOption, {"Lệnh Bài Vinh Dự Hoàng Kim", vinhduhoangkim })
		tinsert(tbOption, {"Kết thúc đối thoại."})
	CreateNewSayEx(szTitle, tbOption)
end

function vinhduhoangkim()
local nDiemVinhDu=GetTask(2501)/600
	AskClientForNumber("vinhduhoangkim2",0,nDiemVinhDu, "600/1: ")
end

function vinhduhoangkim2(n_key)
for k=1,n_key do
tbAwardTemplet:GiveAwardByList({tbProp = {6,1,1254,0,0,0}}, "test", 1);	
SetTask(2501,GetTask(2501)-600)
end
end

function bachnganlenh()
local nDiemVinhDu=GetTask(2501)/120
	AskClientForNumber("bachnganlenh2",0,nDiemVinhDu, "120/1: ")
end

function bachnganlenh2(n_key)
for k=1,n_key do
tbAwardTemplet:GiveAwardByList({tbProp = {6,1,1255,0,0,0}}, "test", 1);	
SetTask(2501,GetTask(2501)-120)
end
end

function thanhdonglenh()
local nDiemVinhDu=GetTask(2501)/60
	AskClientForNumber("thanhdonglenh2",0,nDiemVinhDu, "60/1: ")
end

function thanhdonglenh2(n_key)
for k=1,n_key do
tbAwardTemplet:GiveAwardByList({tbProp = {6,1,1256,0,0,0}}, "test", 1);	
SetTask(2501,GetTask(2501)-60)
end
end

function hanthietlenh()
local nDiemVinhDu=GetTask(2501)/12
	AskClientForNumber("hanthietlenh2",0,nDiemVinhDu, "12/1: ")
end

function hanthietlenh2(n_key)
for k=1,n_key do
tbAwardTemplet:GiveAwardByList({tbProp = {6,1,1257,0,0,0}}, "test", 1);	
SetTask(2501,GetTask(2501)-12)
end
end

--------------------------------------------------------------------------------
function muabontieu()
local nDiemVinhDu=GetTask(2501)
	Describe("Điểm Vinh Dự cần: <color=yellow>: "..nDiemVinhDu.."/20000<color>",11,
	"Ta đồng ý đổi/muabontieu2",
	"Ta sẽ quay lại sau!/no"
	);
end

function muabontieu2()
local nDiemVinhDu=GetTask(2501)
if (nDiemVinhDu < 20000) then
	Say("Chưa đủ 2000 Điểm Vinh Dự, không thể trao đổi.", 1, "ồ! Ta đi chuẩn bị thêm!/no");
return 1
end;
AddItem(0,10,6,10,0,0)
SetTask(2501,GetTask(2501)-20000)
end
--------------------------------------------------------------------------------
function anbangliendau()
local szTitle = "Ngươi muốn đổi trang bị nào?";
	local tbOption = {}
		tinsert(tbOption, {"Đổi An Bang Tinh Thạch Hạng Liên", anbangtinhthachhanglien })
		tinsert(tbOption, {"Đổi An Bang Cúc Hoa Thạch Chỉ Hoàn", anbanghoathachgioichi })
		tinsert(tbOption, {"Đổi An Bang Kê Huyết Thạch Giới Chỉ", anbangkehuyetthachgioichi })
		tinsert(tbOption, {"Đổi An Bang Điền Hoàng Thạch Ngọc Bội", anbangdienhoangthachngocboi })
		tinsert(tbOption, {"Kết thúc đối thoại."})
	CreateNewSayEx(szTitle, tbOption)
end

function dinhquocliendau()
local szTitle = "Ngươi muốn đổi trang bị nào?";
	local tbOption = {}
		tinsert(tbOption, {"Định Quốc Thanh Sa Trường Sam", dinhquocthanhsatruongsam })
		tinsert(tbOption, {"Định Quốc Ô Sa Phát Quán", dinhquocosaphatquan })
		tinsert(tbOption, {"Định Quốc Ngân Tàm Yêu Đái", dinhquocngantamyeudai })
		tinsert(tbOption, {"Định Quốc Xích Quyên Nhuyễn Ngoa", dinhquocxichquyennhuyenngoa })
		tinsert(tbOption, {"Định Quốc Tử Đằng Hộ Uyển", dinhquoctudonghouyen })
		tinsert(tbOption, {"Kết thúc đối thoại."})
	CreateNewSayEx(szTitle, tbOption)
end
--------------------------------------------------------------------------------
--=====================An Bang================================
function anbangtinhthachhanglien()
local nDiemVinhDu=GetTask(2501)
	Describe("<link=image[0]:\\Spr\\item\\equip\\nick\\obj-neck07.spr><link><enter>Điểm Vinh Dự cần: <color=yellow>: "..nDiemVinhDu.."/2000<color>",11,
	"Ta đồng ý đổi/daychuyendy",
	"Ta sẽ quay lại sau!/no"
	);
end

function daychuyendy()
local nDiemVinhDu=GetTask(2501)
if (nDiemVinhDu < 2000) then
	Say("Chưa đủ 2000 Điểm Vinh Dự, không thể trao đổi.", 1, "ồ! Ta đi chuẩn bị thêm!/no");
return 1
end
AddGoldItem(0, 394)
SetTask(2501,GetTask(2501)-2000)
end
-----------------------------
function anbanghoathachgioichi()
local nDiemVinhDu=GetTask(2501)
	Describe("<link=image[0]:\\Spr\\item\\equip\\ring\\obj-ring07.spr><link><enter>Điểm Vinh Dự cần: <color=yellow>: "..nDiemVinhDu.."/2000<color>",11,
	"Ta đồng ý đổi/nhan1dy",
	"Ta sẽ quay lại sau!/no"
	);
end

function nhan1dy()
local nDiemVinhDu=GetTask(2501)
if (nDiemVinhDu < 2000) then
	Say("Chưa đủ 2000 Điểm Vinh Dự, không thể trao đổi.", 1, "ồ! Ta đi chuẩn bị thêm!/no");
return 1
end;
AddGoldItem(0, 395)
SetTask(2501,GetTask(2501)-2000)
end
-----------------------------
function anbangkehuyetthachgioichi()
local nDiemVinhDu=GetTask(2501)
	Describe("<link=image[0]:\\Spr\\item\\equip\\ring\\obj-ring06.spr><link><enter>Điểm Vinh Dự cần: <color=yellow>: "..nDiemVinhDu.."/2000<color>",11,
	"Ta đồng ý đổi/nhan2dy",
	"Ta sẽ quay lại sau!/no"
	);
end

function nhan2dy()
local nDiemVinhDu=GetTask(2501)
if (nDiemVinhDu < 2000) then
	Say("Chưa đủ 2000 Điểm Vinh Dự, không thể trao đổi.", 1, "ồ! Ta đi chuẩn bị thêm!/no");
return 1
end;
AddGoldItem(0, 397)
SetTask(2501,GetTask(2501)-2000)
end
-----------------------------
function anbangdienhoangthachngocboi()
local nDiemVinhDu=GetTask(2501)
	Describe("<link=image[0]:\\Spr\\item\\equip\\waist\\obj-waist18.spr><link><enter>Điểm Vinh Dự cần: <color=yellow>: "..nDiemVinhDu.."/2000<color>",11,
	"Ta đồng ý đổi/ngocboidy",
	"Ta sẽ quay lại sau!/no"
	);
end

function ngocboidy()
local nDiemVinhDu=GetTask(2501)
if (nDiemVinhDu < 2000) then
	Say("Chưa đủ 2000 Điểm Vinh Dự, không thể trao đổi.", 1, "ồ! Ta đi chuẩn bị thêm!/no");
return 1
end;
AddGoldItem(0, 396)
SetTask(2501,GetTask(2501)-2000)
end
--=====================Định QUốc================================
function dinhquocthanhsatruongsam()
local nDiemVinhDu=GetTask(2501)
	Describe("<link=image[0]:\\Spr\\item\\equip\\armor\\obj-ma-cloth11-3.spr><link><enter>Điểm Vinh Dự cần: <color=yellow>: "..nDiemVinhDu.."/2000<color>",11,
	"Ta đồng ý đổi/aody",
	"Ta sẽ quay lại sau!/no"
	);
end

function aody()
local nDiemVinhDu=GetTask(2501)
if (nDiemVinhDu < 2000) then
	Say("Chưa đủ 2000 Điểm Vinh Dự, không thể trao đổi.", 1, "ồ! Ta đi chuẩn bị thêm!/no");
return 1
end;
AddGoldItem(0, 389)
SetTask(2501,GetTask(2501)-2000)
end
-----------------------------
function dinhquocosaphatquan()
local nDiemVinhDu=GetTask(2501)
	Describe("<link=image[0]:\\Spr\\item\\equip\\cap\\obj-ma-cap12-1.spr><link><enter>Điểm Vinh Dự cần: <color=yellow>: "..nDiemVinhDu.."/2000<color>",11,
	"Ta đồng ý đổi/nondy",
	"Ta sẽ quay lại sau!/no"
	);
end

function nondy()
local nDiemVinhDu=GetTask(2501)
if (nDiemVinhDu < 2000) then
	Say("Chưa đủ 2000 Điểm Vinh Dự, không thể trao đổi.", 1, "ồ! Ta đi chuẩn bị thêm!/no");
return 1
end
AddGoldItem(0, 390)
SetTask(2501,GetTask(2501)-2000)
end
-----------------------------
function dinhquocngantamyeudai()
local nDiemVinhDu=GetTask(2501)
	Describe("<link=image[0]:\\Spr\\item\\equip\\sash\\obj-sash17.spr><link><enter>Điểm Vinh Dự cần: <color=yellow>: "..nDiemVinhDu.."/2000<color>",11,
	"Ta đồng ý đổi/yeudaidy",
	"Ta sẽ quay lại sau!/no"
	);
end

function yeudaidy()
local nDiemVinhDu=GetTask(2501)
if (nDiemVinhDu < 2000) then
	Say("Chưa đủ 2000 Điểm Vinh Dự, không thể trao đổi.", 1, "ồ! Ta đi chuẩn bị thêm!/no");
return 1
end;
AddGoldItem(0, 393)
SetTask(2501,GetTask(2501)-2000)
end
-----------------------------
function dinhquocxichquyennhuyenngoa()
local nDiemVinhDu=GetTask(2501)
	Describe("<link=image[0]:\\Spr\\item\\equip\\boots\\obj-shoes06.spr><link><enter>Điểm Vinh Dự cần: <color=yellow>: "..nDiemVinhDu.."/2000<color>",11,
	"Ta đồng ý đổi/ngoady",
	"Ta sẽ quay lại sau!/no"
	);
end

function ngoady()
local nDiemVinhDu=GetTask(2501)
if (nDiemVinhDu < 2000) then
	Say("Chưa đủ 2000 Điểm Vinh Dự, không thể trao đổi.", 1, "ồ! Ta đi chuẩn bị thêm!/no");
return 1
end
AddGoldItem(0, 391)
SetTask(2501,GetTask(2501)-2000)
end
-----------------------------
function dinhquoctudonghouyen()

local nDiemVinhDu=GetTask(2501)
	Describe("<link=image[0]:\\Spr\\item\\equip\\bangle\\obj-bangle13.spr><link><enter>Điểm Vinh Dự cần: <color=yellow>: "..nDiemVinhDu.."/2000<color>",11,
	"Ta đồng ý đổi/houyendy",
	"Ta sẽ quay lại sau!/no"
	);
end

function houyendy()
local nDiemVinhDu=GetTask(2501)
if (nDiemVinhDu < 2000) then
	Say("Chưa đủ 2000 Điểm Vinh Dự, không thể trao đổi.", 1, "ồ! Ta đi chuẩn bị thêm!/no");
return 1
end;
AddGoldItem(0, 392)
SetTask(2501,GetTask(2501)-2000)
end
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function no()
end;
