IncludeLib("SETTING")
IncludeLib("ITEM");
IncludeLib("FILESYS")
Include("\\script\\task\\system\\task_string.lua")
Include("\\script\\global\\titlefuncs.lua")
Include("\\script\\global\\judgeoffline.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\global\\fuyuan.lua")
Include("\\script\\missions\\leaguematch\\npc\\officer.lua")
IncludeLib("LEAGUE");
Include("\\script\\global\\skills_table.lua")
Include("\\script\\task\\lv120skill\\head.lua")
-- [stripped post-SHXT] Include("\\script\\task\\150skilltask\\g_task.lua")
Include("\\script\\misc\\daiyitoushi\\toushi_function.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\lib\\log.lua")
Include("\\script\\activitysys\\functionlib.lua")
Include("\\script\\item\\ib\\shenxingfu.lua")
Include("\\script\\global\\findboss.lua") 
Include("\\script\\global\\fuyuan.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\missions\\leaguematch\\npc\\officer.lua")


----------------------------------------------------------------------------------------------------------------------------------------------------------------
LENHBAI_ADMIN = "<#><link=image[0]:\\spr\\item\\sprADMIN.spr>Lệnh Bài GM: <link>"
local tbGMAccount = {"gm01", "gm02", "admin3", "mrbo1", "mrbo2"}
function main()
dofile("script/global/gm/gmroleitem1.lua")
local szAccount = GetAccount()
	for i=1, getn(%tbGMAccount) do
		if szAccount == %tbGMAccount[i] then
			local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
			local tbOpt =
				{
					{"Quản Lý Server",QLServer}, 
					{"Chức Năng Bang Hội",DMcreattongtest},
					{"Mở rộng rương",moruong},
					{"Nhận Point",Point}, 
					{"Nhận Trang Bị",TrangBi},				
					{"Nhận Vật Phẩm",NhanVatPham},
					{"Nhận Skill",NhanSkill},
					{"Tìm boss hoàng kim",TimBoss},
					{"Nhận Danh Hiệu",nhandanhhieu},
					{"Thay Đổi Trạng Thái",TrangThai},
					{"Lấy ITEM(MagicScript,QuesKey)",TaoItem},
					{"Lấy Trang Bị(GoldeQuip)",Glodequip},
					{"Hủy vật phẩm",DisposeItem},
					{"Di Chuyển Về Ba Lăng Huyện",GoBLH},
					{"Thoát"},
				}
				CreateNewSayEx(szTitle, tbOpt)
			return 1;
		end
	end
end

function CS5()
ST_DoTransLife()	
end

----HAM TEST GOI BOSS KHU VUC
TBBOSS  = 
{ --tên boss,id boss, tỷ lệ rơi đồ,series boss,nLevel
	[1]={	szName = "Huyền Giác Đại Sư",		nBossId = 740,	nRate = 322,	nSeries = 0,	nLevel = 95},
	[2]={	szName = "Đường Bất Nhiễm",			nBossId = 741,	nRate = 336,	nSeries = 1,	nLevel = 95},
	[3]={	szName = "Bạch Doanh Doanh",		nBossId = 742,	nRate = 336,	nSeries = 1,	nLevel = 95},
	[4]={	szName = "Thanh Tuyệt Sư Thái",		nBossId = 743,	nRate = 341,	nSeries = 2,	nLevel = 95},
	[5]={	szName = "Yên Hiểu Trái",			nBossId = 744,	nRate = 336,	nSeries = 2,	nLevel = 95},
	[6]={	szName = "Hà Nhân Ngã",			nBossId = 745,	nRate = 321,	nSeries = 3,	nLevel = 95},
	[7]={	szName = "Đơn Tử Nam",			nBossId = 746,	nRate = 341,	nSeries = 4,	nLevel = 95},
	[8]={	szName = "Tuyền Cơ Tử",			nBossId = 747,	nRate = 341,	nSeries = 4,	nLevel = 95},
	[9]={	szName = "Hàn Mông",			nBossId = 748,	nRate = 342,	nSeries = 3,	nLevel = 95},
	[10]={	szName = "Đoạn Mộc Duệ",			nBossId = 565,	nRate = 227,	nSeries = 3,	nLevel = 95},
}

function Auto_TestBoss()
	tb = {GetName().." bạn muốn thả boss nào?"}
	for k=1,getn(TBBOSS) do 
		tinsert(tb,format("%s/#PickBoss(%d)",TBBOSS[k].szName,k));
	end	
	tinsert(tb,"Để ta suy nghĩ đã/cancel");
	CreateTaskSay(tb)
end

function PickBoss(nIndex)
	if GetFightState() == 0 then 
		Talk(1,"","Không thể thả boss ở những nơi phi chiến đấu được.")
		return 
	end
	local item = TBBOSS[nIndex];
	local nw,nx,ny = GetWorldPos();
	local index = AddNpcEx(item.nBossId,item.nLevel,item.nSeries,SubWorldID2Idx(nw),nx*32,ny*32,1,item.szName,1);
	SetNpcDeathScript(index,"\\script\\global\\pgaming\\missions\\bosshoangkim\\bossdai\\goldboss_death.lua")		
	SetNpcParam(index,1,item.nBossId); --lưu id boss.
	SetNpcTimer(index,120*60*18)
	Msg2Player(item.szName.." đã xuất hiện");
end

function cancel()
end
------------------------------------------------------

function Test()
--local nMap,nX,nY = GetWorldPos();
--if nMap == 80 then
--Say("Map 80")
--else
--Say("Khong Phai Map 80")
--end
end

function DisposeItem()
GiveItemUI("Hủy vật phẩm", "Đại hiệp hãy cẩn trọng trong việc hủy vật phẩm, vật phẩm đã hủy không thể lấy lại được!", "DisposeConfirm", "onCancel", 1);
end

function DisposeConfirm(nCount)
	for i=1, nCount do
		local nItemIndex = GetGiveItemUnit(i)
		local strItem = GetItemName(nItemIndex)
		RemoveItemByIndex(nItemIndex)
		WriteLog(date("%Y%m%d %H%M%S").."\t".." GM Hủy Item "..GetAccount().."\t"..GetName().."\t".." Huỷ item "..strItem)
	end--for
	Msg2Player("Thao tác hủy vật phẩm thành công")
	Talk(1, "", "Thao tác thành công, kiểm tra lại!");	
end



-----------------------------------------------------------------------tbFaction------------------------------------------------------------------------
local tbFaction =
{
	[1] =
	{
		szShowName = "Thiếu Lâm",
		szFaction = "shaolin",
		nShortFaction = "sl",
		tbSkill = {318, 319, 321, 709, 1055, 1056, 1057,1220},
		tbRank={72},
	},
	[2] =
	{
		szShowName = "Thiên Vương Bang",
		szFaction = "tianwang",
		nShortFaction = "tw",
		tbSkill = {322, 325, 323, 708, 1058, 1059, 1060,1221},
		tbRank={69},
	},
	[3] =
	{
		szShowName = "Đường Môn",
		szFaction = "tangmen",
		nShortFaction = "tm",
		tbSkill = {339, 302, 342, 710, 1069, 1070, 1071,1223},
		tbRank={76},

	},
	[4] =
	{
		szShowName = "Ngũ Độc Giáo",
		szFaction = "wudu",
		nShortFaction = "wu",
		tbSkill = {353, 355, 711, 1066, 1067,1222},
		tbRank={80},
	},
	[5] =
	{
		szShowName = "Nga Mi",
		szFaction = "emei",
		nShortFaction = "em",
		tbSkill = {380, 328, 712, 1061, 1062, 1114,1224},
		tbRank={64},
	},
	[6] =
	{
		szShowName = "Thúy Yên",
		szFaction = "cuiyan",
		nShortFaction = "cy",
		tbSkill = {336, 337, 713, 1063, 1065,1225},
		tbRank={67},
	},
	[7] =
	{
		szShowName = "Cái Bang",
		szFaction = "gaibang",
		nShortFaction = "gb",
		tbSkill = {357, 359, 714, 1073, 1074,1227},
		tbRank={78},
	},
	[8] =
	{
		szShowName = "Thiên Nhẫn Giáo",
		szFaction = "tianren",
		nShortFaction = "tr",
		tbSkill = {361, 362, 715, 1075, 1076,1226},
		tbRank={81},
	},
	[9] =
	{
		szShowName = "Võ Đang",
		szFaction = "wudang",
		nShortFaction = "wd",
		tbSkill = {365, 368, 716, 1078, 1079,1228},
		tbRank={73},
	},
	[10] =
	{
		szShowName = "Côn Lôn",
		szFaction = "kunlun",
		nShortFaction = "kl",
		tbSkill = {372, 375, 717, 1080, 1081,1229 },
		tbRank={75},
	},
}
local tbFactionSeries =
{
[1] = {1, 2},
[2] = {3, 4},
[3] = {5, 6},
[4] = {7, 8},
[5] = {9, 10},
}
-----Quan Ly Server-------------------
function QLServer()
    local nNam = tonumber(GetLocalDate("%Y")); 
    local nThang = tonumber(GetLocalDate("%m")); 
    local nNgay = tonumber(GetLocalDate("%d")); 
    local nGio = tonumber(GetLocalDate("%H")); 
    local nPhut = tonumber(GetLocalDate("%M")); 
    local nGiay = tonumber(GetLocalDate("%S")); 
    local nW, nX, nY = GetWorldPos() 
    local nIdPlay = PlayerIndex 
    local tbSay = {}
			tinsert(tbSay,"Gọi Boss/Auto_TestBoss")
			tinsert(tbSay,"Thông tin người chơi./Show")
			tinsert(tbSay,"Thao tác lên người chơi./luachonid1")
			tinsert(tbSay,"Reload Script./ReLoadScript")
			tinsert(tbSay,"Thoát/no")
			tinsert(tbSay,"Trở lại.")
		Say("Xin Chào <color=red>"..GetName().."<color>!\nTọa độ hiện tại: <color=green>"..nW.."<color> <color=blue>"..nX.."/"..nY.."<color> \n<color>Index:           <color=green>"..nIdPlay.."<color>\nSố SHXT: <color=green>        "..GetTask(T_SonHaXaTac).."<color> mảnh.\nHiện Đang Có:    <bclr=red><color=yellow>["..GetPlayerCount().."]<color><bclr> người chơi trong game.\n", getn(tbSay), tbSay)
end 

function TimBoss() 
    findgoldboss(1,12) 
end  

function Show() 
AskClientForNumber("Show1",1,1180,"Nhập số tiền cần chuyển") 
end 


function Show1(num) 
local nNum = num + 20 
for i=num,nNum do 
    gmidx=PlayerIndex 
    PlayerIndex=i 
    TarName=GetName() 
    PlayerIndex=gmidx 
    Msg2Player("PlayIndex:<color=green> "..i.."<color> - Tên:<color=green> "..TarName..""); 
end 
end

function luachonid1() 
AskClientForNumber("one",0,5000,"Nhập ID người chơi") 
end 

function one(num) 
if ((num)>GetPlayerCount()) then 
Msg2Player("Không có nhân vật với ID: <color=green>"..num.."<color> được chọn !!"); 
else 
SetTaskTemp(200,num) 
    gmName=GetName() 
    gmidx=PlayerIndex 
    PlayerIndex=GetTaskTemp(200) 
    tk=GetAccount() 
    lev=GetLevel() 
    xp=GetExp() 
    cam=GetCamp() 
    fac=GetFaction() 
    cash=GetCash() 
    lif=GetExtPoint(1) 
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
    Msg2Player("Nhân vật tên:<color=metal> "..ObjName.."<color>"); 
    local tbSay=  {}
			tinsert(tbSay,"Tăng cấp độ cho người chơi./tangcap1")
			tinsert(tbSay,"Hổ trợ tiền đồng./bufskillsgm1")
			tinsert(tbSay,"Hổ trợ tiền vạn./themtienvan1")
			tinsert(tbSay,"Di chuyển nhân vật về BLH./move")
            tinsert(tbSay,"Add điểm cho người chơi../buffpoint")
            tinsert(tbSay,"Kích nhân vật./kick")
			tinsert(tbSay,"Cấm Chát./camchat")
			tinsert(tbSay,"Mở Chát./mochat")
            tinsert(tbSay,"Thoát./no")
			tinsert(tbSay,"Trở lại.")            
    Say("Tài Khoản:<color=green> "..tk.."<color>  - Nhân Vật   :<color=green> "..ObjName.."<color>\nCấp độ   :<color=green> "..lev.."<color>           - Kinh nghiệm: <color=green>"..xp.."%<color>\nMàu      :<color=green> "..cam.."<color>             - Môn phái   :<color=green>"..fac.."<color>\nTiền Mặt :<color=green> "..(cash/10000).." vạn<color> - Tiền Đồng  :<color=green>"..lif.." đồng<color>\nVị trí   : <color=blue>"..w.."<color>,<color=green>"..x.."<color>,<color=green>"..y.."<color>", getn(tbSay), tbSay)
    Msg2Player("Người chơi <color=cyan>"..xinxi) 
end 
end; 
function themtienvan1() 
AskClientForNumber("themtienvan",0,2000000000,"Nhập số tiền cần chuyển") 
end 
function themtienvan(num) 
nNum = num/10000 
gmidx=PlayerIndex 
PlayerIndex=GetTaskTemp(200) 
Msg2Player("Quản lý <color=green>"..gmName.."<color> đã thêm <color=metal>"..nNum.."<color> vạn lượng cho bạn !"); 
Earn(num) 
PlayerIndex=gmidx 
Msg2Player("Nhân vật <color=green>"..ObjName.."<color> được bạn thêm <color=metal>"..nNum.."<color> vạn lượng thành công"); 
end; 
function bufskillsgm1() 
AskClientForNumber("buffskillsgm",0,500,"số lượng tiền đồng") 
end 
function buffskillsgm(num) 
gmidx=PlayerIndex 
PlayerIndex=GetTaskTemp(200) 
Msg2Player("Quản lý <color=green>"..gmName.."<color> đã chuyển <color=metal>"..num.."<color> tiền đồng cho bạn !"); 
AddStackItem(num,4,417,1,1,0,0,0) 
PlayerIndex=gmidx 
Msg2Player("Nhân vật <color=green>"..ObjName.."<color> được bạn tăng <color=metal>"..num.."<color> tiền đồng thành công"); 
end;
function buffpoint() 
gmidx=PlayerIndex 
PlayerIndex=GetTaskTemp(200) 
Msg2Player("Quản lý <color=green>"..gmName.."<color> đã tăng điểm theo yêu cầu!"); 

PlayerIndex=gmidx 
Msg2Player("Nhân vật <color=green>"..ObjName.."<color> được bạn tăng điểm theo yêu cầu thành công"); 
end; 

