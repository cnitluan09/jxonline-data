-- Các hàm nhận điểm


IncludeLib("SETTING")
Include("\\script\\global\\fuyuan.lua")
Include("\\script\\dailogsys\\dailogsay.lua");
Include("\\script\\misc\\eventsys\\type\\npc.lua");

function CacLoaiDiem()
	local tbSay  = {"<dec>Ngươi muốn nhận loại điểm nào?"}
		tinsert(tbSay, "Tăng điểm kinh nghiệm/tangkinhnghiem")
		tinsert(tbSay, "Nâng cấp độ/dangcap200")
		tinsert(tbSay, "Thêm tiền vạn/tienvan")
		--tinsert(tbSay, "Tìm Năng/pointtiemnang")
		--tinsert(tbSay, "Kỷ Năng/pointkynang")
		tinsert(tbSay, "Thêm tiền đồng/tiendong")
		tinsert(tbSay, "Thêm kim nguyên bảo/knb")
		tinsert(tbSay, "Thêm danh vọng/danhvong")
		tinsert(tbSay, "Thêm phúc duyên/phucduyen")
		tinsert(tbSay, "Thêm tài lãnh đạo/tailanhdao")
		tinsert(tbSay, "Đổi Màu/trangthai")
		tinsert(tbSay, "Kết thúc đối thoại./no")
	CreateTaskSay(tbSay)
end

function CacLoaiDiem2()
	local tbSay  = {"<dec>Ngươi muốn nhận loại điểm nào?"}
		--tinsert(tbSay, "Tăng điểm kinh nghiệm/tangkinhnghiem")
		--tinsert(tbSay, "Nâng cấp độ/dangcap200")
		tinsert(tbSay, "Thêm tiền vạn/tienvan")
		--tinsert(tbSay, "Tìm Năng/pointtiemnang")
		--tinsert(tbSay, "Kỷ Năng/pointkynang")
		--tinsert(tbSay, "Thêm tiền đồng/tiendong")
		--tinsert(tbSay, "Thêm kim nguyên bảo/knb")
		tinsert(tbSay, "Thêm danh vọng/danhvong")
		--tinsert(tbSay, "Thêm phúc duyên/phucduyen")
		tinsert(tbSay, "Thêm tài lãnh đạo/tailanhdao")
		--tinsert(tbSay, "Đổi Màu/trangthai")
		tinsert(tbSay, "Kết thúc đối thoại./no")
	CreateTaskSay(tbSay)
end

function pointkynang()
AskClientForNumber("pointkynang1",0,1000,"Nhập Số Lượng:") 
end;
function pointkynang1(nNum)
AddMagicPoint(nNum)		---Nhận điểm kỹ năng
Msg2Player("Bạn nhận được <color=yellow>"..nNum.."<color> điểm Kỹ Năng.")
end

function pointtiemnang()
AskClientForNumber("pointtiemnang1",0,1000000,"Nhập Số Lượng:") 
end;
function pointtiemnang1(nNum)
AddProp(nNum)		---Nhận điểm tiềm năng
Msg2Player("Bạn nhận được <color=yellow>"..nNum.."<color> điểm Tiềm Năng.")
end

---------Trang Thai--------------
function trangthai()
local szTitle = "Xin chào <color=red>"..GetName().."<color>"
local tbOpt =
	{
		{"Luyện Công",luyencong},
		{"Chính Phái",chinhphai},
		{"Trung Lập",trunglap},
		{"Tà Phái",taphai},
		{"Sát Thủ",satthu},
		{"Trở Lại",main},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function luyencong()
SetCurCamp(0)
SetCamp(0)
end
function chinhphai()
SetCurCamp(1)
SetCamp(1)
end
function trunglap()
SetCurCamp(3)
SetCamp(3) 
end
function taphai()
SetCurCamp(2)
SetCamp(2) 
end
function satthu()
SetCurCamp(4)
SetCamp(4) 
end
----------------------------------------------------------------------

function tienvan()
	Earn(100000000);
	Msg2Player("Bạn nhận được 10.000 vạn lượng");
end

function tiendong()
AskClientForNumber("tiendong1",0,1999,"Nhập Số Lượng:") 
end;
function tiendong1(sltiendong)
for i = 1, sltiendong do
AddStackItem(1,4,417,1,1,0,0,0)
end
Msg2Player("Bạn nhận được <color=yellow>"..sltiendong.." <color>tiền đồng.")
end

function knb()
	if (CalcFreeItemCellCount() < 5) then
		Talk(1, "", "Hành trang của bạn không đủ 5 ô trống để nhận.")
	return end
	tbAwardTemplet:GiveAwardByList({tbProp={4,343,1,0,0,0}, nCount=5}, "Hỗ trợ thử nghiệm")
end

function danhvong()
	AddRepute(1000000)
	Msg2Player("Bạn nhận được 1.000.000 điểm danh vọng");
end

function phucduyen()
	FuYuan_Start();
	FuYuan_Add(1000000);
	Msg2Player("Bạn nhận được 1.000.000 điểm phúc duyên");
end

function tailanhdao()
	for i = 1, 250 do
		AddLeadExp(1000000000)
	end
	Msg2Player("Bạn nhận được 100 cấp tài lãnh đạo");
end

function dangcap200()
AskClientForNumber("level",0,200,"Nhập Cấp Độ:") 
end

function level(num)
local nCurLevel = GetLevel()
local nAddLevel = num - nCurLevel
ST_LevelUp(nAddLevel)
Msg2Player("Bạn nhận được <color=yellow>"..num.."<color> cấp độ.") 
end

function tangkinhnghiem()
	AddOwnExp(2000000000);
	Msg2Player("Bạn nhận được 2.000.000.000 điểm kinh nghiệm")
end

function conghien()
	AddContribution(1000000);
	Msg2Player("Bạn nhận được 1.000.000 điểm cống hiến")
end

function trungsinh()
	ST_DoTransLife();
end

-- pEventType:Reg("Tính năng thử nghiệm", "Các loại điểm", CacLoaiDiem);
-- pEventType:Reg("Lệnh bài Tân Thủ", "Các loại điểm", CacLoaiDiem);