Include("\\script\\activitysys\\functionlib.lua")
Include("\\script\\global\\titlefuncs.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\global\\fuyuan.lua")
Include("\\script\\lib\\log.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
-------------------------------------------------------------------------------------------
function myplayersex()
	if GetSex() == 1 then
		return "Nữ Hiệp"
	else
		return "Đại Hiệp"
	end
end

-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function thongtingamer() 
local nNam = tonumber(GetLocalDate("%Y")); 
local nThang = tonumber(GetLocalDate("%m")); 
local nNgay = tonumber(GetLocalDate("%d")); 
local nGio = tonumber(GetLocalDate("%H")); 
local nPhut = tonumber(GetLocalDate("%M")); 
local nGiay = tonumber(GetLocalDate("%S")); 
local nW, nX, nY = GetWorldPos()
local X = nX*32
local Y = nY*32
local zX = floor(nX/8)
local zY = floor(nY/16)
local nIdPlay = PlayerIndex 
local tbSay = {}
	tinsert(tbSay,"Thao tác lên người chơi - Nhập Tài Khoản/luachonid3")
	tinsert(tbSay,"Thoát/no")
	tinsert(tbSay,"Trở lại")
	Say("Xin Chào <color=red>"..GetName().."<color>!\nTọa độ hiện tại: <color=green>"..nW.."<color> <color=blue>"..nX.."/"..nY.."<color> \n<color>Index:           <color=green>"..nIdPlay.."<color>\nHiện Đang Có:    <bclr=red><color=yellow>["..GetPlayerCount().."]<color><bclr> người chơi trong game.\n", getn(tbSay), tbSay)
end

-----------------------------------------------------------------------Tim Theo Ten Tai Khoan------------------------------------------------------------------------------------------------------------------------
function luachonid3() 
	AskClientForString("TenTaiKhoan", "", 0,5000,"Tên Tài Khoản") 
end 

function TenTaiKhoan(nNameChar) 
local nNum = GetPlayerCount()
for i = 1, nNum+1000 do
		gmidx=PlayerIndex
		PlayerIndex=i
		TarName=GetAccount()
		PlayerIndex=gmidx
	if TarName == nNameChar then
		SetTaskTemp(200,i) 
		gmName=GetName() 
		gmidx=PlayerIndex 
		PlayerIndex=GetTaskTemp(200) 
		tk=GetAccount() 
		lev=GetLevel()
		xp=GetExp() 
		cam=GetCamp() 
		fac=GetFaction() 
		cash=GetCash() 
		lif=GetExtPoint(1)*100 --- 100 tương ứng 100 đồng
		nTienDong=CalcEquiproomItemCount(4,417,1,1)
		nDiemVip=GetTask(5793)
		nTransLife=GetTask(1963)
		knb=GetExtPoint(1)
		vnd=GetTask(5793)
		man=GetMana() 
		apo=GetEnergy() 
		spo=GetRestSP() 
		cr=GetColdR() 
		pr=GetTask(747) 
		phr=GetPhyR() 
		fr=GetFireR() 
		lr=GetLightR() 
		eng=GetEng() 
		dex=GetDex() 
		strg=GetStrg() 
		vit=GetVit() 
		w,x,y=GetWorldPos() 
		xinxi = GetInfo() 
		ObjName=GetName() 
		PlayerIndex=gmidx 
		Msg2Player("Nhân vật tên:<color=metal> "..ObjName.."<color> - ID: <color=green> "..i.."<color>"); 
		local tbSay =  {}
		local szAccount = GetAccount()
		tinsert(tbSay,"Thu Lại Tiền Của Gammer/RutTien")
		tinsert(tbSay,"Nạp thẻ cho người chơi/NapThe")
		tinsert(tbSay,"Thoát./no")
		tinsert(tbSay,"Trở lại.")            

		Say("<color=green>Tài Khoản: "..tk.." - Nhân Vật: "..ObjName.."\nCấp độ: "..lev.." - Kinh nghiệm: "..xp.."\nMàu: "..cam.." - Môn phái: "..fac.."\nNgân Lượng: "..(cash/10000).." vạn\nVị trí: "..w..","..x..","..y.." - Tiền Đồng: "..nTienDong.." Xu\nTiền nạp: "..vnd.." Đồng - Số tiền chưa rút: "..lif.." Đồng<color>", getn(tbSay), tbSay)
		return --end
	end 
end
	if TarName ~= nNameChar then
		Msg2Player("Không tìm thấy nhân vật tên <color=green>"..nNameChar.."<color>"); 
	end
end 
-------------------------------------------------------------------------------------------------------------------------
function RutTien()
	AskClientForNumber("XacNhanRut",0,100000000,"Nhập Số Tiền")
end
function XacNhanRut(num)
local KNB = num/TyLeNapThe--- 100 tương ứng 100 đồng
gmidx=PlayerIndex 
PlayerIndex=GetTaskTemp(200)
PayExtPoint(1,num/TyLeNapThe)--- 100 tương ứng 100 đồng
SetTask(5793,GetTask(5793)-num)
--SetTask(5733,GetTask(5733)-num/TyLeNapThe)
Msg2Player("Quản lý <color=pink>GM<color> Đã Thu Tiền Của Member <color=metal>"..num.."<color> Thành Công");
PlayerIndex=gmidx 
Msg2Player("Nhân vật <color=green>"..ObjName.."<color> Được GM Thu Lại <color=metal>"..num.."<color> Thành Công");
end
-------------------------------------------------------------------------------------------------------------------------
function NapThe()
	AskClientForNumber("XacNhanNap",0,100000000,"Nhập Số Tiền")
end
function XacNhanNap(num)
local KNB = num/TyLeNapThe--- 100 tương ứng 100 đồng
gmidx=PlayerIndex 
PlayerIndex=GetTaskTemp(200)
AddExtPoint(1,num/TyLeNapThe)--- 100 tương ứng 100 đồng
SetTask(5793,GetTask(5793)+num)
--SetTask(5733,GetTask(5733)+num/TyLeNapThe)
Msg2Player("Quản lý <color=pink>GM<color> Đã Chuyển <color=metal>"..num.." VND <color> <color=green>"..ObjName.."<color> Nhận Được <color=metal>"..KNB.."<color> Tiền Đồng Thành Công");
PlayerIndex=gmidx 
Msg2Player("Nhân vật <color=green>"..ObjName.."<color> Đả ủng Hộ Server <color=metal>"..num.." VND Và Nhận Được "..KNB.."<color> Tiền Đồng Thành Công");
end