function tangcap1() 
AskClientForNumber("tangcap",0,200,"cấp cần tăng") 
end 
function tangcap(num) 
gmidx=PlayerIndex 
PlayerIndex=GetTaskTemp(200) 
Msg2Player("Quản lý <color=green>"..gmName.."<color> đã tăng <color=metal>"..num.."<color> cấp độ cho bạn !"); 
for i=1,num  do 
AddOwnExp(999999999999) 
end 
PlayerIndex=gmidx 
Msg2Player("Nhân vật <color=green>"..ObjName.."<color> được bạn tăng <color=metal>"..num.."<color> cấp độ thành công"); 
end; 
function move() 
gmidx=PlayerIndex 
PlayerIndex=GetTaskTemp(200) 
w,x,y=GetWorldPos() 
if (w~=53) then 
SetFightState(0) 
NewWorld(53,200*8,200*16) 
else 
SetPos(1630, 3255) 
end 
Msg2Player("Quản lý <color=green>"..gmName.."<color> đã di chuyển bạn về Ba Lăng Huyện"); 
PlayerIndex=gmidx 
Msg2Player("Nhân vật <color=green>"..ObjName.."<color> được bạn di chuyển về Ba Lặng Huyện thành công"); 
end 

function kick() 
gmidx=PlayerIndex 
PlayerIndex=GetTaskTemp(200) 
Msg2Player("Quản lý <color=green>"..gmName.."<color> đã kick kẹt tài khoản cho bạn"); 
KickOutSelf() 
PlayerIndex=gmidx 
Msg2Player("Nhân vật <color=green>"..ObjName.."<color> được bạn kick kẹt tài khoản thành công"); 
end; 

function camchat() 
gmidx=PlayerIndex 
PlayerIndex=GetTaskTemp(200) 
SetChatFlag(1) 
Msg2Player("Bạn bị khóa Chát trên mọi tần số !") 
PlayerIndex=gmidx 
AddGlobalCountNews("Nhân Vật:<color=red> "..ObjName.."<color> Đã Bị Cấm Chat Trên Mọi Tần Số !",1) 
end 

function mochat() 
gmidx=PlayerIndex 
PlayerIndex=GetTaskTemp(200) 
SetChatFlag(0) 
Msg2Player("Bạn được mở khóa Chát trên mọi tần số !") 
PlayerIndex=gmidx 
AddGlobalCountNews("Nhân Vật:<color=green> "..ObjName.."<color> Được Mở Chat Trên Mọi Tần Số !",1)  
end

function laytoado()
local w,x,y = GetWorldPos()
local nIdPlay = PlayerIndex
Say("Máp số <color=Green>"..w.."<color> tọa độ <color=Yellow>"..x..", "..y)
end;

function NhapDuongDan(Link)
        local ReloadScript = LoadScript(Link);
        if (FALSE(ReloadScript )) then
            Msg2Player("Xuất hiện lỗi, không thể Reload!<enter><color=yellow>"..Link.."");
        else
            Msg2Player("<color=green>Reload thành công Script<color><enter><color=blue>"..Link.."");
        end
end

function ReLoadScript()
    return AskClientForString("NhapDuongDan", "", 1, 500, "<#>Nhập đường dẫn")
end  
----------BANG HOI--------------
Include("\\script\\global\\repute_head.lua")
Include("\\script\\misc\\league_cityinfo.lua")
function DMcreattongtest()
local strTongName = GetTongName()
if (strTongName == nil or strTongName == "") then
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Nhận Điều Kiện Tạo Bang Hội",dmcreatetong},
		{"Gia Nhập Bang Hội",dmjointong},
		{"Tạo Bang Hội",dmcreateit},
		{"Trở Lại",main},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
	else
	Say(szTitle,0)
end
end
function dmcreatetong()	
		SetCamp(4)
		SetCurCamp(4)
		AddRepute(1000);
		FuYuan_Start();
		FuYuan_Add(1000);
		AddLeadExp(2000000000)
		AddEventItem(195)
		Earn(1000000)
		if GetLevel() <= 100 then
			for i=1,100 do
				AddOwnExp(100000000)
			end
		end
Msg2Player("<color=yellow>Ngươi đã hội đủ tất cả điêu kiện để tạo Bang Hội!<color>")
end
function dmjointong()
if  GetCamp() ~= 4 then
		if GetLevel() <= 100 then
			for i=1,100 do
				AddOwnExp(100000000)
			end
		end
		SetCamp(4)
		SetCurCamp(4)
Msg2Player("<color=yellow>Gia nhập Bang hội thành công!<color>")
else
end
end
function dmcreateit()
	Tong_name,oper = GetTong()
	if (oper == 0) and (GetTask(99) == 1) then
		Say("Kiêm hiệp chưởng môn nhân:Khai sáng bang hội, mở rộng bá nghiệp." ,2,"Bắt đầu dựng bang/Direct_CreateTong","Đợi ta một chút/wait_a_moment")
	elseif (oper == 0) and (GetCamp() == 4) and (GetLevel() >= 50) and (GetReputeLevel(GetRepute()) >= 6) and (GetLeadLevel() >= 30) and (HaveItem(195) == 1) then
		Talk(6,"create_pay", "Người chơi: Kiêm hiệp chưởng môn nhân, xin hỏi ta phải làm như thế nào mới ca thể khai tông lập phái trở thành Bang chủ đây?", "Kiêm hiệp chưởng môn nhân: Đầu tiên ngươi phải có đủ năng lực lãnh đạo, có 16 người cùng chí hướng cùng ngươi lập bang, trải qua 3 ngày Khảo Nghiệm Kỳ ", "Chưởng môn nhân:  Nếu trong 3 ngày có người rời bang thì nội trong 3 ngày đó ngươi phải tìm người khác thay thế.", "Chưởng môn nhân:  Ngươi phải có đủ tài lãnh đạo và tín vật đó là Nhạc Vương Kiếm", "Người chơi: Nhạc Vương Kiêm ? Người nói là thanh kiêm này à ? ", "Kiêm hiệp chưởng môn nhân : Thì ra là ngươi đã có nó... Không tệ, quả nhiên tuổi trẻ tài cao!!! ")
	else	
		i = random(0,1)
		if (i == 0) then
			Talk(1,"", "Kiêm hiệp chưởng môn nhân: Nêu như muốn thành lập bang hội, ngươi có thể vì nó bỏ ra 1 lượng lớn thời gian, sức lực cùng tâm huyết, không thể nữa đường hủy bỏ." )
		else
			Talk(6,"", "Kiêm hiệp chưởng môn nhân:  Ngươi muốn hỏi điều kiện lập bang à? Để ta nói cho ngươi rõ.", "Kiêm hiệp chưởng môn nhân: đầu tiên phải xuất xư,  tiêp theo ngươi không thể ở bất kỳ bang hội nào khác, ngươi nhất đinh phải có danh vọng giang hồ, cuối cùng là tài lãnh đạo phải hơn 30 cấp.", "Kiêm hiệp chưởng môn nhân: Sau đó đi chiến trường tìm một thanh Nhạc Vương Kiêm làm bang chủ tín vật là được rồi.")
		end
	end
end

function create_pay()
	Say("Kiêm hiệp chưởng môn nhân: Ngươi cần lệ phi là 100 vạn lượng bạc." ,2,"Không thành vấn đê, ta có đem 100v lượng đây! /create_pay_yes","Ta không đem đủ tiên rồi. /create_pay_no")
end
function create_pay_yes()
	if (GetCash() >= 1000000) then
		Pay(1000000)		
		DelItem(195)		
		SetTask(99,1)				
		Direct_CreateTong()		
	else
		Talk(1,"", "Kiêm hiệp chưởng môn nhân: Việc duy trì bang hội rất tốn kém, người phải cố gắng cùng mọi người tích góp để Bang Hội được giàu mạnh. ")	end
end

function Direct_CreateTong()
	CreateTong(1)				
end
--------Nhan Point--------------
function Point()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Nhận Cấp Độ",capdo},
		{"Nhận Kinh Nghiệm",kinhnghiem},
		{"Tiền Vạn",tien},
		{"Tiền Đồng",tiendong},
		{"Kim Nguyên Bảo",knb},
		{"Danh Vọng, Phúc Duyên",danhvong},
		{"Điểm Kỹ Năng",pointkynang},
		{"Điểm Tiềm Năng",pointtiemnang},	
		{"Nhận Tài Lãnh Đạo",tailanhdao},		
		{"Nhận 1 triệu điểm tống kim",tongkim},
		{"Nhận 5 triệu điểm vinh dự",diemvinhdu},
		{"Nhận cống hiên bang",conghien},		
		{"Cộng điểm nhanh",add_prop},
		{"Trở Lại",main},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end

--------
function add_prop()
	local tbOpt = 
	{
		{"Tăng sức mạnh.", add_prop_str},
		{"Tăng thân pháp.", add_prop_dex},
		{"Tăng sinh khí.", add_prop_vit},
		{"Tăng nội công.", add_prop_eng},
		{"Thoát."}
	}
	CreateNewSayEx("<npc>Xin mời chọn tiềm năng cần tăng!", tbOpt)
end

function add_prop_str()
	AskClientForNumber("enter_str_num", 0, GetProp(), "Mời nhập chỉ số sức mạnh: ");
end
function add_prop_dex()
	AskClientForNumber("enter_dex_num", 0, GetProp(), "Mời nhập chỉ số thân pháp: ");
end
function add_prop_vit()
	AskClientForNumber("enter_vit_num", 0, GetProp(), "Mời nhập chỉ số sinh khí:");
end
function add_prop_eng()
	AskClientForNumber("enter_eng_num", 0, GetProp(), "Mời nhập chỉ số nội công: ");
end
function enter_str_num(n_key)
	if (n_key < 0 or n_key > GetProp()) then
		return
	end
	AddStrg(n_key);
end
function enter_dex_num(n_key)
	if (n_key < 0 or n_key > GetProp()) then
		return
	end
	AddDex(n_key);
end
function enter_vit_num(n_key)
	if (n_key < 0 or n_key > GetProp()) then
		return
	end
	AddVit(n_key);
end
function enter_eng_num(n_key)
	if (n_key < 0 or n_key > GetProp()) then
		return
	end
	AddEng(n_key);
end
----exp pet---------------
function exppet()
local partnerindex,partnerstate = PARTNER_GetCurPartner()      
PARTNER_AddExp(partnerindex,1000000000,1)
end
----Diem Vinh Du---------------
function diemvinhdu()
SetTask(2501, 50000000)
end
----Diem Tong Kim---------------
function tongkim()
SetTask(747, 1000000)
end
-------------
----Tài Lãnh Đạo---------------
function tailanhdao()
AddLeadExp(2000000000)
end
-------------
function conghien()
AddContribution(100000)
end
---Cap Do----
function capdo()
AskClientForNumber("level",0,200,"Nhập Cấp Độ:") 
end
function level(num)
local nCurLevel = GetLevel()
local nAddLevel = num - nCurLevel
ST_LevelUp(nAddLevel)
Msg2Player("Bạn nhận được <color=yellow>"..num.."<color> cấp độ.") 
end
---EXP-----
function kinhnghiem()
AskClientForNumber("kinhnghiem1",0,9999999999999999,"Nhập EXP") 
end
function kinhnghiem1(nNum)
AddOwnExp(nNum)
Msg2Player("Bạn nhận được <color=yellow>"..nNum.."<color> kinh nghiệm.") 
end
---Tien Van---
function tien()
AskClientForNumber("tienvan",0,10000000,"Nhập Số Lượng:") 
end
function tienvan(slkv)
local money= slkv*10000
local giatrikv=money/10000
Earn(money)
Msg2Player(format("Bạn nhận được <color=yellow>%s vạn<color>.",giatrikv))
end
---Tien Dong---
function tiendong()
AskClientForNumber("tiendong1",0,1000,"Nhập Số Lượng:") 
end;
function tiendong1(sltiendong)
for i = 1, sltiendong do
AddStackItem(1,4,417,1,1,0,0,0)
end
Msg2Player("Bạn nhận được <color=yellow>"..sltiendong.." <color>tiền đồng.")
end
----KNB------
function knb()
AskClientForNumber("layknb",0,100000,"Nhập Số Lượng:") 
end
function layknb(slknb)
for i=1, slknb do
AddEventItem(343)
end
Msg2Player("Bạn nhận được <color=yellow>"..slknb.." <color>KNB.")
end
----DanhVong-PhucDuyen----
function danhvong()
AskClientForNumber("danhvongINPUT",0,100000,"Nhập Số Lượng:") 
end
function danhvongINPUT(nNum)
AddRepute(nNum);
FuYuan_Start();			---Nhận Danh Vọng và Phúc Duyên
FuYuan_Add(nNum);
Msg2Player("Bạn nhận được "..nNum.." điểm Danh Vọng.")
end
-----Ky nang-Tiem nang---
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

---------Trang Bi--------------
function TrangBi()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Nhận Đồ Xanh",laydoxanh},
		{"Nhận Đồ Tím",laydotim},
		{"Nhận An Bang, Kim Phong, Định Quốc",ab_kp_dq},
		{"Nhận Trang Bị HKMP",setHKMPT1},
		{"Nhận Vũ Khí HKMP", vkHKMP},
		{"Nhận Trấn Bang Chi Bảo", TBCB},
		{"Nhận Trang Bị Hiếm", TBHiem},
		{"Nhận Ngựa", nhanngua},
		{"Trở Lại",main},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end


----AN BANG - KIM PHONG - DINH QUOC----
function ab_kp_dq()
local szTitle = LENHBAI_ADMIN.."<#>Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"An Bang",anbang}, 
		{"Kim Phong",kimphong}, 
		{"Định Quốc",dinhquoc}, 
		{"Trở Lại",TrangBi},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function anbang()
for i=408,411  do
AddGoldItem(0, i)
end
end
function kimphong()
for i=177,185  do
AddGoldItem(0, i)
end
end
function dinhquoc()
for i=389,393  do
AddGoldItem(0, i)
end
end
---HKMP----
function setHKMPT1()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Thiếu Lâm Quyền",hkmp,{1}},
		{"Thiếu Lâm Côn",hkmp,{2}},
		{"Thiếu Lâm Đao",hkmp,{3}},
		{"Thiên Vương Chùy",hkmp,{4}},
		{"Thiên Vương Thương",hkmp,{5}},
		{"Thiên Vương Đao",hkmp,{6}},
		{"Nga Mi Kiếm",hkmp,{7}},
		{"Nga Mi Chưởng",hkmp,{8}},
		{"Nga Mi Buff",hkmp,{9}},
		{"Thúy Yên Đơn Đao",hkmp,{10}},
		{"Thúy Yên Song Đao",hkmp,{11}},
		{"Ngũ Độc Chưởng Pháp",hkmp,{12}},
		{"Ngũ Độc Đao Pháp",hkmp,{13}},
		{"Trang Kế",setHKMPT2},
		{"Trở Lại",TrangBi},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function setHKMPT2()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Ngũ Độc Bùa Pháp",hkmp,{14}},
		{"Đường Môn Phi Đao",hkmp,{15}},
		{"Đường Môn Tụ Tiễn",hkmp,{16}},
		{"Đường Môn Phi Tiêu",hkmp,{17}},
		{"Đường Môn Bẫy",hkmp,{18}},
		{"Cái Bang Rồng",hkmp,{19}},
		{"Cái Bang Côn Pháp",hkmp,{20}},
		{"Thiên Nhẫn Kích",hkmp,{21}},
		{"Thiên Nhẫn Đao",hkmp,{22}},
		{"Thiên Nhẫn Bùa",hkmp,{23}},
		{"Võ Đang Khí",hkmp,{24}},
		{"Võ Đang Kiếm",hkmp,{25}},
		{"Côn Lôn Đao",hkmp,{26}},
		{"Côn Lôn Kiếm",hkmp,{27}},
		{"Côn Lôn Bùa",hkmp,{28}},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function hkmp(nId)
	for i=1,5 do AddGoldItem(0,5*nId+i-5) end
