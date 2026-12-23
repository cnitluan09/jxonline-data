Include("\\script\\global\\systemconfig.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")	
Include("\\script\\global\\vn\\extpointfunc_proc.lua")
Include("\\script\\activitysys\\npcdailog.lua")
IncludeLib("ITEM")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
function myplayersex()
	if GetSex() == 1 then 
		return "Nữ Hiệp";
	else
		return "Đại Hiệp";
	end
end
-------------------------------------------------------------------------
function main()
dofile("script/global/pgaming/npc/tientrang.lua")
if NPCTienTrang ~=1 then
	Talk(1,"","Tính năng này tạm đóng, xin hãy quay lại sau.")
	return 1
end
 if PhuongThucDoi == 1 then
		if (GetBoxLockState() == 0) then
		local tbOpt = {
			{"Ta Muốn Rút KNB",Rut_KNB},
			{"Đổi KNB Thành Tiền Đồng",KNBthanhTienDong},
			{"Nhân Tiện Ghé Qua Thôi",No},
		}
		CreateNewSayEx("<color=green>Tài Khoản: <color=red>"..GetAccount().."<color> - Nhân Vật: <color=red>"..GetName().."<color>\nKNB còn lại: <color=yellow>"..GetExtPoint(1).."<color>\nĐiểm Nạp Thẻ: <color=yellow>"..GetTask(5733).."<color>", tbOpt)
	else
		Talk(1,"","<color=green>"..myplayersex().." Hãy Mở Khóa Rương Trước<color>")
	end
	else
	if (GetBoxLockState() == 0) then
		local tbOpt = {
			{"Ta Muốn Rút tiền đồng",Rut_KNB},
			{"Nhân Tiện Ghé Qua Thôi",No},
		}
		CreateNewSayEx("<color=green>Tài Khoản: <color=red>"..GetAccount().."<color> - Nhân Vật: <color=red>"..GetName().."<color>\nTiền Đồng còn lại: <color=yellow>"..GetExtPoint(1).."<color>\nĐiểm Nạp Thẻ: <color=yellow>"..GetTask(5733).."<color>", tbOpt)
	else
		Talk(1,"","<color=green>"..myplayersex().." Hãy Mở Khóa Rương Trước<color>")
	end
 end
end
function Rut_KNB()
	if PhuongThucDoi == 1 then
	AskClientForNumber("RutKNB",0,500,"Số Lượng Rút")
	else
	AskClientForNumber("RutTienDong",0,500,"Số Lượng Rút")
	end
end
function RutKNB(num)
local nRuong = CalcFreeItemCellCount() 
if nRuong < 30 then
		Talk(1,"","Cần trống 30 ô rương chứa đồ")
		return 1
end 
	if (GetExtPoint(1) >= num) then
		SetTask(5733,GetTask(5733)+num)
		PayExtPoint(1,num)
		tbAwardTemplet:GiveAwardByList({tbProp={4,343,1,1,0,0},nCount=num},1)
		SetTask(5997,GetTask(5997)+num)
		Msg2Player("Chúc Mừng "..myplayersex().." Đã Rút Thành Công <color=yellow>"..num.."<color> KNB")
		WriteLogPro("dulieu/RutKimNguyenBao.txt",""..GetAccount().."  "..GetName().."\t "..tonumber(GetLocalDate("%Y%m%d%H%M")).."   "..GetIP().."\t Đã Rút "..num.." KNB");
	else
		Talk(1, "", "<color=red>"..myplayersex().." Đang Có: <color=yellow>"..GetExtPoint(1).."<color> KNB\n         Số Lượng Cần Rút: <color=yellow>"..num.."<color> KNB\n                    Còn Thiếu: <color=yellow>"..num-GetExtPoint(1).."<color> KNB<color>")
	end
end

function RutTienDong(num)
local nRuong = CalcFreeItemCellCount() 
if nRuong < 30 then
		Talk(1,"","Cần trống 30 ô rương chứa đồ")
		return 1
end 
	if (GetExtPoint(1) >= num) then
		SetTask(5733,GetTask(5733)+num)
		PayExtPoint(1,num)
		tbAwardTemplet:GiveAwardByList({tbProp={4,417,1,1,0,0},nCount=num},1)
		SetTask(5997,GetTask(5997)+num)
		Msg2Player("Chúc Mừng "..myplayersex().." Đã Rút Thành Công <color=yellow>"..num.."<color> Tiền Đồng")
		WriteLogPro("dulieu/RutKimNguyenBao.txt",""..GetAccount().."  "..GetName().."\t "..tonumber(GetLocalDate("%Y%m%d%H%M")).."   "..GetIP().."\t Đã Rút "..num.." Tiền Đồng");
	else
		Talk(1, "", "<color=red>"..myplayersex().." Đang Có: <color=yellow>"..GetExtPoint(1).."<color> Tiền Đồng\n         Số Lượng Cần Rút: <color=yellow>"..num.."<color> Tiền Đồng\n                    Còn Thiếu: <color=yellow>"..num-GetExtPoint(1).."<color> Tiền Đồng<color>")
	end
end

function KNBthanhTienDong()
	local nKNB = CalcEquiproomItemCount(4,343,1,-1)
	AskClientForNumber("doiknbthanhtiendong2",0,nKNB, "Nhập số lượng: ")
end

function doiknbthanhtiendong2(n_key)
local nRuong = CalcFreeItemCellCount() 
if nRuong < 30 then
		Talk(1,"","Cần trống 30 ô rương chứa đồ")
		return 1
	end 
for i=1,n_key do
		tbAwardTemplet:GiveAwardByList({tbProp = {4,417,0,0,0,0}, nCount = TyLeDoiKnbSangTienDong}, "test", 1);
		ConsumeEquiproomItem(1,4,343,1,-1)
	end
end;

function WriteLogPro(data,str)
	local Data2 = openfile(""..data.."", "a+");
	write(Data2,tostring(str));
	closefile(Data2);
end