end
---Mặt nạ-----------
function matna()
local tab_Content =
{
"Mặt Thiếu Lâm./matna1",
"Mặt Thiên Vương./matna2",
"Mặt Nga My./matna3",
"Mặt Thúy Yên./matna4",
"Mặt Ngũ Độc./matna5",
"Mặt Đường Môn./matna6",
"Mặt Cái Bang./matna7",
"Mặt Thiên Nhẫn./matna8",
"Mặt Võ Đang./matna9",
"Mặt Côn Lôn./matna10",
"Thoát./no",
"Trở lại."
}
Say("Xin mời chọn !", getn(tab_Content), tab_Content);
end
function matna1()
for i=4608,4610 do
AddGoldItem(0, i)
end
end
function matna2()
for i=4611,4613 do
AddGoldItem(0, i)
end
end
function matna3()
for i=4614,4615 do
AddGoldItem(0, i)
end
end
function matna4()
for i=4616,4617 do
AddGoldItem(0, i)
end
end
function matna5()
for i=4618,4619 do
AddGoldItem(0, i)
end
end
function matna6()
for i=4620,4622 do
AddGoldItem(0, i)
end
end
function matna7()
for i=4623,4624 do
AddGoldItem(0, i)
end
end
function matna8()
for i=4625,4626 do
AddGoldItem(0, i)
end
end
function matna9()
for i=4627,4628 do
AddGoldItem(0, i)
end
end
function matna10()
for i=4629,4630 do
AddGoldItem(0, i)
end
end
----VK HKMP----
function vkHKMP()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Thiếu Lâm", VKTL},
		{"Thiên Vương", VKTV},
		{"Nga Mi", VKNM},
		{"Thúy Yên", VKTY},
		{"Ngũ Độc", VK5D},
		{"Đường Môn", VKDM},
		{"Cái Bang", VKCB},
		{"Thiên Nhẫn", VKTN},
		{"Võ Đang", VKVD},
		{"Côn Lôn", VKCL},
		{"Trở Lại",TrangBi},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function VKTL()
AddGoldItem(0, 11)
AddGoldItem(0, 6)
end
function VKTV()
AddGoldItem(0, 16)
AddGoldItem(0, 21)
AddGoldItem(0, 26)
end
function VKNM()
AddGoldItem(0, 31)
end
function VKTY()
AddGoldItem(0, 46)
end
function VK5D()
AddGoldItem(0, 61)
end
function VKDM()
AddGoldItem(0, 71)
AddGoldItem(0, 76)
AddGoldItem(0, 81)
end
function VKCB()
AddGoldItem(0, 96)
end
function VKTN()
AddGoldItem(0, 101)
end
function VKVD()
AddGoldItem(0, 116)
AddGoldItem(0, 121)
end
function VKCL()
AddGoldItem(0, 126)
end
----Nhẫn----
function Nhan()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Hưng Bang Chi Giới", xb_jz},
		{"Trấn Nhạc Chi Giới", zy_jz},
		{"Thượng Phương Chi Giới", sf_jz},
		{"Thiên Hà Giới", sh_jz},
		{"Đế Hoàng Chi Giới", dh_jz},
		{"Thiên Tử Chi Giới", tz_jz},
		{"Thế Túc Toàn Giới", sz_jz},
		{"Vô Danh Giới Chỉ", vdgc},
		{"Càn Khôn Giới Chỉ (Cực phẩm)", jz08},
		{"Lãnh Bá Nguyên Mộng Chi Giới (Mới)", jz08x},
		{"Trở Lại",TrangBi},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function vdgc()
AddGoldItem(0, 141)
AddGoldItem(0, 142)
end 

function xb_jz()
AddGoldItem(0, 508)
end 
function zy_jz()
AddGoldItem(0, 509)
end 
function sf_jz()
AddGoldItem(0, 510)
end 
function sh_jz()
AddGoldItem(0, 511)
end 
function dh_jz()
AddGoldItem(0, 530)
end 
function tz_jz()
AddGoldItem(0, 531)
end 
function sz_jz()
AddGoldItem(0, 498)
end 
function jz08()
AddGoldItem(0, 3878)
end 
function jz08x()
AddGoldItem(0, 3541)
end
----------Lấy Đồ Xanh------------------
tbDoXanh =
{
[1]=
{
szName = "Dây Chuyền",
tbEquip =
{
{"Toàn thạch hạng liên",0,4,0},
{"Lục Phỉ Thúy Hộ Thân phù ",0,4,1},
}
},
[2]=
{
szName = "áo Giáp",
tbEquip =
{
{"Thất Bảo Cà Sa",0,2,0},
{"Chân Vũ Thánh Y",0,2,1},
{"Thiên Nhẫn Mật Trang",0,2,2},
{"Giáng Sa Bào",0,2,3},
{"Đường Nghê giáp",0,2,4},
{"Vạn Lưu Quy Tông Y",0,2,5},
{"Tuyền Long bào",0,2,6},
{"Long Tiêu đạo Y",0,2,8},
{"Cửu Vĩ Bạch Hồ trang",0,2,9},
{"Trầm Hương sam",0,2,10},
{"Tích Lịch Kim Phụng giáp",0,2,11},
{"Vạn Chúng Tề Tâm Y",0,2,12},
{"Lưu Tiên Quần",0,2,13},
}
},
[3]=
{
szName = "Đai Lưng",
tbEquip =
{
{"Thiên Tàm Yêu Đái",0,6,0},
{"Bạch Kim Yêu Đái",0,6,1},
}
},
[4]=
{
szName = "Giày",
tbEquip =
{
{"Cửu Tiết Xương Vĩ Ngoa",0,5,0},
{"Thiên Tàm Ngoa",0,5,1},
{"Kim Lũ hài",0,5,2},
{"Phi Phụng Ngoa",0,5,3},
}
},
[5]=
{
szName = "Bao Tay",
tbEquip =
{
{"Long Phụng Huyết Ngọc Trạc",0,8,0},
{"Thiên Tàm Hộ Uyển",0,8,1},
}
},
[6]=
{
szName = "Nón",
tbEquip =
{
{"Tỳ Lô mão",0,7,0},
{"Ngũ lão quán",0,7,1},
{"Tu La Phát kết",0,7,2},
{"Thông Thiên Phát Quán",0,7,3},
{"Yểm Nhật khôi",0,7,4},
{"Trích Tinh hoàn",0,7,5},
{"Ô Tàm Mão",0,7,6},
{"Quan Âm Phát Quán",0,7,7},
{"Âm Dương Vô Cực quán",0,7,8},
{"Huyền Tê Diện Tráo",0,7,9},
{"Long Huyết Đầu hoàn",0,7,10},
{"Long Lân Khôi",0,7,11},
{"Thanh Tinh Thoa",0,7,12},
{"Kim Phụng Triển Sí ",0,7,13},
}
},
[7]=
{
szName = "Vũ Khí Cận Chiến",
tbEquip =
{
{"Huyền Thiết Kiếm",0,0,0},
{"Đại Phong Đao",0,0,1},
{"Kim Cô Bổng",0,0,2},
{"Phá Thiên Kích",0,0,3},
{"Phá Thiên chùy",0,0,4},
{"Thôn Nhật Trãm",0,0,5},
}
},
[8]=
{
szName = "Ngọc Bội",
tbEquip =
{
{"Long Tiên Hương Nang",0,9,0},
{"Dương Chi Bạch Ngọc",0,9,1},
}
},
[9]=
{
szName = "Vũ Khí Tầm Xa",
tbEquip =
{
{"Bá Vương Tiêu",0,1,0},
{"Toái Nguyệt Đao",0,1,1},
{"Khổng Tước Linh",0,1,2},
}
},
[10]=
{
szName = "Nhẫn",
tbEquip =
{
{"Toàn Thạch Giới Chỉ ",0,3,0},
}
},
}

function laydoxanh()
local tbOpt = {}
for i=1, getn(tbDoXanh) do
tinsert(tbOpt, {tbDoXanh[i].szName, laydoxanh1, {i}})
end

tinsert(tbOpt, {"Thoát."})
CreateNewSayEx(LENHBAI_ADMIN.."Xin mời lựa chọn trang bị:", tbOpt)
end
function laydoxanh1(nType)
local tbEquip = %tbDoXanh[nType]["tbEquip"]
local tbOpt = {}
for i=1, getn(tbEquip) do
tinsert(tbOpt, {tbEquip[i][1], laydoxanh2, {i, nType}})
end

tinsert(tbOpt, {"Thoát."})
local szTitle = format(LENHBAI_ADMIN.."Xin mời lựa chọn trang bị:")
CreateNewSayEx(szTitle, tbOpt)
end
function laydoxanh2(nIndex, nType)
local tbOpt = {}
tinsert(tbOpt, {"Kim", laydoxanh3, {nIndex, nType, 0}})
tinsert(tbOpt, {"Mộc", laydoxanh3, {nIndex, nType, 1}})
tinsert(tbOpt, {"Thủy", laydoxanh3, {nIndex, nType, 2}})
tinsert(tbOpt, {"Hỏa", laydoxanh3, {nIndex, nType, 3}})
tinsert(tbOpt, {"Thổ ", laydoxanh3, {nIndex, nType, 4}})


tinsert(tbOpt, {"Thoát."})
local szTitle = format(LENHBAI_ADMIN.."Mời chọn hệ:")
CreateNewSayEx(szTitle, tbOpt)
end
function laydoxanh3(nIndex, nType, nSeries)
g_AskClientNumberEx(0, 60, "Số Lượng:", {laydoxanh4, {nIndex, nType, nSeries}})
end
function laydoxanh4(nIndex, nType, nSeries, nCount)
local tbEquipSelect = %tbDoXanh[nType]["tbEquip"][nIndex]
for i=1,nCount do AddItem(tbEquipSelect[2], tbEquipSelect[3], tbEquipSelect[4], 10, nSeries, 100, 10) end
end

-----Lấy Đồ Tím------------------------------------------------
function laydotim()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Trang Bị MaxOp", dotimmax},
		{"Vũ Khí", weapon},
		{"Y Phục", shirt},
		{"Đinh Mão", hat},
		{"Hộ Uyển", glove},
		{"Yêu Đái", belt},
		{"Hài Tử", shoe},
		{"Trở Lại",TrangBi},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end

function dotimmax()
	local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
	local tbOpt =
	{
		{"Vũ Khí", vukhi},
		{"Kiếm", kiem},
		{"Trang Phục", trangphuc},
		{"Đinh Mão", non},
		{"Bao Tay", baotay},
		{"Đai Lưng", dailung},
		{"Giày", giay},
		{"Trở Lại", TrangBi},	
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function vukhi()
AddQualityItem(2,0,0,1,10,0,0,483,510,481,503,496,492)
end
function kiem()
AddQualityItem(2,0,0,0,10,2,0,483,512,481,505,496,514)
end
function trangphuc()
AddQualityItem(2,0,2,0,10,2,0,488,512,496,515,497,514)
end
function non()
AddQualityItem(2,0,7,0,10,3,0,496,509,497,518,499,519)
end
function baotay()
AddQualityItem(2,0,8,1,10,1,0,496,513,497,508,499,492)
end
function dailung()
AddQualityItem(2,0,6,0,10,2,0,496,512,497,515,499,514)
end
function giay()
AddQualityItem(2,0,5,0,10,4,0,487,511,496,520,497,492)
end
function weapon()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Kiếm", kiem},
		{"Đao", dao},
		{"Bỗng", bong},
		{"Kích", kick},
		{"Chùy", chuy},
		{"Song Đao", songdao},
		{"Phi Tiêu", phitieu},
		{"Phi Đao", phidao},
		{"Tụ Tiễn", tutien},
		{"Trở Lại",TrangBi},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end

function kiem()
AddQualityItem(2,0,0,0,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,0,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,0,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,0,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,0,10,4,0,-1,-1,-1,-1,-1,-1) 
end


function dao()
AddQualityItem(2,0,0,1,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,1,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,1,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,1,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,1,10,4,0,-1,-1,-1,-1,-1,-1) 
end


function bong()
AddQualityItem(2,0,0,2,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,2,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,2,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,2,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,2,10,4,0,-1,-1,-1,-1,-1,-1) 
end


function kick()
AddQualityItem(2,0,0,3,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,3,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,3,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,3,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,3,10,4,0,-1,-1,-1,-1,-1,-1) 
end


function chuy()
AddQualityItem(2,0,0,4,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,4,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,4,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,4,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,4,10,4,0,-1,-1,-1,-1,-1,-1) 
end


function songdao()
AddQualityItem(2,0,0,5,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,5,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,5,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,5,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,0,5,10,4,0,-1,-1,-1,-1,-1,-1) 
end


function phitieu()
AddQualityItem(2,0,1,0,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,1,0,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,1,0,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,1,0,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,1,0,10,4,0,-1,-1,-1,-1,-1,-1) 
end


function phidao()
AddQualityItem(2,0,1,1,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,1,1,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,1,1,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,1,1,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,1,1,10,4,0,-1,-1,-1,-1,-1,-1) 
end


function tutien()
AddQualityItem(2,0,1,2,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,1,2,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,1,2,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,1,2,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,1,2,10,4,0,-1,-1,-1,-1,-1,-1) 
end

function shirt()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Thất Bảo Cà Sa", aothieulam},
		{"Chân Vũ Thánh Y", aovodang},
		{"Thiên Nhẫn Mật Trang", aothiennhan},
		{"Giáng Sa Bào", sabao},
		{"Đường Nghê Giáp", dng},
		{"Vạn Lưu Quy Tông Y", aocaibang},
		{"Tuyền Long Bào", longbao},
		{"Long Tiêu Đạo Y", daoy},
		{"Cửu Vĩ Bạch Hồ Trang", hotrang},
		{"Trầm Hương Sam", huongsam},
		{"Tích Lịch Kim Phụng Giáp", kimphung},
		{"Vạn Chúng Tề Tâm Y", tamy},
		{"Lưu Tiên Quần", tienquan},
		{"Trở Lại",TrangBi},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end

function aothieulam()
AddQualityItem(2,0,2,0,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,0,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,0,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,0,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,0,10,4,0,-1,-1,-1,-1,-1,-1)
end


function aovodang()
AddQualityItem(2,0,2,1,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,1,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,1,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,1,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,1,10,4,0,-1,-1,-1,-1,-1,-1)
end


function aothiennhan()
AddQualityItem(2,0,2,2,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,2,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,2,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,2,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,2,10,4,0,-1,-1,-1,-1,-1,-1)
end


function sabao()
AddQualityItem(2,0,2,3,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,3,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,3,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,3,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,3,10,4,0,-1,-1,-1,-1,-1,-1)
end


function dng()
AddQualityItem(2,0,2,4,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,4,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,4,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,4,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,4,10,4,0,-1,-1,-1,-1,-1,-1)
end


function aocaibang()
AddQualityItem(2,0,2,5,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,5,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,5,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,5,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,5,10,4,0,-1,-1,-1,-1,-1,-1)
end


function longbao()
AddQualityItem(2,0,2,6,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,6,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,6,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,6,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,6,10,4,0,-1,-1,-1,-1,-1,-1)
end


function daoy()
AddQualityItem(2,0,2,8,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,8,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,8,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,8,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,8,10,4,0,-1,-1,-1,-1,-1,-1)
end


function hotrang()
AddQualityItem(2,0,2,9,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,9,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,9,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,9,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,9,10,4,0,-1,-1,-1,-1,-1,-1)
end


function huongsam()
AddQualityItem(2,0,2,10,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,10,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,10,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,10,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,10,10,4,0,-1,-1,-1,-1,-1,-1)
end


function kimphung()
AddQualityItem(2,0,2,11,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,11,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,11,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,11,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,11,10,4,0,-1,-1,-1,-1,-1,-1)
end


function tamy()
AddQualityItem(2,0,2,12,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,12,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,12,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,12,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,12,10,4,0,-1,-1,-1,-1,-1,-1)
end


function tienquan()
AddQualityItem(2,0,2,13,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,13,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,13,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,13,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,2,13,10,4,0,-1,-1,-1,-1,-1,-1)
end

function hat()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Tỳ Lô Mão", lomao},
		{"Ngũ Lão Quán", laoquan},
		{"Tu La Phát Kế", phatket},
		{"Thông Thiên Phát Quán", phatquan},
		{"Yểm Nhật Khôi", nhatkhoi},
		{"Trích Tinh Hoàn", tinhhoan},
		{"Ô Tàm Mão", tammao},
		{"Quan Âm Phát Quán", quanam},
		{"Âm Dương Vô Cực Quán", amduong},
		{"Huyền Tê Diện Tráo", dientrao},
		{"Long Huyết Đầu Hoàn", longhuyet},
		{"Long Lân Khôi", lankhoi},
		{"Thanh Tinh Thoa", tinhthoa},
		{"Kim Phụng Triển Sí", triensi},
		{"Trở Lại",TrangBi},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end

function lomao()
AddQualityItem(2,0,7,0,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,0,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,0,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,0,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,0,10,4,0,-1,-1,-1,-1,-1,-1)
end


function laoquan()
AddQualityItem(2,0,7,1,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,1,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,1,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,1,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,1,10,4,0,-1,-1,-1,-1,-1,-1)
end


function phatket()
AddQualityItem(2,0,7,2,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,2,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,2,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,2,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,2,10,4,0,-1,-1,-1,-1,-1,-1)
end


function phatquan()
AddQualityItem(2,0,7,3,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,3,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,3,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,3,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,3,10,4,0,-1,-1,-1,-1,-1,-1)
end


function nhatkhoi()
AddQualityItem(2,0,7,4,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,4,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,4,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,4,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,4,10,4,0,-1,-1,-1,-1,-1,-1)
end


function tinhhoan()
AddQualityItem(2,0,7,5,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,5,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,5,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,5,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,5,10,4,0,-1,-1,-1,-1,-1,-1)
end


function tammao()
AddQualityItem(2,0,7,6,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,6,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,6,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,6,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,6,10,4,0,-1,-1,-1,-1,-1,-1)
end


function quanam()
AddQualityItem(2,0,7,7,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,7,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,7,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,7,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,7,10,4,0,-1,-1,-1,-1,-1,-1)
end


function amduong()
AddQualityItem(2,0,7,8,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,8,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,8,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,8,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,8,10,4,0,-1,-1,-1,-1,-1,-1)
end


function dientrao()
AddQualityItem(2,0,7,9,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,9,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,9,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,9,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,9,10,4,0,-1,-1,-1,-1,-1,-1)
end


function longhuyet()
AddQualityItem(2,0,7,10,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,10,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,10,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,10,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,10,10,4,0,-1,-1,-1,-1,-1,-1)
end


function lankhoi()
AddQualityItem(2,0,7,11,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,11,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,11,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,11,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,11,10,4,0,-1,-1,-1,-1,-1,-1)
end


function tinhthoa()
AddQualityItem(2,0,7,12,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,12,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,12,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,12,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,12,10,4,0,-1,-1,-1,-1,-1,-1)
end


function triensi()
AddQualityItem(2,0,7,13,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,13,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,13,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,13,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,7,13,10,4,0,-1,-1,-1,-1,-1,-1)
end

function glove()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Long Phụng Huyết Ngọc Trạc", ngoctrac},
		{"Thiên Tàm Hộ Uyển", houyen},
		{"Trở Lại",TrangBi},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end

function ngoctrac()
AddQualityItem(2,0,8,0,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,8,0,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,8,0,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,8,0,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,8,0,10,4,0,-1,-1,-1,-1,-1,-1)
end


function houyen()
AddQualityItem(2,0,8,1,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,8,1,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,8,1,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,8,1,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,8,1,10,4,0,-1,-1,-1,-1,-1,-1)
end

function belt()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Thiên Tàm Yêu Đái", thientamyeu},
		{"Bạch Kim Yêu Đái", bachkimyeudai},
		{"Trở Lại",TrangBi},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end

function thientamyeu()
AddQualityItem(2,0,6,0,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,6,0,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,6,0,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,6,0,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,6,0,10,4,0,-1,-1,-1,-1,-1,-1)
end


function bachkimyeudai()
AddQualityItem(2,0,6,1,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,6,1,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,6,1,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,6,1,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,6,1,10,4,0,-1,-1,-1,-1,-1,-1)
end

function shoe()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Cửu Tiết Xương Vĩ Ngoa", cuutien},
		{"Thiên Tàm Ngoa", thientam},
		{"Kim Lũ Hài", kimlu},
		{"Phi Phụng Ngoa", phiphung},
		{"Trở Lại",TrangBi},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end

function cuutien()
AddQualityItem(2,0,5,0,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,5,0,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,5,0,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,5,0,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,5,0,10,4,0,-1,-1,-1,-1,-1,-1)
end


function thientam()
AddQualityItem(2,0,5,1,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,5,1,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,5,1,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,5,1,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,5,1,10,4,0,-1,-1,-1,-1,-1,-1)
end


function kimlu()
AddQualityItem(2,0,5,2,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,5,2,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,5,2,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,5,2,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,5,2,10,4,0,-1,-1,-1,-1,-1,-1)
end


function phiphung()
AddQualityItem(2,0,5,3,10,0,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,5,3,10,1,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,5,3,10,2,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,5,3,10,3,0,-1,-1,-1,-1,-1,-1)
AddQualityItem(2,0,5,3,10,4,0,-1,-1,-1,-1,-1,-1)
end
------Trang Bi Cao Cap-----
function TBCC()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Trang Bị Tử Mãng",setumangT1},
		{"Trang Bị Kim Ô",sekimoT1},
		{"Trang Bị Bạch Hổ",sebachhoT1},
		{"Trang Bị Xích Lân",sexichlanT1},
		{"Trang Bị Minh Phượng",seminhphuongT1},
		{"Trang Bị Đằng Long",sedanglongT1},
		{"Trang Bị Tinh Sương",setinhsuongT1},
		{"Trang Bị Nguyệt Khuyết",setnguyetkhuyet},
		{"Trang Bị Diệu Dương",setdieuduong},
		{"Trở Lại",TrangBi},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
-----SET Tu Mang----------
function setumangT1()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Thiếu Lâm Quyền",setumang,{1}},
		{"Thiếu Lâm Côn",setumang,{2}},
		{"Thiếu Lâm Đao",setumang,{3}},
		{"Thiên Vương Chùy",setumang,{4}},
		{"Thiên Vương Thương",setumang,{5}},
		{"Thiên Vương Đao",setumang,{6}},
		{"Nga Mi Kiếm",setumang,{7}},
		{"Nga Mi Chưởng",setumang,{8}},
		{"Thúy Yên Đơn Đao",setumang,{9}},
		{"Thúy Yên Song Đao",setumang,{10}},
		{"Ngũ Độc Chưởng Pháp",setumang,{11}},
		{"Ngũ Độc Đao Pháp",setumang,{12}},
		{"Trang Kế",setumangT2},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function setumangT2()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Đường Môn Phi Đao",setumang,{13}},
		{"Đường Môn Tụ Tiễn",setumang,{14}},
		{"Đường Môn Phi Tiêu",setumang,{15}},
		{"Cái Bang Rồng",setumang,{16}},
		{"Cái Bang Côn Pháp",setumang,{17}},
		{"Thiên Nhẫn Kích",setumang,{18}},
		{"Thiên Nhẫn Đao",setumang,{19}},
		{"Võ Đang Khí",setumang,{20}},
		{"Võ Đang Kiếm",setumang,{21}},
		{"Côn Lôn Đao",setumang,{22}},
		{"Côn Lôn Kiếm",setumang,{23}},
		{"Hoa Sơn Kiếm Tông",setumanghs,{2}},
		{"Hoa Sơn Khí Tông",setumanghs,{1}},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function setumang(nId)
for i = 1825, 1834 do
AddGoldItem(0,10*nId+i-10)
end
end
function setumanghs(nId)
for i = 4713, 4722 do
AddGoldItem(0,10*nId+i-10)
end
end
-----SET Kim O----------
function sekimoT1()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Thiếu Lâm Quyền",sekimo,{1}},
		{"Thiếu Lâm Côn",sekimo,{2}},
		{"Thiếu Lâm Đao",sekimo,{3}},
		{"Thiên Vương Chùy",sekimo,{4}},
		{"Thiên Vương Thương",sekimo,{5}},
		{"Thiên Vương Đao",sekimo,{6}},
		{"Nga Mi Kiếm",sekimo,{7}},
		{"Nga Mi Chưởng",sekimo,{8}},
		{"Thúy Yên Đơn Đao",sekimo,{9}},
		{"Thúy Yên Song Đao",sekimo,{10}},
		{"Ngũ Độc Chưởng Pháp",sekimo,{11}},
		{"Ngũ Độc Đao Pháp",sekimo,{12}},
		{"Trang Kế",sekimoT2},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function sekimoT2()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Đường Môn Phi Đao",sekimo,{13}},
		{"Đường Môn Tụ Tiễn",sekimo,{14}},
		{"Đường Môn Phi Tiêu",sekimo,{15}},
		{"Cái Bang Rồng",sekimo,{16}},
		{"Cái Bang Côn Pháp",sekimo,{17}},
		{"Thiên Nhẫn Kích",sekimo,{18}},
		{"Thiên Nhẫn Đao",sekimo,{19}},
		{"Võ Đang Khí",sekimo,{20}},
		{"Võ Đang Kiếm",sekimo,{21}},
		{"Côn Lôn Đao",sekimo,{22}},
		{"Côn Lôn Kiếm",sekimo,{23}},
		{"Hoa Sơn Kiếm Tông",sekimohs,{2}},
		{"Hoa Sơn Khí Tông",sekimohs,{1}},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function sekimo(nId)
for i = 2055, 2064 do
AddGoldItem(0,10*nId+i-10)
end
end
function sekimohs(nId)
for i = 4733, 4742 do
AddGoldItem(0,10*nId+i-10)
end
end
-----SET Bach Ho----------
function sebachhoT1()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Thiếu Lâm Quyền",sebachho,{1}},
		{"Thiếu Lâm Côn",sebachho,{2}},
		{"Thiếu Lâm Đao",sebachho,{3}},
		{"Thiên Vương Chùy",sebachho,{4}},
		{"Thiên Vương Thương",sebachho,{5}},
		{"Thiên Vương Đao",sebachho,{6}},
		{"Nga Mi Kiếm",sebachho,{7}},
		{"Nga Mi Chưởng",sebachho,{8}},
		{"Thúy Yên Đơn Đao",sebachho,{9}},
		{"Thúy Yên Song Đao",sebachho,{10}},
		{"Ngũ Độc Chưởng Pháp",sebachho,{11}},
		{"Ngũ Độc Đao Pháp",sebachho,{12}},
		{"Trang Kế",sebachhoT2},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function sebachhoT2()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Đường Môn Phi Đao",sebachho,{13}},
		{"Đường Môn Tụ Tiễn",sebachho,{14}},
		{"Đường Môn Phi Tiêu",sebachho,{15}},
		{"Cái Bang Rồng",sebachho,{16}},
		{"Cái Bang Côn Pháp",sebachho,{17}},
		{"Thiên Nhẫn Kích",sebachho,{18}},
		{"Thiên Nhẫn Đao",sebachho,{19}},
		{"Võ Đang Khí",sebachho,{20}},
		{"Võ Đang Kiếm",sebachho,{21}},
		{"Côn Lôn Đao",sebachho,{22}},
		{"Côn Lôn Kiếm",sebachho,{23}},
		{"Hoa Sơn Kiếm Tông",sebachhohs,{2}},
		{"Hoa Sơn Khí Tông",sebachhohs,{1}},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function sebachho(nId)
for i = 2285, 2294 do
AddGoldItem(0,10*nId+i-10)
end
end
function sebachhohs(nId)
for i = 4753, 4762 do
AddGoldItem(0,10*nId+i-10)
end
end
-----SET Xich Lan----------
function sexichlanT1()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Thiếu Lâm Quyền",sexichlan,{1}},
		{"Thiếu Lâm Côn",sexichlan,{2}},
		{"Thiếu Lâm Đao",sexichlan,{3}},
		{"Thiên Vương Chùy",sexichlan,{4}},
		{"Thiên Vương Thương",sexichlan,{5}},
		{"Thiên Vương Đao",sexichlan,{6}},
		{"Nga Mi Kiếm",sexichlan,{7}},
		{"Nga Mi Chưởng",sexichlan,{8}},
		{"Thúy Yên Đơn Đao",sexichlan,{9}},
		{"Thúy Yên Song Đao",sexichlan,{10}},
		{"Ngũ Độc Chưởng Pháp",sexichlan,{11}},
		{"Ngũ Độc Đao Pháp",sexichlan,{12}},
		{"Trang Kế",sexichlanT2},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function sexichlanT2()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Đường Môn Phi Đao",sexichlan,{13}},
		{"Đường Môn Tụ Tiễn",sexichlan,{14}},
		{"Đường Môn Phi Tiêu",sexichlan,{15}},
		{"Cái Bang Rồng",sexichlan,{16}},
		{"Cái Bang Côn Pháp",sexichlan,{17}},
		{"Thiên Nhẫn Kích",sexichlan,{18}},
		{"Thiên Nhẫn Đao",sexichlan,{19}},
		{"Võ Đang Khí",sexichlan,{20}},
		{"Võ Đang Kiếm",sexichlan,{21}},
		{"Côn Lôn Đao",sexichlan,{22}},
		{"Côn Lôn Kiếm",sexichlan,{23}},
		{"Hoa Sơn Kiếm Tông",sexichlanhs,{2}},
		{"Hoa Sơn Khí Tông",sexichlanhs,{1}},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function sexichlan(nId)
for i = 2515, 2524 do
AddGoldItem(0,10*nId+i-10)
end
end
function sexichlanhs(nId)
for i = 4773, 4782 do
AddGoldItem(0,10*nId+i-10)
end
end
-----SET Minh Phuong----------
function seminhphuongT1()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Thiếu Lâm Quyền",seminhphuong,{1}},
		{"Thiếu Lâm Côn",seminhphuong,{2}},
		{"Thiếu Lâm Đao",seminhphuong,{3}},
		{"Thiên Vương Chùy",seminhphuong,{4}},
		{"Thiên Vương Thương",seminhphuong,{5}},
		{"Thiên Vương Đao",seminhphuong,{6}},
		{"Nga Mi Kiếm",seminhphuong,{7}},
		{"Nga Mi Chưởng",seminhphuong,{8}},
		{"Thúy Yên Đơn Đao",seminhphuong,{9}},
		{"Thúy Yên Song Đao",seminhphuong,{10}},
		{"Ngũ Độc Chưởng Pháp",seminhphuong,{11}},
		{"Ngũ Độc Đao Pháp",seminhphuong,{12}},
		{"Trang Kế",seminhphuongT2},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function seminhphuongT2()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Đường Môn Phi Đao",seminhphuong,{13}},
		{"Đường Môn Tụ Tiễn",seminhphuong,{14}},
		{"Đường Môn Phi Tiêu",seminhphuong,{15}},
		{"Cái Bang Rồng",seminhphuong,{16}},
		{"Cái Bang Côn Pháp",seminhphuong,{17}},
		{"Thiên Nhẫn Kích",seminhphuong,{18}},
		{"Thiên Nhẫn Đao",seminhphuong,{19}},
		{"Võ Đang Khí",seminhphuong,{20}},
		{"Võ Đang Kiếm",seminhphuong,{21}},
		{"Côn Lôn Đao",seminhphuong,{22}},
		{"Côn Lôn Kiếm",seminhphuong,{23}},
		{"Hoa Sơn Kiếm Tông",seminhphuonghs,{2}},
		{"Hoa Sơn Khí Tông",seminhphuonghs,{1}},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function seminhphuong(nId)
for i = 2745, 2754 do
AddGoldItem(0,10*nId+i-10)
end
end
function seminhphuonghs(nId)
for i = 4793, 4802 do
AddGoldItem(0,10*nId+i-10)
end
end
-----SET Dang Long----------
function sedanglongT1()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Thiếu Lâm Quyền",sedanglong,{1}},
		{"Thiếu Lâm Côn",sedanglong,{2}},
		{"Thiếu Lâm Đao",sedanglong,{3}},
		{"Thiên Vương Chùy",sedanglong,{4}},
		{"Thiên Vương Thương",sedanglong,{5}},
		{"Thiên Vương Đao",sedanglong,{6}},
		{"Nga Mi Kiếm",sedanglong,{7}},
		{"Nga Mi Chưởng",sedanglong,{8}},
		{"Thúy Yên Đơn Đao",sedanglong,{9}},
		{"Thúy Yên Song Đao",sedanglong,{10}},
		{"Ngũ Độc Chưởng Pháp",sedanglong,{11}},
		{"Ngũ Độc Đao Pháp",sedanglong,{12}},
		{"Trang Kế",sedanglongT2},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function sedanglongT2()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Đường Môn Phi Đao",sedanglong,{13}},
		{"Đường Môn Tụ Tiễn",sedanglong,{14}},
		{"Đường Môn Phi Tiêu",sedanglong,{15}},
		{"Cái Bang Rồng",sedanglong,{16}},
		{"Cái Bang Côn Pháp",sedanglong,{17}},
		{"Thiên Nhẫn Kích",sedanglong,{18}},
		{"Thiên Nhẫn Đao",sedanglong,{19}},
		{"Võ Đang Khí",sedanglong,{20}},
		{"Võ Đang Kiếm",sedanglong,{21}},
		{"Côn Lôn Đao",sedanglong,{22}},
		{"Côn Lôn Kiếm",sedanglong,{23}},
		{"Hoa Sơn Kiếm Tông",sedanglonghs,{1}},
		{"Hoa Sơn Khí Tông",sedanglonghs,{2}},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function sedanglong(nId)
for i = 2975, 2984 do
AddGoldItem(0,10*nId+i-10)
end
end
function sedanglonghs(nId)
for i = 4813, 4822 do
AddGoldItem(0,10*nId+i-10)
end
end
-----SET Tinh Suong----------
function setinhsuongT1()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Thiếu Lâm Quyền",setinhsuong,{1}},
		{"Thiếu Lâm Côn",setinhsuong,{2}},
		{"Thiếu Lâm Đao",setinhsuong,{3}},
		{"Thiên Vương Chùy",setinhsuong,{4}},
		{"Thiên Vương Thương",setinhsuong,{5}},
		{"Thiên Vương Đao",setinhsuong,{6}},
		{"Nga Mi Kiếm",setinhsuong,{7}},
		{"Nga Mi Chưởng",setinhsuong,{8}},
		{"Thúy Yên Đơn Đao",setinhsuong,{9}},
		{"Thúy Yên Song Đao",setinhsuong,{10}},
		{"Ngũ Độc Chưởng Pháp",setinhsuong,{11}},
		{"Ngũ Độc Đao Pháp",setinhsuong,{12}},
		{"Trang Kế",setinhsuongT2},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function setinhsuongT2()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Đường Môn Phi Đao",setinhsuong,{13}},
		{"Đường Môn Tụ Tiễn",setinhsuong,{14}},
		{"Đường Môn Phi Tiêu",setinhsuong,{15}},
		{"Cái Bang Rồng",setinhsuong,{16}},
		{"Cái Bang Côn Pháp",setinhsuong,{17}},
		{"Thiên Nhẫn Kích",setinhsuong,{18}},
		{"Thiên Nhẫn Đao",setinhsuong,{19}},
		{"Võ Đang Khí",setinhsuong,{20}},
		{"Võ Đang Kiếm",setinhsuong,{21}},
		{"Côn Lôn Đao",setinhsuong,{22}},
		{"Côn Lôn Kiếm",setinhsuong,{23}},
		{"Hoa Sơn Kiếm Tông",setinhsuonghs,{1}},
		{"Hoa Sơn Khí Tông",setinhsuonghs,{2}},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function setinhsuong(nId)
for i = 5379, 5388 do
AddGoldItem(0,10*nId+i-10)
end
end
function setinhsuonghs(nId)
for i = 5609, 5618 do
AddGoldItem(0,10*nId+i-10)
end
end
------Trang Bi MaxOp-----
function TBCCMAX()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		--{"Trang Bị Tử Mãng",setumangmaxT1},
		{"Trang Bị Kim Ô",sekimomaxT1},
		{"Trang Bị Bạch Hổ",sebachhomaxT1},
		{"Trang Bị Xích Lân",sexichlanmaxT1},
		{"Trang Bị Minh Phượng",seminhphuongmaxT1},
		{"Trang Bị Đằng Long",sedanglongmaxT1},
		{"Trang Bị Tinh Sương",setinhsuongmaxT1},
		{"Trở Lại",TrangBi},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
-----SET KIM O MAX----------
function sekimomaxT1()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Thiếu Lâm Quyền",sekimomax,{1}},
		{"Thiếu Lâm Côn",sekimomax,{2}},
		{"Thiếu Lâm Đao",sekimomax,{3}},
		{"Thiên Vương Chùy",sekimomax,{4}},
		{"Thiên Vương Thương",sekimomax,{5}},
		{"Thiên Vương Đao",sekimomax,{6}},
		{"Nga Mi Kiếm",sekimomax,{7}},
		{"Nga Mi Chưởng",sekimomax,{8}},
		{"Thúy Yên Đơn Đao",sekimomax,{9}},
		{"Thúy Yên Song Đao",sekimomax,{10}},
		{"Ngũ Độc Chưởng Pháp",sekimomax,{11}},
		{"Ngũ Độc Đao Pháp",sekimomax,{12}},
		{"Trang Kế",sekimomaxT2},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function sekimomaxT2()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Đường Môn Phi Đao",sekimomax,{13}},
		{"Đường Môn Tụ Tiễn",sekimomax,{14}},
		{"Đường Môn Phi Tiêu",sekimomax,{15}},
		{"Cái Bang Rồng",sekimomax,{16}},
		{"Cái Bang Côn Pháp",sekimomax,{17}},
		{"Thiên Nhẫn Kích",sekimomax,{18}},
		{"Thiên Nhẫn Đao",sekimomax,{19}},
		{"Võ Đang Khí",sekimomax,{20}},
		{"Võ Đang Kiếm",sekimomax,{21}},
		{"Côn Lôn Đao",sekimomax,{22}},
		{"Côn Lôn Kiếm",sekimomax,{23}},
		{"Hoa Sơn Kiếm Tông",sekimohsmax,{1}},
		{"Hoa Sơn Khí Tông",sekimohsmax,{2}},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function sekimomax(nId)
for i = 3235, 3244 do
AddGoldItem(0,10*nId+i-10)
end
end
-----SET BACH HO MAX----------
function sebachhomaxT1()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Thiếu Lâm Quyền",sebachhomax,{1}},
		{"Thiếu Lâm Côn",sebachhomax,{2}},
		{"Thiếu Lâm Đao",sebachhomax,{3}},
		{"Thiên Vương Chùy",sebachhomax,{4}},
		{"Thiên Vương Thương",sebachhomax,{5}},
		{"Thiên Vương Đao",sebachhomax,{6}},
		{"Nga Mi Kiếm",sebachhomax,{7}},
		{"Nga Mi Chưởng",sebachhomax,{8}},
		{"Thúy Yên Đơn Đao",sebachhomax,{9}},
		{"Thúy Yên Song Đao",sebachhomax,{10}},
		{"Ngũ Độc Chưởng Pháp",sebachhomax,{11}},
		{"Ngũ Độc Đao Pháp",sebachhomax,{12}},
		{"Trang Kế",sebachhomaxT2},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function sebachhomaxT2()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Đường Môn Phi Đao",sebachhomax,{13}},
		{"Đường Môn Tụ Tiễn",sebachhomax,{14}},
		{"Đường Môn Phi Tiêu",sebachhomax,{15}},
		{"Cái Bang Rồng",sebachhomax,{16}},
		{"Cái Bang Côn Pháp",sebachhomax,{17}},
		{"Thiên Nhẫn Kích",sebachhomax,{18}},
		{"Thiên Nhẫn Đao",sebachhomax,{19}},
		{"Võ Đang Khí",sebachhomax,{20}},
		{"Võ Đang Kiếm",sebachhomax,{21}},
		{"Côn Lôn Đao",sebachhomax,{22}},
		{"Côn Lôn Kiếm",sebachhomax,{23}},
		{"Hoa Sơn Kiếm Tông",sebachhohsmax,{2}},
		{"Hoa Sơn Khí Tông",sebachhohsmax,{1}},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function sebachhomax(nId)
for i = 3895, 3904 do
AddGoldItem(0,10*nId+i-10)
end
end
function sebachhohsmax(nId)
for i = 6129, 6138 do
AddGoldItem(0,10*nId+i-10)
end
end
-----SET XICH LAN MAX----------
function sexichlanmaxT1()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Thiếu Lâm Quyền",sexichlanmax,{1}},
		{"Thiếu Lâm Côn",sexichlanmax,{2}},
		{"Thiếu Lâm Đao",sexichlanmax,{3}},
		{"Thiên Vương Chùy",sexichlanmax,{4}},
		{"Thiên Vương Thương",sexichlanmax,{5}},
		{"Thiên Vương Đao",sexichlanmax,{6}},
		{"Nga Mi Kiếm",sexichlanmax,{7}},
		{"Nga Mi Chưởng",sexichlanmax,{8}},
		{"Thúy Yên Đơn Đao",sexichlanmax,{9}},
		{"Thúy Yên Song Đao",sexichlanmax,{10}},
		{"Ngũ Độc Chưởng Pháp",sexichlanmax,{11}},
		{"Ngũ Độc Đao Pháp",sexichlanmax,{12}},
		{"Trang Kế",sexichlanmaxT2},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function sexichlanmaxT2()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Đường Môn Phi Đao",sexichlanmax,{13}},
		{"Đường Môn Tụ Tiễn",sexichlanmax,{14}},
		{"Đường Môn Phi Tiêu",sexichlanmax,{15}},
		{"Cái Bang Rồng",sexichlanmax,{16}},
		{"Cái Bang Côn Pháp",sexichlanmax,{17}},
		{"Thiên Nhẫn Kích",sexichlanmax,{18}},
		{"Thiên Nhẫn Đao",sexichlanmax,{19}},
		{"Võ Đang Khí",sexichlanmax,{20}},
		{"Võ Đang Kiếm",sexichlanmax,{21}},
		{"Côn Lôn Đao",sexichlanmax,{22}},
		{"Côn Lôn Kiếm",sexichlanmax,{23}},
		{"Hoa Sơn Kiếm Tông",sexichlanhsmax,{2}},
		{"Hoa Sơn Khí Tông",sexichlanhsmax,{1}},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function sexichlanmax(nId)
for i = 4136, 4145 do
AddGoldItem(0,10*nId+i-10)
end
end
function sexichlanhsmax(nId)
for i = 6149, 6158 do
AddGoldItem(0,10*nId+i-10)
end
end
-----SET MINH PHUONG MAX----------
function seminhphuongmaxT1()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Thiếu Lâm Quyền",seminhphuongmax,{1}},
		{"Thiếu Lâm Côn",seminhphuongmax,{2}},
		{"Thiếu Lâm Đao",seminhphuongmax,{3}},
		{"Thiên Vương Chùy",seminhphuongmax,{4}},
		{"Thiên Vương Thương",seminhphuongmax,{5}},
		{"Thiên Vương Đao",seminhphuongmax,{6}},
		{"Nga Mi Kiếm",seminhphuongmax,{7}},
		{"Nga Mi Chưởng",seminhphuongmax,{8}},
		{"Thúy Yên Đơn Đao",seminhphuongmax,{9}},
		{"Thúy Yên Song Đao",seminhphuongmax,{10}},
		{"Ngũ Độc Chưởng Pháp",seminhphuongmax,{11}},
		{"Ngũ Độc Đao Pháp",seminhphuongmax,{12}},
		{"Trang Kế",seminhphuongmaxT2},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function seminhphuongmaxT2()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Đường Môn Phi Đao",seminhphuongmax,{13}},
		{"Đường Môn Tụ Tiễn",seminhphuongmax,{14}},
		{"Đường Môn Phi Tiêu",seminhphuongmax,{15}},
		{"Cái Bang Rồng",seminhphuongmax,{16}},
		{"Cái Bang Côn Pháp",seminhphuongmax,{17}},
		{"Thiên Nhẫn Kích",seminhphuongmax,{18}},
		{"Thiên Nhẫn Đao",seminhphuongmax,{19}},
		{"Võ Đang Khí",seminhphuongmax,{20}},
		{"Võ Đang Kiếm",seminhphuongmax,{21}},
		{"Côn Lôn Đao",seminhphuongmax,{22}},
		{"Côn Lôn Kiếm",seminhphuongmax,{23}},
		{"Hoa Sơn Kiếm Tông",seminhphuonghsmax,{2}},
		{"Hoa Sơn Khí Tông",seminhphuonghsmax,{1}},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function seminhphuongmax(nId)
for i = 4863, 4872 do
AddGoldItem(0,10*nId+i-10)
end
end
function seminhphuonghsmax(nId)
for i = 5290, 5299 do
AddGoldItem(0,10*nId+i-10)
end
end
-----SET DANG LONG MAX----------
function sedanglongmaxT1()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Thiếu Lâm Quyền",sedanglongmax,{1}},
		{"Thiếu Lâm Côn",sedanglongmax,{2}},
		{"Thiếu Lâm Đao",sedanglongmax,{3}},
		{"Thiên Vương Chùy",sedanglongmax,{4}},
		{"Thiên Vương Thương",sedanglongmax,{5}},
		{"Thiên Vương Đao",sedanglongmax,{6}},
		{"Nga Mi Kiếm",sedanglongmax,{7}},
		{"Nga Mi Chưởng",sedanglongmax,{8}},
		{"Thúy Yên Đơn Đao",sedanglongmax,{9}},
		{"Thúy Yên Song Đao",sedanglongmax,{10}},
		{"Ngũ Độc Chưởng Pháp",sedanglongmax,{11}},
		{"Ngũ Độc Đao Pháp",sedanglongmax,{12}},
		{"Trang Kế",sedanglongmaxT2},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function sedanglongmaxT2()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Đường Môn Phi Đao",sedanglongmax,{13}},
		{"Đường Môn Tụ Tiễn",sedanglongmax,{14}},
		{"Đường Môn Phi Tiêu",sedanglongmax,{15}},
		{"Cái Bang Rồng",sedanglongmax,{16}},
		{"Cái Bang Côn Pháp",sedanglongmax,{17}},
		{"Thiên Nhẫn Kích",sedanglongmax,{18}},
		{"Thiên Nhẫn Đao",sedanglongmax,{19}},
		{"Võ Đang Khí",sedanglongmax,{20}},
		{"Võ Đang Kiếm",sedanglongmax,{21}},
		{"Côn Lôn Đao",sedanglongmax,{22}},
		{"Côn Lôn Kiếm",sedanglongmax,{23}},
		{"Hoa Sơn Kiếm Tông",sedanglonghsmax,{1}},
		{"Hoa Sơn Khí Tông",sedanglonghsmax,{2}},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function sedanglongmax(nId)
for i = 5629, 5638 do
AddGoldItem(0,10*nId+i-10)
end
end
-----SET TINH SUONG MAX----------
function setinhsuongmaxT1()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Thiếu Lâm Quyền",setinhsuongmax,{1}},
		{"Thiếu Lâm Côn",setinhsuongmax,{2}},
		{"Thiếu Lâm Đao",setinhsuongmax,{3}},
		{"Thiên Vương Chùy",setinhsuongmax,{4}},
		{"Thiên Vương Thương",setinhsuongmax,{5}},
		{"Thiên Vương Đao",setinhsuongmax,{6}},
		{"Nga Mi Kiếm",setinhsuongmax,{7}},
		{"Nga Mi Chưởng",setinhsuongmax,{8}},
		{"Thúy Yên Đơn Đao",setinhsuongmax,{9}},
		{"Thúy Yên Song Đao",setinhsuongmax,{10}},
		{"Ngũ Độc Chưởng Pháp",setinhsuongmax,{11}},
		{"Ngũ Độc Đao Pháp",setinhsuongmax,{12}},
		{"Trang Kế",setinhsuongmaxT2},
		{"Trở Lại",TBCC},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function setinhsuongmaxT2()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Đường Môn Phi Đao",setinhsuongmax,{13}},
		{"Đường Môn Tụ Tiễn",setinhsuongmax,{14}},
		{"Đường Môn Phi Tiêu",setinhsuongmax,{15}},
		{"Cái Bang Rồng",setinhsuongmax,{16}},
		{"Cái Bang Côn Pháp",setinhsuongmax,{17}},
		{"Thiên Nhẫn Kích",setinhsuongmax,{18}},
		{"Thiên Nhẫn Đao",setinhsuongmax,{19}},
		{"Võ Đang Khí",setinhsuongmax,{20}},
		{"Võ Đang Kiếm",setinhsuongmax,{21}},
		{"Côn Lôn Đao",setinhsuongmax,{22}},
		{"Côn Lôn Kiếm",setinhsuongmax,{23}},
		{"Hoa Sơn Kiếm Tông",setinhsuongmax,{24}},
		{"Hoa Sơn Khí Tông",setinhsuongmax,{25}},
		{"Trở Lại",setinhsuongmaxT1},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function setinhsuongmax(nId)
for i = 5879, 5888 do
AddGoldItem(0,10*nId+i-10)
end
end
-------Trang Bị Hiếm-------------
function TBHiem()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Động Sát",dongsat},
		{"Trở Lại",TrangBi},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end

function dongsat()
for i=494,497 do
AddGoldItem(0, i)
end
end 

-----Ngựa------------
function nhanngua()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Nhận ngựa vip",vip1},
		{"Trở Lại",trangbi},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end


function vip1()
AddItem(0,10,6,10,0,0,0)
AddItem(0,10,7,10,0,0,0)
AddItem(0,10,8,10,0,0,0)
AddItem(0,10,9,10,0,0,0)
AddItem(0,10,10,10,0,0,0)
end
------Nhận Vật Phẩm-----------
function NhanVatPham()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Nhận 50 item",TaoItem2},
		{"Nhận 100 item",TaoItem3},
		{"Nguyên Liệu Chế Tạo Đồ Tím",epdotim},
		{"Vật Phẩm Khác",vatphamkhac},
		{"Trở Lại",main},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end






-----------Trùng Sinh----------------------------------------------------------------------------------------------
local VPTrungSinh =
{
{szName="<Bắc Đẩu Trường Sinh Thuật - Cơ Sở Thiên>", tbProp={6,1,1390,0,0,0}, tbParam={60}},
{szName="<Bắc Đẩu Trường Sinh Thuật - Đại Thừa Tâm Pháp>", tbProp={6,1,2974,0,0,0}, tbParam={60}},
--{szName="Tích Lịch Đơn", tbProp={6,1,2973,0,0,0}},
{szName="Bắc Đẩu Tẩy Tủy Đơn", tbProp={6,1,30127,0,0,0}, tbParam={60}},
}
function trungsinh()
local szTitle = LENHBAI_ADMIN.."<#>Xin chào <color=red>"..GetName().."<color>. Xin mời chọn Vật Phẩm cần sử dụng.\n\nHiện tại có <color=red>"..GetPlayerCount().." <color>người chơi đang trực tuyến.<color>"
local tbOpt = {}
local nCount = getn(%VPTrungSinh)
local szOption = ""
for i=1, nCount do
szOption = format("Nhận %s", %VPTrungSinh[i].szName)
tinsert(tbOpt, {szOption, get_itemTS, {i}})
end
tinsert(tbOpt, {"Tích Lịch Đơn", tichlichdon})
tinsert(tbOpt, {"Trở Về", NhanVatPham})
tinsert(tbOpt, {"Thoát"})
CreateNewSayEx(szTitle, tbOpt)
end
function get_itemTS(nIndex)
local nMaxCount = CalcFreeItemCellCount()
g_AskClientNumberEx(0, nMaxCount, "Nhập Số Lượng:", {get_item_TS, {nIndex}})
end
function get_item_TS(nIndex, nCount)
if nCount <= 0 then
return
end
if CalcFreeItemCellCount() < nCount then
Talk(1, "", format("Hành trang cần ít nhất <color=yellow>%d<color> ô trống", nCount))
return
end
local szLogTitle = format("[liguan]get_free_item_%s", %VPTrungSinh[nIndex].szName)
tbAwardTemplet:GiveAwardByList(%VPTrungSinh[nIndex], szLogTitle, nCount)
end
function tichlichdon()
for i =1,999 do
AddItem(6,1,2973,0,0,0)
end
end
-----------ép đồ tím----------------------------------------------------------------------------------------------
function epdotim()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Huyền Tinh",HuyenTinh},
		{"Thủy Tinh",ThuyTinh},
		{"Phúc Duyên",PhucDuyen},
		{"Khoáng Thạch Chế Tạo",khoangthach},
		{"Manh Thiên Thạch",manhthienthach},
		{"Trở Lại",NhanVatPham},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
-----------Huyền Tinh----------------------------------------------------------------------------------------------
local NhanHuyenTinh =
{
{szName="Huyền Tinh Cấp 1", tbProp={6,1,147,1,0,0,0}, tbParam={60}},
{szName="Huyền Tinh Cấp 2", tbProp={6,1,147,2,0,0,0}, tbParam={60}},
{szName="Huyền Tinh Cấp 3", tbProp={6,1,147,3,0,0,0}, tbParam={60}},
{szName="Huyền Tinh Cấp 4", tbProp={6,1,147,4,0,0,0}, tbParam={60}},
{szName="Huyền Tinh Cấp 5", tbProp={6,1,147,5,0,0,0}, tbParam={60}},
{szName="Huyền Tinh Cấp 6", tbProp={6,1,147,6,0,0,0}, tbParam={60}},
{szName="Huyền Tinh Cấp 7", tbProp={6,1,147,7,0,0,0}, tbParam={60}},
{szName="Huyền Tinh Cấp 8", tbProp={6,1,147,8,0,0,0}, tbParam={60}},
{szName="Huyền Tinh Cấp 9", tbProp={6,1,147,9,0,0,0}, tbParam={60}},
{szName="Huyền Tinh Cấp 10", tbProp={6,1,147,10,0,0,0}, tbParam={60}},
}
function HuyenTinh()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt = {}
local nCount = getn(%NhanHuyenTinh)
local szOption = ""
for i=1, nCount do
szOption = format("Nhận %s", %NhanHuyenTinh[i].szName)
tinsert(tbOpt, {szOption, get_itemHT, {i}})
end
tinsert(tbOpt, {"Trở Về", NhanVatPham})
tinsert(tbOpt, {"Thoát"})
CreateNewSayEx(szTitle, tbOpt)
end
function get_itemHT(nIndex)
local nMaxCount = CalcFreeItemCellCount()
g_AskClientNumberEx(0, nMaxCount, "Nhập Số Lượng:", {get_item_HT, {nIndex}})
end
function get_item_HT(nIndex, nCount)
if nCount <= 0 then
return
end
if CalcFreeItemCellCount() < nCount then
Talk(1, "", format("Hành trang cần ít nhất <color=yellow>%d<color> ô trống", nCount))
return
end
local szLogTitle = format("[liguan]get_free_item_%s", %NhanHuyenTinh[nIndex].szName)
tbAwardTemplet:GiveAwardByList(%NhanHuyenTinh[nIndex], szLogTitle, nCount)
end
-----Thuy Tinh---------
local NhanThuyTinh =
{
{szName="Tử Thủy Tinh", tbProp={4,239,1,1,0,0}, tbParam={60}},
{szName="Lam Thủy Tinh", tbProp={4,238,1,1,0,0}, tbParam={60}},
{szName="Lục Thủy Tinh", tbProp={4,240,1,1,0,0}, tbParam={60}},
}
function ThuyTinh()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt = {}
local nCount = getn(%NhanThuyTinh)
local szOption = ""
for i=1, nCount do
szOption = format("Nhận %s", %NhanThuyTinh[i].szName)
tinsert(tbOpt, {szOption, get_itemTT, {i}})
end
tinsert(tbOpt, {"Trở Về", NhanVatPham})
tinsert(tbOpt, {"Thoát"})
CreateNewSayEx(szTitle, tbOpt)
end
function get_itemTT(nIndex)
local nMaxCount = CalcFreeItemCellCount()
g_AskClientNumberEx(0, nMaxCount, "Nhập Số Lượng:", {get_item_TT, {nIndex}})
end
function get_item_TT(nIndex, nCount)
if nCount <= 0 then
return
end
if CalcFreeItemCellCount() < nCount then
Talk(1, "", format("Hành trang cần ít nhất <color=yellow>%d<color> ô trống", nCount))
return
end
local szLogTitle = format("[liguan]get_free_item_%s", %NhanThuyTinh[nIndex].szName)
tbAwardTemplet:GiveAwardByList(%NhanThuyTinh[nIndex], szLogTitle, nCount)
end
-----Phuc Duyen---------
local NhanPhucDuyen =
{
{szName="Phúc Duyên Tiểu", tbProp={6,1,122,1,0,0,0}, tbParam={60}},
{szName="Phúc Duyên Trung", tbProp={6,1,123,1,0,0,0}, tbParam={60}},
{szName="Phúc Duyên Đại", tbProp={6,1,124,1,0,0,0}, tbParam={60}},
}
function PhucDuyen()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt = {}
local nCount = getn(%NhanPhucDuyen)
local szOption = ""
for i=1, nCount do
szOption = format("Nhận %s", %NhanPhucDuyen[i].szName)
tinsert(tbOpt, {szOption, get_itemPD, {i}})
end
tinsert(tbOpt, {"Trở Về", NhanVatPham})
tinsert(tbOpt, {"Thoát"})
CreateNewSayEx(szTitle, tbOpt)
end
function get_itemPD(nIndex)
local nMaxCount = CalcFreeItemCellCount()
g_AskClientNumberEx(0, nMaxCount, "Nhập Số Lượng:", {get_item_PD, {nIndex}})
end
function get_item_PD(nIndex, nCount)
if nCount <= 0 then
return
end
if CalcFreeItemCellCount() < nCount then
Talk(1, "", format("Hành trang cần ít nhất <color=yellow>%d<color> ô trống", nCount))
return
end
local szLogTitle = format("[liguan]get_free_item_%s", %NhanPhucDuyen[nIndex].szName)
tbAwardTemplet:GiveAwardByList(%NhanPhucDuyen[nIndex], szLogTitle, nCount)
end
-----Khoáng Thạch---------
function khoangthach()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Trang Phục Hệ Kim",hekim},
		{"Trang Phục Hệ Mộc",hemoc},
		{"Trang Phục Hệ Thủy",hethuy},
		{"Trang Phục Hệ Hỏa",hehoa},
		{"Trang Phục Hệ Thổ",hetho},
		{"Trở Lại",epdotim},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function hekim()
AddItem(6,1,149,1,0,0,0) 
AddItem(6,1,150,1,0,0,0) 
AddItem(6,1,151,1,0,0,0) 
AddItem(6,1,152,1,0,0,0) 
AddItem(6,1,153,1,0,0,0) 
AddItem(6,1,154,1,0,0,0)
end
function hemoc()
AddItem(6,1,149,1,0,0,0) 
AddItem(6,1,150,1,1,0,0) 
AddItem(6,1,151,1,0,0,0) 
AddItem(6,1,152,1,1,0,0) 
AddItem(6,1,153,1,0,0,0) 
AddItem(6,1,154,1,1,0,0)
end
function hethuy()
AddItem(6,1,149,1,0,0,0) 
AddItem(6,1,150,1,2,0,0) 
AddItem(6,1,151,1,0,0,0) 
AddItem(6,1,152,1,2,0,0) 
AddItem(6,1,153,1,0,0,0) 
AddItem(6,1,154,1,2,0,0)
end
function hehoa()
AddItem(6,1,149,1,0,0,0) 
AddItem(6,1,150,1,3,0,0) 
AddItem(6,1,151,1,0,0,0) 
AddItem(6,1,152,1,3,0,0) 
AddItem(6,1,153,1,0,0,0) 
AddItem(6,1,154,1,3,0,0)
end
function hetho()
AddItem(6,1,149,1,0,0,0) 
AddItem(6,1,150,1,4,0,0) 
AddItem(6,1,151,1,0,0,0) 
AddItem(6,1,152,1,4,0,0) 
AddItem(6,1,153,1,0,0,0) 
AddItem(6,1,154,1,4,0,0)
end
-----Manh Thien Thach---------
function manhthienthach()
AddEventItem(1317)
AddEventItem(1318) 
AddEventItem(1319)
AddEventItem(1320)
AddEventItem(1321)
AddEventItem(1322)
AddEventItem(1323)
AddEventItem(1324)
AddEventItem(1325)
end
----VP KHAC------------
local VPKHAC =
{
{szName="Hồi Thiên Tái Tạo Lễ Bao", tbProp={6,1,1781,0,0,0}, tbParam={60}},
{szName="Khiêu Chiến Lệnh.", tbProp={6,1,1499,0,0,0}},
{szName="Càn Khôn Song Tuyệt Bội", tbProp={6,1,2219,0,0,0}},
{szName="Nhạc Vương Kiếm Lễ Bao", tbProp={6,1,2340,0,0,0}},
{szName="Long Huyết Hoàng", tbProp={6,1,2340,0,0,0}},
{szName="Tử Mẫu Lệnh", tbProp={6,1,1427,0,0,0}},
{szName="Tín Vật Môn Phái", tbProp={6,1,1670,0,0,0}},
{szName="Tín Vật Dương Anh", tbProp={6,1,1671,0,0,0}},
{szName="Hỗn Nguyên Linh Lộ", tbProp={6,1,2312,1,0,0}},
{szName="Đại Lực Hoàn Lễ Hộp", tbProp={6,1,2517,0,0,0}},
{szName="Thập Toàn Đại Bổ", tbProp={6,1,1399,0,0,0}},
}
function vatphamkhac()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt = {}
local nCount = getn(%VPKHAC)
local szOption = ""
for i=1, nCount do
szOption = format("Nhận %s", %VPKHAC[i].szName)
tinsert(tbOpt, {szOption, get_itemKhac, {i}})
end
tinsert(tbOpt, {"Trở Về", NhanVatPham})
tinsert(tbOpt, {"Thoát"})
CreateNewSayEx(szTitle, tbOpt)
end
function get_itemKhac(nIndex)
local nMaxCount = CalcFreeItemCellCount()
g_AskClientNumberEx(0, nMaxCount, "Nhập Số Lượng:", {get_item_Khac, {nIndex}})
end
function get_item_Khac(nIndex, nCount)
if nCount <= 0 then
return
end
if CalcFreeItemCellCount() < nCount then
Talk(1, "", format("Hành trang cần ít nhất <color=yellow>%d<color> ô trống", nCount))
return
end
local szLogTitle = format("[liguan]get_free_item_%s", %VPKHAC[nIndex].szName)
tbAwardTemplet:GiveAwardByList(%VPKHAC[nIndex], szLogTitle, nCount)
end
------Nhận SKILL-----------
function NhanSkill()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{		
		--{"Vào Phái Và Học Skill 180",choose_faction},
		{"Lấy Skill Theo ID", LaySkillID},
		{"Đỗi Tên Nhân Vật", doiten},	
		{"Chuyển đổi ngu hành", nguhanh},
		{"Tẩy Tủy",clear_attibute_point},
		{"Trở Lại",main},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
-------------


function doiten()
	AskClientForString("doitennv", "", 1, 100, "Xin nhập tên mới");
end
function doitennv(strings)
	RenameRole(strings)
end








function nguhanh()
local szTitle = "<npc>Ngươi cần gì?"
	local tbOpt =
	{
		{"Chuyển đổi sang nữ hệ Kim", nukim},
		{"Chuyên đổi sang nam hệ Thuy", namthuy},
		{"Thoát"},
	}

	CreateNewSayEx(szTitle, tbOpt)
end
function nukim()
if GetSex() == 1 then
SetSeries(0)
KickOutSelf()
	else
	Talk(1,"","Ngươi là Pê Đê à ?")
end
end

function namthuy()
if GetSex() == 0 then
SetSeries(2)
KickOutSelf()
	else
	Talk(1,"","Vui lòng kiểm tra lại giới tính")
end
end






function check_faction()
	local szCurFaction = GetFaction()
	if szCurFaction ~= nil and szCurFaction ~= "" then
		return
	end
	return 1
end

function knang150xx()
if check_faction() == 1 then
	Talk(1, "", "Chưa gia nhập môn phái không thể nhận Skill được.")
	return end

if GetLevel() >= 150 then	
if GetLastFactionNumber() == 0 then  ------thieu lam
--if GetFaction() == "shaolin" then
		for i=1220,1229 do
		DelMagic(i,0)
		end
AddMagic(1055,20)
AddMagic(1056,20)
AddMagic(1057,20)
Talk(1,"","Chúc mừng bạn đã học được tuyệt kỹ 150 của Thiếu Lâm. ")

elseif GetLastFactionNumber() == 1 then --------thien vuong vuong
--elseif GetFaction() == "tianwang" then
AddMagic(1058,20)
AddMagic(1059,20)
AddMagic(1060,20)
Talk(1,"","Chúc mừng bạn đã học được tuyệt kỹ 150 của Thiên Vương. ")

elseif GetLastFactionNumber() == 2 then ---------duong mon
--elseif GetFaction() == "tangmen" then
		for i=1220,1229 do
		DelMagic(i,0)
		end
AddMagic(1069,20)
AddMagic(1070,20)
AddMagic(1071,20)
Talk(1,"","Chúc mừng bạn đã học được tuyệt kỹ 150 của Đường Môn. ")

elseif GetLastFactionNumber() == 3 then  ----------ngu doc
--elseif GetFaction() == "wudu" then
		for i=1220,1229 do
		DelMagic(i,0)
		end
AddMagic(1066,20)
AddMagic(1067,20)
Talk(1,"","Chúc mừng bạn đã học được tuyệt kỹ 150 của Ngũ Độc.")

elseif GetLastFactionNumber() == 4 then  ----------nga my
--elseif GetFaction() == "emei" then
		for i=1220,1229 do
		DelMagic(i,0)
		end
AddMagic(1061,20)
AddMagic(1062,20)
AddMagic(1114,20)
AddMagic(332,20)
Talk(1,"","Chúc mừng bạn đã học được tuyệt kỹ 150 của Nga My.")

elseif GetFaction() == "cuiyan" then -----thuy yen
		for i=1220,1229 do
		DelMagic(i,0)
		end
AddMagic(1063,20)
AddMagic(1065,20)
Talk(1,"","Chúc mừng bạn đã học được tuyệt kỹ 150 của Thúy Yên.")

elseif GetLastFactionNumber == 5 then  -------thuy yen
--elseif GetFaction() == "cuiyan" then
		for i=1220,1229 do
		DelMagic(i,0)
		end
AddMagic(1063,20)
AddMagic(1065,20)
Talk(1,"","Chúc mừng bạn đã học được tuyệt kỹ 150 của Thúy Yên.")

elseif GetLastFactionNumber() == 6 then -----gaibang
--elseif GetFaction() == "gaibang" then
		for i=1220,1229 do
		DelMagic(i,0)
		end
AddMagic(1073,20)
AddMagic(1074,20)
Talk(1,"","Chúc mừng bạn đã học được tuyệt kỹ 150 của Cái Bang.")

elseif GetLastFactionNumber() == 7 then -----thien nhan
--elseif GetFaction() == "tianren" then
AddMagic(1075,20)
AddMagic(1076,20)
Talk(1,"","Chúc mừng bạn đã học được tuyệt kỹ 150 của Thiên Nhẫn.")

elseif GetLastFactionNumber() == 8 then -------vo dang
--elseif GetFaction() == "wudang" then
		for i=1220,1229 do
		DelMagic(i,0)
		end
AddMagic(1078,20)
AddMagic(1079,20)
Talk(1,"","Chúc mừng bạn đã học được tuyệt kỹ 150 của Võ Đang.")

elseif GetLastFactionNumber() == 9 then ------con luon
--elseif GetFaction() == "kunlun" then
		for i=1220,1229 do
		DelMagic(i,0)
		end
AddMagic(1080,20)
AddMagic(1081,20)
Talk(1,"","Chúc mừng bạn đã học được tuyệt kỹ 150 của Côn Lôn.")

elseif GetLastFactionNumber() == 10 then ------hoa son
--elseif GetFaction() == "kunlun" then
		for i=1220,1229 do
		DelMagic(i,0)
		end
		AddMagic(1364,20) --Skill Hoa son
		AddMagic(1382,20) --Skill Hoa son
		AddMagic(1363,20) --Skill Hoa son --------Skill
		AddMagic(1365,20) --Skill Hoa son
		AddMagic(1370,20) --Skill Hoa son
		AddMagic(1369,20) --Skill Hoa son
		AddMagic(1384,20) --Skill Hoa son
		AddMagic(1368,20) --Skill Hoa son --------Doc Co Cuu Kiem
Talk(1,"","Chúc mừng bạn đã học được tuyệt kỹ 150 của Hoa Sơn.")
end
else
Talk(1, "", "Luyện đến cấp 150 rồi hãy đến tìm ta")
end
Talk(1, "", "Ban khong thuoc bat ky phai nao!")
		-- for i=1220,1229 do
		-- DelMagic(i,0)
		-- end
-- AddMagic(1063,20)
-- AddMagic(1065,20)
-- Talk(1,"","Chúc mừng bạn đã học được tuyệt kỹ 150 của Thúy Yên.")
end

SKILL_180 = {1220,1221,1223,1222,1224,1225,1227,1226,1228,1229 } --1235, 138, 
--------------------------------------------------------1296 tang toc do di chuye
local tbEquipFreeCell =
{
{2, 1}, {2, 2}, {1, 1}, {1, 2}, {2, 1},
{2, 3}, {2, 4}, {2, 2}, {1, 2}, {1, 1},
}

function knang180()
local nFaction = GetLastFactionNumber() + 1
if nFaction==0 then
Say("Không có môn phái mà đồi nhận skill thất truyền, ta không có thời gian đùa với ngươi", 0)
return
else
for i=1,10 do
if (nFaction==i) then
if (HaveMagic(SKILL_180[i]) == -1) then
AddMagic(SKILL_180[i],20)
Say("Bạn học được kỹ năng cấp 180 <color=yellow>"..GetSkillName(SKILL_180[i]), 0)
else
Say("Ngươi đã có kỹ năng thất truyền rồi, đừng tham lam", 0)
return
end
end
end
end
end

----Vào phái và học skill 150-----
function check_faction()
	local szCurFaction = GetFaction()
	if szCurFaction ~= nil and szCurFaction ~= "" then
		return
	end
	return 1
end

function choose_faction()
	if check_faction() ~= 1 then
		Talk(1, "", "Ngươi đã gia nhập môn phái.")
		return
	end
	local nSeries = GetSeries() + 1
	local szTitle = LENHBAI_ADMIN.."<#>Xin chào <color=red>"..GetName().."<color>. Một khi gia nhập môn phái không thể thay đổi, hãy suy nghĩ kỹ"
	local tbOpt = {}
	for i=1, getn(%tbFactionSeries[nSeries]) do
		local nIndex = %tbFactionSeries[nSeries][i]
		tinsert(tbOpt, {%tbFaction[nIndex].szShowName, set_faction, {nIndex}})
	end
	tinsert(tbOpt, {"Trở Về", dialog_main})
	tinsert(tbOpt, {"Thoát"})
	CreateNewSayEx(szTitle, tbOpt)
end

function set_faction(nIndex)
	local szTitle = format(LENHBAI_ADMIN.."<color=red>"..GetName().."<color> Có chắc chắn muốn gia nhập phái <color=yellow>%s<color> không?", %tbFaction[nIndex].szShowName)
	local tbOpt =
	{
		{"Xác nhận!", do_set_faction, {nIndex}},
		{"Trở Về.", choose_faction},
		{"Kêt thúc đối thoại."},
	}
	CreateNewSayEx(szTitle, tbOpt)
end

function do_set_faction(nIndex)
	if check_faction() ~= 1 then
		Talk(1, "", "Ngươi đã gia nhập môn phái.")
		return
	end
	local nResult = SetFaction(%tbFaction[nIndex].szFaction)
	if nResult == 0 then
		return
	end
	DynamicExecuteByPlayer(PlayerIndex, "\\script\\gmscript.lua", "AddSkills", %tbFaction[nIndex].nShortFaction, 0)
	for i=1, getn(%tbFaction[nIndex].tbSkill) do--Add Skill 90-120-150-180
		AddMagic(%tbFaction[nIndex].tbSkill[i], 20)
	end
	for i=1, getn(%tbFaction[nIndex].tbRank) do--Add Xưng Hiệu
		SetRank(%tbFaction[nIndex].tbRank[i])
	end
	SetCurCamp(4)----Màu chữ đỏ
	SetCamp(4) 
	Talk(1, "KickOutSelf", format("Ngươi đã gia nhập thành công phái <color=yellow>%s", %tbFaction[nIndex].szShowName))
end
------Tay Tuy------------
function clear_attibute_point()
local szTitle = LENHBAI_ADMIN.."<#>Xin chào <color=red>"..GetName().."<color>. Bạn cần tẩy điểm Tiềm Năng hay Kỹ Năng?\n\nHiện tại có <color=red>"..GetPlayerCount().." <color>người chơi đang trực tuyến.<color>"
local tbOpt =
{
{"Tẩy Điểm Kỹ Năng.", do_clear_skill},
{"Tẩy Điểm Tiềm Năng.", do_clear_prop},
{"Trở Về", NhanSkill},
{"Thoát."},
}
CreateNewSayEx(szTitle, tbOpt)
end
function do_clear_skill()
local i = HaveMagic(210) 
local j = HaveMagic(400) 
local n = RollbackSkill() 
local x = 0
if (i ~= -1) then i = 1; x = x + i end 
if (j ~= -1) then x = x + j end
local rollback_point = n - x 
if (rollback_point + GetMagicPoint() < 0) then 
rollback_point = -1 * GetMagicPoint()
end
AddMagicPoint(rollback_point)
if (i ~= -1) then AddMagic(210, i) end 
if (j ~= -1) then AddMagic(400, j) end
Msg2Player("Tẩy tủy thành công! Ngươi có "..rollback_point.." điểm kỹ năng để phân phối lại.")
KickOutSelf()
end
function do_clear_prop()
local base_str = {35,20,25,30,20} 
local base_dex = {25,35,25,20,15}
local base_vit = {25,20,25,30,25}
local base_eng = {15,25,25,20,40}
local player_series = GetSeries() + 1

local Utask88 = GetTask(88)
AddStrg(base_str[player_series] - GetStrg(1) + GetByte(Utask88, 1))
AddDex(base_dex[player_series] - GetDex(1) + GetByte(Utask88, 2))
AddVit(base_vit[player_series] - GetVit(1) + GetByte(Utask88, 3))
AddEng(base_eng[player_series] - GetEng(1) + GetByte(Utask88, 4))
end
------Lay Skill Theo ID--------
function LaySkillID()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
{
	{"Lấy Skills", g_AskClientStringEx, {"1200,20", 0, 256, "ID Skill", {AddSkill, {self}} }}, 
	{"Xóa Skills", g_AskClientStringEx, {"1200", 0, 300, "ID Skill", {DelSkill, {self}} }},
	--{"Xóa Skills", skillmoi},
	{"Lấy Danh Sách Skills", g_AskClientStringEx, {"1200,1210", 0, 256, "ID Skill", {AddDSSkill, {self}} }}, 
	{"Xóa Danh Sách Skills", g_AskClientStringEx, {"1,1500", 0, 256, "ID Skill", {DelDSSkill, {self}} }}, 
	{"Trở Về", NhanSkill},
	{"Thoát."},
}
CreateNewSayEx(szTitle, tbOpt)
end
function AddDSSkill(szPos)
       local tbPos = lib:Split(szPos, ",")
       local s = tonumber(tbPos[1])
       local e = tonumber(tbPos[2])
      for i=s,e do AddMagic(i,20) end
end 

function skillmoi()
AddMagic(1656,20)
AddMagic(1646,20)
AddMagic(1636,20)
AddMagic(1631,20)
end 

function DelDSSkill(szPos) 
      local tbPos = lib:Split(szPos, ",")
       local s = tonumber(tbPos[1])
       local e = tonumber(tbPos[2])
      for i=s,e do DelMagic(i) end
end 

function AddSkill(szPos)
       local tbPos = lib:Split(szPos, ",")
       local id = tonumber(tbPos[1])
       local cap = tonumber(tbPos[2])
      AddMagic(id,cap)
end

function DelSkill(szPos) 
      local idskill = tonumber(szPos) 
      DelMagic(idskill) 
end
---------Trang Thai--------------
function TrangThai()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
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
-------------Tao ITEM-------------------------------------------------------------------
function TaoItem() 
g_AskClientStringEx("6,1,222,0,0,0",1,9000,"Nhập Vào Item Code:",{TaoItemID}) 
end

function TaoItemID(szItem)
	local szICode = lib:Split(szItem, ",");
	local n = getn(szICode);
	if (n ~= 1) then
	if (n < 6) then Talk(1, "", format("Sai Item Code. Thiếu trường yêu cầu <color=yellow>%s<color>",n)); return end
	if (n > 7) then Talk(1, "", format("Sai Item Code. Quá nhiều trường dữ liệu <color=yellow>%s<color>",n)); return end
	local itclass = tonumber(szICode[1]); 
	local ittype = tonumber(szICode[2]); 
	local itid = tonumber(szICode[3]); 
	local itlv = tonumber(szICode[4]); 
	local itseri = tonumber(szICode[5]); 
	local itluck = tonumber(szICode[6]); 
	local itmagic = tonumber(szICode[7]); 
	if (itlv < 0) then Talk(1, "", format("Cấp độ man đồ không được thấp quá <color=yellow>%s<color>",itlv)); return end
	if (itlv > 10) then Talk(1, "", format("Chỉ hổ trợ đến cấp 10. Hiện tại nhập vào <color=yellow>%s<color>",itlv)); return end
	if (itmagic == nil) then itmagic=0; end
	AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
	else
	local EquipId = tonumber(szICode[1]); 
	AddGoldItem(0, EquipId);
	end
end
-------------Tao ITEM 2-------------------------------------------------------------------
function TaoItem2() 
g_AskClientStringEx("6,1,222,0,0,0",1,9000,"Nhập Vào Item Code:",{TaoItemID2}) 
end

function TaoItemID2(szItem)
	local szICode = lib:Split(szItem, ",");
	local n = getn(szICode);
	if (n ~= 1) then
	if (n < 6) then Talk(1, "", format("Sai Item Code. Thiếu trường yêu cầu <color=yellow>%s<color>",n)); return end
	if (n > 7) then Talk(1, "", format("Sai Item Code. Quá nhiều trường dữ liệu <color=yellow>%s<color>",n)); return end
	local itclass = tonumber(szICode[1]); 
	local ittype = tonumber(szICode[2]); 
	local itid = tonumber(szICode[3]); 
	local itlv = tonumber(szICode[4]); 
	local itseri = tonumber(szICode[5]); 
	local itluck = tonumber(szICode[6]); 
	local itmagic = tonumber(szICode[7]); 
	if (itlv < 0) then Talk(1, "", format("Cấp độ man đồ không được thấp quá <color=yellow>%s<color>",itlv)); return end
	if (itlv > 10) then Talk(1, "", format("Chỉ hổ trợ đến cấp 10. Hiện tại nhập vào <color=yellow>%s<color>",itlv)); return end
	if (itmagic == nil) then itmagic=0; end
	AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
	AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
	AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
	AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
	AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
	else
	local EquipId = tonumber(szICode[1]); 
	AddGoldItem(0, EquipId);
	end
end
-------------Tao ITEM 3-------------------------------------------------------------------
function TaoItem3() 
g_AskClientStringEx("6,1,222,0,0,0",1,9000,"Nhập Vào Item Code:",{TaoItemID3}) 
end

function TaoItemID3(szItem)
	local szICode = lib:Split(szItem, ",");
	local n = getn(szICode);
	if (n ~= 1) then
	if (n < 6) then Talk(1, "", format("Sai Item Code. Thiếu trường yêu cầu <color=yellow>%s<color>",n)); return end
	if (n > 7) then Talk(1, "", format("Sai Item Code. Quá nhiều trường dữ liệu <color=yellow>%s<color>",n)); return end
	local itclass = tonumber(szICode[1]); 
	local ittype = tonumber(szICode[2]); 
	local itid = tonumber(szICode[3]); 
	local itlv = tonumber(szICode[4]); 
	local itseri = tonumber(szICode[5]); 
	local itluck = tonumber(szICode[6]); 
	local itmagic = tonumber(szICode[7]); 
	if (itlv < 0) then Talk(1, "", format("Cấp độ man đồ không được thấp quá <color=yellow>%s<color>",itlv)); return end
	if (itlv > 10) then Talk(1, "", format("Chỉ hổ trợ đến cấp 10. Hiện tại nhập vào <color=yellow>%s<color>",itlv)); return end
	if (itmagic == nil) then itmagic=0; end
	AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
	AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
	AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
	AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
	AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
	AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
	AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
	AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
	AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
	else
	local EquipId = tonumber(szICode[1]); 
	AddGoldItem(0, EquipId);
	end
end

-------------Lay Trang Bị Glodequip------------------------------------------------------------------
function Glodequip() 
g_AskClientStringEx("111",1,9000,"Nhập Vào Glodequip Code:",{TaoItemGlodequip}) 
end
function TaoItemGlodequip(idgq)
AddGoldItem(0, ""..idgq.."")
end
---Ve BLH------------
function GoBLH() 
w,x,y=GetWorldPos() 
if (w~=53) then 
SetFightState(0) 
NewWorld(53,200*8,200*16) 
else 
SetPos(200*8, 200*16) 
end 
Msg2Player("Bạn di chuyển về <color=yellow>Ba Lăng Huyện<color> thành công."); 
end 

----Vòng Sáng - Danh Hiệu------
function vongsang(nindex)
Title_AddTitle(nindex, 1, 4302359);
Title_ActiveTitle(nindex);
SetTask(1122, nindex);
end

function nhandanhhieu()
local szTitle = "<npc>Xin chào <color=yellow>"..GetName().."<color> , xin mời chọn Danh Hiệu...!!!"
local tbOpt =
{
{"Thái thú Phượng Tường.", vongsang,{153}},
{"Thái thú Thành Đô.", vongsang,{154}},
{"Thái thú Đại Lý.", vongsang,{155}},
{"Thái thú Biện Kinh.", vongsang,{156}},
{"Thái thú Tương Dương.", vongsang,{157}},
{"Thái thú Dương Châu.", vongsang,{158}},
{"Thái thú Lâm An.", vongsang,{159}},
{"Võ Lâm Liên Đấu Quán Quân.", vongsang,{81}},
{"Võ Lâm Liên Đấu Hạng 2.", vongsang,{82}},
{"Võ Lâm Liên Đấu Hạng 3.", vongsang,{83}},
{"Võ Lâm Liên Đấu Hạng 4.", vongsang,{84}},
{"Trang Kế",danhhieu2},
{"Trở Lại",nhandanhhieu},
{"Thoát"},
}
	CreateNewSayEx(szTitle, tbOpt)
end

function danhhieu2()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
{
{"Tuyệt Thế Cao Thủ", vongsang,{228}},
{"Nhất Đại Tông Sư", vongsang,{239}},
{"Phiêu Mã Đại Tướng Quân.", vongsang,{185}},
{"Võ Học Kỳ Tài.", vongsang,{258}},
{"Ngự Long Cuồng Đao.", vongsang,{165}},
{"Tuyệt Thế Cao Thủ.", vongsang,{240}},
{"Long Thần Kiếm.", vongsang,{80}},
{"Thân Thủ Bất Phàm.", vongsang,{256}},
{"Bá Chủ Thất Thành.", vongsang,{193}},
{"Thiên Hạ Đệ Nhất Bang.", vongsang,{142}},
{"Trang Kế",danhhieu3},
{"Trở Lại",nhandanhhieu},
{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end

function danhhieu3()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
{
{"Độc Bá Thiên Hạ", vongsang,{325}},
{"Uy Mãnh Vô Songư", vongsang,{326}},
{"Lực áp Quần Hùng", vongsang,{327}},
{"Cao Thủ Võ Lâm", vongsang,{328}},
{"Ngũ Tuyệt chiến trường", vongsang,{329}},
{"Lục Tuyệt chiến trường", vongsang,{330}},
{"Thất Tuyệt chiến trường", vongsang,{331}},
{"Bát Tuyệt chiến trường", vongsang,{332}},
{"Cửu Tuyệt chiến trường", vongsang,{333}},
{"Thập Tuyệt chiến trường", vongsang,{334}},
{"Trang Kế",danhhieu4},
{"Trở Lại",nhandanhhieu2},
{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end

function danhhieu4()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
{
{"Top 1 Server", vongsang,{247}},
{"Thiên Hạ Vô Địch", vongsang,{248}},
{"Vô Đối", vongsang,{249}},
{"Tân thủ", vongsang,{3009}},
{"Vua PK.", vongsang,{229}},
{"Độc Cô Cầu Bại", vongsang,{237}},
{"Long Tranh Hổ đấu", vongsang,{236}},
{"Mới nhập giang hồ ", vongsang,{244}},
{"Võ Lâm Minh Chủ", vongsang,{3000}},
{"Võ Lâm Chí Tôn.", vongsang,{210}},
{"Trở Lại",danhhieu4},
{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end


---------------Mỏ Rộng Rương--------------------------------------
function moruong()
OpenStoreBox(1)
OpenStoreBox(2)
OpenStoreBox(3)
AddItem(6,1,1427,90,1,0,0)
end
----------------------Nhận Trấn Bang Chi Bảo-------------------------------------------------------------
function TBCB()
local szTitle = LENHBAI_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
local tbOpt =
	{
		{"Thiếu Lâm",CBTL},
		{"Thiên Vương",CBTV},
		{"Nga My",CBNM},
		{"Thúy Yên",CBTY},
		{"Ngũ Độc",CBND},
		{"Đường Môn",CBDM},
		{"Cái Bang",CBCB},
		{"Thiên Nhẫn",CBTN},
		{"Võ Đang",CBVD},
		{"Côn Lôn",CBCL},
		{"Trở Lại",TrangBi},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end

function CBTL()

AddGoldItem(0,769)
AddGoldItem(0,771)
AddGoldItem(0,776)
end

function CBTV()
AddGoldItem(0,793)
end

function CBNM()
AddGoldItem(0,796)
AddGoldItem(0,801)
AddGoldItem(0,808)
end

function CBTY()
AddGoldItem(0,811)
AddGoldItem(0,816)
end

function CBND()
AddGoldItem(0,829)
AddGoldItem(0,834)
end

function CBDM()
AddGoldItem(0,843)
AddGoldItem(0,854)
end

function CBCB()
AddGoldItem(0,855)
end

function CBTN()
AddGoldItem(0,868)
AddGoldItem(0,874)
AddGoldItem(0,876)
end

function CBVD()
AddGoldItem(0,881)
AddGoldItem(0,888)
end

function CBCL()
AddGoldItem(0,891)
AddGoldItem(0,898)
AddGoldItem(0,901)
end
