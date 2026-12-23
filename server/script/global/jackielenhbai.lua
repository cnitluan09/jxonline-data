IncludeLib("ITEM");
IncludeLib("SETTING")
IncludeLib("FILESYS")
IncludeLib("LEAGUE");
IncludeLib("TONG")
IncludeLib("RELAYLADDER");
--Include("\\script\\global\\titlefuncs.lua")
Include("\\script\\global\\weapon_ring.lua")
Include("\\script\\global\\npc\\trungsinh.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\global\\fuyuan.lua")
--Include("\\script\\missions\\leaguematch\\npc\\officer.lua")
--Include("\\script\\lib\\log.lua")
--Include("\\script\\bonusvlmc\\fucmain.lua")
Include("\\script\\global\\equip_system.lua")
Include("\\script\\global\\gm\\callboss.lua")
Include("\\script\\global\\jackie\\npc\\npccongfullskill.lua")
--Include("\\script\\global\\npc\\ht_shopvip1.lua")
--Include("\\script\\global\\npc\\shopvip2.lua")
-- [stripped post-SHXT] Include("\\script\\task\\partner\\education\\swordking_people.lua")
----------------------------------------------------------------------------------------------------------------------------------------------------------------
----------BANG HOI--------------
Include("\\script\\global\\repute_head.lua")
Include("\\script\\misc\\league_cityinfo.lua")


CAMNANG_ADMIN = "<#><link=image[0]:\\spr\\item\\Nam.spr>Cẩm Nang ADMIN: <link>"
if GetSex() == 1 then
CAMNANG_ADMIN = "<#><link=image[0]:\\spr\\item\\Nu.spr>Cẩm Nang ADMIN: <link>"
end

function main()
	dofile("script/global/jackielenhbai.lua")
	local sex = GetSex();
	if sex == 0 then sex = "Nam" else sex = "Nữ" end 
		local Faction = GetLastFactionNumber();
		local zFaction = "Chưa gia nhập môn phái"
	if Faction == 0 then zFaction = "Thiếu Lâm" 
	elseif Faction == 1 then zFaction = "Thiên Vương Bang"
	elseif Faction == 2 then zFaction = "Đường Môn" 
	elseif Faction == 3 then zFaction = "Ngũ Độc" 
	elseif Faction == 4 then zFaction = "Nga My" 
	elseif Faction == 5 then zFaction = "Thúy Yên" 
	elseif Faction == 6 then zFaction = "Cái Bang" 
	elseif Faction == 7 then zFaction = "Thiên Nhẫn" 
	elseif Faction == 8 then zFaction = "Võ Đang" 
	elseif Faction == 9 then zFaction = "Côn Lôn" 
	elseif Faction == 10 then zFaction = "Hoa Sơn"
	end
	local nMoney = GetBoxMoney()+ GetCash()
	local sMoney = nMoney/10000
	local szTitle =CAMNANG_ADMIN.. "Xin chào Gamemaster <color=red>"..GetName().."<color>, sẽ giúp đỡ bạn nhưng lúc cần thiết !<color>\n\n<pic=135> Giới Tính: <color=red>"..sex.."<color>\n<pic=135> Môn Phái : <color=yellow>"..zFaction.."<color>\n<pic=135> Cấp Độ   : <color=red>"..GetLevel().."<color>\n<pic=135> Tiền Vạn : <color=yellow>"..sMoney.."<color> vạn\n<pic=135> Trang Chủ: <color=red>Youtube.com/c/JackieGaming<color>\n<color=green><pic=137> Chú ý bảo vệ sức khỏe và tài sản khi chơi Game<pic=115><color>"
	local tbOpt =
	{
		{"Test danh hiệu", testplayertitle},		
		{"Nhận danh hiệu", addplayertitle},		
		{"Remove danh hiệu", removeplayertitle},		
		--{"Test Skill", addtestskill},		
		--{"Thêm Skill", themskill150},
		--{"Xóa Skill", xoaskill150},
		--{"Lấy Hoa", layphao},
		--{"Lấy item theo ID", layitemtheoid},
		--{"Dich chuyen tuc thoi trong map", dichchuyentucthoitrongmap},
--		{"Get Tọa Độ",gettoadodangdung},
		--{"Cộng tiềm năng",add_prop},
		--{"Đi đến bản đồ",didenbando},
		--{"Đi bãi train 1x", gotobaitrain1x},
		--{"Đi đến boss Sát thủ", gotobosssatthu},
		--{"Lay Tien Thao Lo", laytienthaolo},
		--{"Cộng full Skill", addfullskill},
		--{"Add Ngua", addnguacapcao},
		--{"Trùng sinh", npctrungsinh},
		--{"Xoa NPC", xoanpcdaadd},	
		--{"Add NPCS", themnpcbangtay},
		--{"Quản lý Nhân vật", ManageCharacterSystem},
		--{"Nhận Skill Hoa Sơn", fix_skill_hs},
		--{"Quản lý EXP", ManageExpSystem},
		{"Quản lý toàn bộ máy chủ", ManagePlayerSystem},
		--{"Quản lý Bang Hội", ManageTongSystem},
		--{"Tính năng tàng hình",HideFeature},
		--{"Biến thành hình dáng GM", ChangeMaskFeature},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
	return 1;
end


function vongsang(nindex)
Title_AddTitle(nindex, 1, 4302359);
Title_ActiveTitle(nindex);
SetTask(1122, nindex);
end


function testplayertitle()
	AskClientForNumber("themvongsang", 0, 5000, "Xin nhập id")
end

function themvongsang(nump)
local nindex=nump
Title_AddTitle(nindex, 1, 4302359);
Title_ActiveTitle(nindex);
SetTask(1122, nindex);
end

function removeplayertitle()
AskClientForNumber("xoavongsang", 0, 5000, "Xin nhập id")
	
end

function xoavongsang(num3)
	Title_RemoveTitle(num3)
--	RemoveSkillState()
end



function abcxyz(nindex)
Title_AddTitle(nindex, 1, 64800);
Title_ActiveTitle(nindex);
SetTask(1122, nindex);
end

function addplayertitle()
local szTitle = CAMNANG_ADMIN.."Chọn Danh Hiệu Jackie"
local tbOpt =
{
	{"Vòng sáng Jackie 1", abcxyz,{424}},
	{"Vòng sáng Jackie 2", abcxyz,{425}},
	{"Vòng sáng Jackie 3", abcxyz,{426}},
	{"Vòng sáng Jackie 4", abcxyz,{427}},
	{"Vòng sáng Jackie 5", abcxyz,{428}},
	{"Trang kế",trangke1},
	{"Thoát"}
}
	CreateNewSayEx(szTitle, tbOpt)

end

function trangke1()
local szTitle = CAMNANG_ADMIN.."Chọn Danh Hiệu Jackie"
local tbOpt =
{
	{"Vòng sáng Jackie 6", abcxyz,{429}},
	{"Vòng sáng Jackie 7", abcxyz,{430}},
	{"Vòng sáng Jackie 8", abcxyz,{431}},
	{"Vòng sáng Jackie 9", abcxyz,{432}},
	{"Vòng sáng Jackie 10", abcxyz,{433}},
	{"Trang kế",trangke2},
	{"Thoát"}
	}
	CreateNewSayEx(szTitle, tbOpt)

end

function trangke2()
local szTitle = CAMNANG_ADMIN.."Chọn Danh Hiệu Jackie"
local tbOpt =
{
	{"Vòng sáng Jackie 11", abcxyz,{434}},
	{"Vòng sáng Jackie 12", abcxyz,{435}},
	{"Vòng sáng Jackie 13", abcxyz,{436}},
	{"Vòng sáng Jackie 14", abcxyz,{437}},
	{"Vòng sáng Jackie 15", abcxyz,{438}},
	{"Trang kế",trangke3},
	{"Thoát"}
	}
	CreateNewSayEx(szTitle, tbOpt)

end

function trangke3()
local szTitle = CAMNANG_ADMIN.."Chọn Danh Hiệu Jackie"
local tbOpt =
{
	{"Vòng sáng Jackie 16", abcxyz,{439}},
	{"Vòng sáng Jackie 17", abcxyz,{440}},
	{"Vòng sáng Jackie 18", abcxyz,{441}},
	{"Vòng sáng Jackie 19", abcxyz,{442}},
	{"Vòng sáng Jackie 20", abcxyz,{443}},
	{"Trang kế",trangke4},
	{"Thoát"}
	}
	CreateNewSayEx(szTitle, tbOpt)

end

function trangke4()
local szTitle = CAMNANG_ADMIN.."Chọn Danh Hiệu Jackie"
local tbOpt =
{
	{"Vòng sáng Jackie 21", abcxyz,{444}},
	{"Vòng sáng Jackie 22", abcxyz,{445}},
	{"Vòng sáng Jackie 23", abcxyz,{446}},
	{"Vòng sáng Jackie 24", abcxyz,{447}},
	{"Vòng sáng Jackie 25", abcxyz,{448}},
	{"Trang kế",trangke5},
	{"Thoát"}
	}
	CreateNewSayEx(szTitle, tbOpt)

end

function trangke5()
local szTitle = CAMNANG_ADMIN.."Chọn Danh Hiệu Jackie"
local tbOpt =
{
	{"Vòng sáng Jackie 26", abcxyz,{449}},
	{"Vòng sáng Jackie 27", abcxyz,{450}},
	{"Vòng sáng Jackie 28", abcxyz,{451}},
	{"Vòng sáng Jackie 29", abcxyz,{452}},
	{"Vòng sáng xanh", abcxyz,{453}},
	{"Thoát"}
	}
	CreateNewSayEx(szTitle, tbOpt)
end


function themskill150()
--for i=1669,1677 do
--AddMagic(1679,20)
--end
	AskClientForNumber("themskilljackie", 0, 5000, "Xin nhập id Skill");
end

function themskilljackie(numm)
AddMagic(numm,20)
end
function layphao()
--AddItem(6,1,4881,0,0,0)
	AskClientForNumber("addphao", 0, 5000, "Xin nhập số lượng");
end

function xoaskill150()
	AskClientForNumber("xoaskilljackie", 0, 5000, "Xin nhập id Skill");
end

function xoaskilljackie(nums)
DelMagic(nums)
end
function addphao(numa)
for i=1,numa do
	AddItem(6,1,1353,0,0,0)
end
end


function layitemtheoid()
--AddItem(6,1,1351,0,0,0)
	AskClientForNumber("additemtheoid", 0, 5000, "Xin nhập ID item");
end

function additemtheoid(numb)
	AddItem(6,1,numb,0,0,0)
end



function laytienthaolo()
AddItem(6,1,71,0,0,0)
end

function gotobaitrain1x()
	NewWorld(995,1581,3197)
	SetFightState(1)
end


function addfullskill()
dialog_main()
end

function addtestskill()
--AddMagic(1647,20)
--AddMagic(974,20)
--AddMagic(1001,20)
--AddMagic(1004,20)
--AddMagic(1005,20)
--AddMagic(1006,20)
--AddMagic(1013,20)
--AddMagic(1015,20)
--AddMagic(1016,20)
g_AskClientNumberEx(0, 1650, "ID Skill", {codeskill, {i}})

return 1
end
function codeskill(nCount)
	SetTaskTemp(2,nCount)
	CastSkill(nCount,20)
	Msg2Player("ID Skill: <color=yellow>"..GetTaskTemp(2).."<color>")
end


function addnguacapcao()
--AddGoldItem(0, 5936)
--AddGoldItem(0, 6265)


--Add ngua
--0,10,5 trong file horse cú 1 b? 10 con ? c?t D => s? 5 cú th? là ID res, C?t E là spr khi b? vào ruong
--s? 2 = là theo th? t? tớnh
-- vớ d? 0,10,5,1,0,0,0 => s? 1 là con ễ Võn é?p Tuy?t, 
-- vớ d? 0,10,5,2,0,0,0 => s? 1 là con Xớch Th?, 

--AddItem(0,10,5,4,0,0,0)
AddItem(0,3,0,1,0,0,0)
--AddItem(0,10,35,10,0,0,0)
--AddItem(0,10,33,2,0,0,0)
--AddItem(0,10,34,10,0,0,0)
--AddItem(0,10,37,10,0,0,0)
--AddItem(0,0,0,6,1,200,10)
--AddItem(0,0,1,6,1,200,10)

--AddGoldItem(0, 626)

end


function gettoadodangdung()
local w,x,y = GetWorldPos()
local nIdPlay = PlayerIndex
Say("Máp số <color=Green>"..w.."<color> tọa độ <color=Yellow>"..x..", "..y)
end;

function npctrungsinh()
ChuyenSinh()
end

------
--Add NPC

addnpcbangtay={ --ffadd
--{id quai, level, mapid, x, y, n/a, ten quai, kieu quai[0: quai thuong, 1: quai vang, 2: quai xanh, n/a, n/a}
--{624,80,53,1606,3208,0,"",1,"",1},
{1496,  53,  1606, 3208, "", "cayda"},

}


function add_npcbangtay(Tab)
	for i = 1 , getn(Tab) do 
		local itemlist = Tab[i]
		SId = SubWorldID2Idx(itemlist[2]);
		if (SId >= 0) then
			
			npcindex = AddNpc(itemlist[1], 1, SId, itemlist[3] * 32, itemlist[4] * 32, 1, itemlist[6]);
			SetNpcScript(npcindex, itemlist[5]);
		else
			if itemlist[1] == 1454 then
				print(itemlist[6], itemlist[2])
			end
		end;
	end	
end;

function didenbando()
	
	--NewWorld(24,1700,3185) - 
	--NewWorld(40,1671,3038) -- Nhan Dang Son
	NewWorld(2,2345,3497)
	SetFightState(1);


end

function themnpcbangtay()
--	add_npcbangtay(addnpcbangtay);
	AskClientForNumber("addnpctheoid", 1, 2000, "Xin nhập id NPC");
end
function addnpctheoid(num)
	local nw,nx,ny = GetWorldPos();
	local index = AddNpcEx(num,80,4,SubWorldID2Idx(nw),nx*32,ny*32,1,"AddNPC",1);
	SetNpcDeathScript(index,"\\script\\global\\jackielenhbai.lua")		
end

function dichchuyentucthoitrongmap()
	AskClientForNumber("toadox", 1, 2000, "Xin nhập toa do X");
end

function toadox(num2)
	local Dw, Dx, Dy = GetWorldPos();
	NewWorld(Dw,num2*8,num2*16)
end
--xoanpcdaadd

function xoanpcdaadd()
local w,x,y = GetWorldPos()
local nIdPlay = PlayerIndex
ClearMapNpcWithName(w,"AddNPC")
end


function add_prop()
	Say("Ngươi muốn tăg chỉ số nào", 4,
			"Tăng sức mạnh/add_prop_str",
			"Tăng thân pháp/add_prop_dex",
			"Tăng sinh khí/add_prop_vit",
			"Tăng nội công/add_prop_eng")
end

function add_prop_str()
	AskClientForNumber("enter_str_num", 0, GetProp(), "Nhập số: ");
end

function add_prop_dex()
	AskClientForNumber("enter_dex_num", 0, GetProp(), "Nhập số: ");
end

function add_prop_vit()
	AskClientForNumber("enter_vit_num", 0, GetProp(), "Nhập số: ");
end

function add_prop_eng()
	AskClientForNumber("enter_eng_num", 0, GetProp(), "Nhập số: ");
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


---------

function fix_skill_hs()
AddMagic(1347) --Skill Hoa son
		AddMagic(1372) --Skill Hoa son
		AddMagic(1349) --Skill Hoa son
		AddMagic(1374) --Skill Hoa son
		AddMagic(1350) --Skill Hoa son
		AddMagic(1375) --Skill Hoa son
		AddMagic(1351) --Skill Hoa son
		AddMagic(1376) --Skill Hoa son
		AddMagic(1354) --Skill Hoa son
		AddMagic(1378) --Skill Hoa son
		AddMagic(1355) --Skill Hoa son
		AddMagic(1379) --Skill Hoa son
		AddMagic(1358) --Skill Hoa son
		AddMagic(1360) --Skill Hoa son
		AddMagic(1380) --Skill Hoa son
		AddMagic(1364,20) --Skill Hoa son
		AddMagic(1382,20) --Skill Hoa son
		AddMagic(1363,20) --Skill Hoa son --------Skill
		AddMagic(1365,20) --Skill Hoa son
		AddMagic(1370,20) --Skill Hoa son
		AddMagic(1369,20) --Skill Hoa son
		AddMagic(1384,20) --Skill Hoa son
		AddMagic(1368,20) --Skill Hoa son --------Doc Co Cuu Kiem
		KickOutSelf()
end

----
function ManageExpSystem()
Say("Admin anh muốn gì?:",5,
	                  "x2 Exp Server/#expsv(2)",
		"x3 Exp Server/#expsv(3)",
		"x4 Exp Server/#expsv(4)",
		"x5 Exp Server/#expsv(5)",
		"Exp Tro Lai Nhu Cu/#expsv(1)",
		"Thoat./")
end
function expsv(x)
--AddSkillState(440, 1, 1, 64800);
SetGlbMissionV(27,x)
AddGlobalCountNews("Thông báo: Server đang diễn ra sự kiện Điểm kinh nghiệm (Exp) x "..x.."!",3)
end
----------------
function ManageCharacterSystem()

local szTitle = CAMNANG_ADMIN.."<color=red>Hổ trợ GM<color>.<enter><color=yellow>Võ Lâm Truyền Kỳ<color><enter>Hoan nghênh các anh hùng hào kiệt... ! <enter>Script GM By <color=green>Jackie Gaming<color>"
		local tbOpt =
	{
		{"Đổi tên nhân vật", DoiTenNV},
		{"Gọi bạn đồng hành", partner_getdust1},
		--{"Nhận kỹ năng hổ trợ tân thủ.", hotrotanthu},
		--{"Nhập code nhận quà", phanthuong},
		--{"Gia nhập phái Hoa Sơn", dkgm3},
		{"Hủy trang bị khóa", deltem},	
		--{"Xem Danh Sách Thập đại cao thủ", dkgm4},
		{"Xem số người chơi đang Online", dkgm9},
		{"Đổi rác lấy vũ khí ngẫu nhiên", doirac},
		{"Trở lại",main},
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
end


function DoiTenNV()
	AskClientForString("danhten", "", 1, 100, "Xin nhập tên muốn đổi");
end

function danhten(strings)
	RenameRole(strings)
end


--------


function partner_getdust1()
partner_givetodo()
end


--------


function phanthuong()
if CalcFreeItemCellCount() < 10 then
		Say("Hãy cất bớt vật phẩm để đảm bảo có 10 ô trống rồi hãy mở.",0);
		return 1;
end
AskClientForString("checkcode", "", 1, 100, "Xin nhập code");
end
tbitem  =
	{
		[1]	={szName = "Tiên thảo lộ", tbProp = {6, 1, 71, 1,0,0}, nCount = 5, nExpiredTime = 10080, nBindState = -2},
		[2]	={szName = "Hồi thành phù (nhỏ)", tbProp = {6, 1, 1082,1,0,0}, nCount = 1, nExpiredTime = 43200, nBindState = -2},
		[3]	={szName = "Phúc Duyên Lộ (Trung)", tbProp = {6, 1, 123,1,0,0}, nCount = 1, nExpiredTime = 10080, nBindState = -2},
		[4]	={szName = "Mảnh bản đồ sơn hà xã tắc (1000 mảnh)", tbProp = {6, 1, 2514,1,0,0}, nCount = 1, nExpiredTime = 10080, nBindState = -2},
		[5]	={szName="Thần Hành Phù",tbProp={6,1,1266,1,0,0},nCount=1,nExpiredTime=43200,nBindState = -2},
		[6]	={szName="Tân Thủ Lệnh",tbProp={6,1,4265,1,0,0},nCount=1,nExpiredTime=14400,nBindState = -2},
	}
function checkcode(strings)
	if strings=="KAKAMI"then
		AddStackItem(100,4,417,1,1,0,0,0)
		AddStackItem(100,4,417,1,1,0,0,0)
		AddStackItem(100,4,417,1,1,0,0,0)
		AddStackItem(100,4,417,1,1,0,0,0)
		AddStackItem(100,4,417,1,1,0,0,0)
	end
	if GetTask(3000)==1 then
		Talk(1, "", "Bạn đã nhận rồi mà ");
		return
	end
	if strings=="NAMCUNG"then
		tbAwardTemplet:GiveAwardByList(tbitem, "Phần thưởng tân thủ");
		SetTask(3000,1)
	else
		Talk(1, "", "Code sai");
	end
end


function hotrotanthu()
	if GetLevel()<50 then
		AddSkillState(512,20,1,60*60*18)
		AddSkillState(527,5,1,60*60*18)
		AddSkillState(313,5,1,60*60*18)  	--Vong duoi chan
		AddSkillState(314,12,1,60*60*18)	 --Vong duoi chan
		AddSkillState(546,1,1,60*60*18)		 --Rong bay
		Talk(1, "", "Bạn sẽ được nhận hổ trợ kỹ năng này đến cấp 50");
		Msg2Player( "Nhập mã <color=yellow>NAMCUNG<color> để được tặng thưởng nhé" );
		tbAwardTemplet:GiveAwardByList(tbItem, "Phần thưởng tân thủ");
	end
end

----------

function deltem()
	if (GetBoxLockState() ~= 0) then
		Say("Xin mở khóa rương trước !", 0)
		return
	end
	GiveItemUI("Hủy vật phẩm", "Đại hiệp hãy cẩn trọng trong việc hủy vật phẩm!", "DisposeConfirm", "onCancel", 1);
end

function DisposeConfirm(nCount)
	if (nCount ~= 1) then 
		Talk(1, "", "Mỗi lần chỉ có thể hủy được một vật phẩm!!");
		return
	end
	
	local nItemIndex = GetGiveItemUnit(nCount)	
	local nBindState = GetItemBindState(nItemIndex)
	
	if (nBindState >=0)  then
		Talk(1, "", "Vật phẩm cần hủy phải là vật phẩm khóa!");
		return
	end
	local strItem = GetItemName(nItemIndex)
	RemoveItemByIndex(nItemIndex)
	Talk(1, "", "Đại hiệp có thể sắp xếp lại rương chứa đồ rồi!");
	Msg2Player("Đại hiệp vừa hủy vật phẩm thành công")
	WriteLog(date("%Y%m%d %H%M%S").."\t".." Hủy item khóa "..GetAccount().."\t"..GetName().."\t".." Huỷ item "..strItem)
end

function dkgm4()
	LoadFromFile()
	tbTop10:Regist()
	tbTop10:UpdateTopList()
	tbTop10:hangcanhan()
	tbTop10:ShowTopList()
end

function dkgm9()
Msg2Player("<color=yellow>Hiện tại đang có<color><color=green> "..GetPlayerCount().."<color> Ngưười Online !.")
Say("Hiện tại đang có <color=green> "..GetPlayerCount().." <color> người Online")
end

function doirac()
weapon_ring()
end


----------------------------
----------Bang Hoi----------
----------------------------
function ManageTongSystem()
	local strTongName = GetTongName()
	if (strTongName == nil or strTongName == "") then
	local szTitle = CAMNANG_ADMIN.."Xin chào Admin <color=red>"..GetName().."<color>,Những chức năng bên dưới có thể giúp bạn kiểm tra Server hoặc hổ trợ người chơi.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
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
		AddLeadExp(20000)
		AddEventItem(195)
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
-------


function HideFeature()
local szTitle = CAMNANG_ADMIN.."Xin chào Gamemaster <color=red>"..GetName().."!<color>"
	local tbOption = {};
	if (GetSkillState(733) == -1) then
		tinsert(tbOption, {"Bật tính năng tàng hình", GMHide})
	else
		tinsert(tbOption, {"Tắt tính năng tàng hình", GMShow})
	end
		tinsert(tbOption, {"Đóng."})
	CreateNewSayEx(szTitle, tbOption)
end

function ChangeMaskFeature()
local szTitle = CAMNANG_ADMIN.."Xin chào Gamemaster <color=red>"..GetName().."!<color> <enter> Tính năng biến thành <color=red>GameMaster.<color>"
	local tbOption = {};
	if (IsOwnFeatureChanged() == 0) then
		tinsert(tbOption, {"Bật tính năng biến hình", ChangeMask})
	else
		tinsert(tbOption, {"Tắt tính năng biến hình", RestoreMask})
	end
		tinsert(tbOption, {"Đóng."})
	CreateNewSayEx(szTitle, tbOption)
end

function GMHide()
	AddSkillState(733,1,0,777600);
	Msg2Player("Bật chức năng ẩn thân cho GM");
end

function GMShow()
	AddSkillState(733,1,0,18*1);
	Msg2Player("Tắt chức năng ẩn thân cho GM");
end


function ChangeMask()
	ChangeOwnFeature(0,0,567);
	Msg2Player("Biến thành hình dạng GM");
end

function RestoreMask()
	RestoreOwnFeature();
	Msg2Player("Trở lại hình dạng ban đầu");
end


function ManagePlayerSystem()

    local nNam = tonumber(GetLocalDate("%Y")); 
    local nThang = tonumber(GetLocalDate("%m")); 
    local nNgay = tonumber(GetLocalDate("%d")); 
    local nGio = tonumber(GetLocalDate("%H")); 
    local nPhut = tonumber(GetLocalDate("%M")); 
    local nGiay = tonumber(GetLocalDate("%S")); 
    local nW, nX, nY = GetWorldPos() 
    local nIdPlay = PlayerIndex 
    local tbSay = {}
	--		tinsert(tbSay,"Thông tin người chơi./Show")
			tinsert(tbSay,"Thao tác lên người chơi./luachonid1")
	--		tinsert(tbSay,"GameMaster./luachonid2")
			tinsert(tbSay,"Call Boss New./kimquang11")
			tinsert(tbSay,"Nhận Túi Xu./tuixu")
	--		tinsert(tbSay,"Nhận Dã Tẩu Bí Tịch./datau")
			tinsert(tbSay,"Mở Shop Tiền Vạn/shop11")
			tinsert(tbSay,"Chết Tạo Đồ Tím/onFoundryItem")
			tinsert(tbSay,"Reload Script./ReLoadScript")
			tinsert(tbSay,"Thoát/no")
			tinsert(tbSay,"Trở lại.")
		Say("Xin Chào <color=red>"..GetName().."<color>!\nTọa độ hiện tại: <color=green>"..nW.."<color> <color=blue>"..nX.."/"..nY.."<color> \n<color>Index:           <color=green>"..nIdPlay.."<color>\nSố SHXT: <color=green>        "..GetTask(T_SonHaXaTac).."<color> mảnh.\nHiện Đang Có:    <bclr=red><color=yellow>["..GetPlayerCount().."]<color><bclr> người chơi trong game.\n", getn(tbSay), tbSay)


end

function kimquang11() 
Auto_TestBoss()
end



---tui xu---
function tuixu()
AskClientForNumber("tuixu1",0,999,"Nhập Số Lượng:") 
end;
function tuixu1(sltuixu)
for i = 1, sltuixu do
local tuixujackie = AddItem (6,1,4869,0,0,0)
SetItemBindState(tuixujackie,-2)
end
Msg2Player("Bạn nhận được <color=yellow>"..sltuixu.." <color>Túi Xu.")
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
    lif=GetExtPoint() 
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
            --tinsert(tbSay,"Add điểm cho người chơi../buffpoint")
            tinsert(tbSay,"Kích nhân vật./kick")
			tinsert(tbSay,"Cấm Chát./camchat")
			tinsert(tbSay,"Mở Chát./mochat")
            tinsert(tbSay,"Thoát./no")
			tinsert(tbSay,"Trở lại.")            
    Say("- Tài Khoản:<color=green> "..tk.."<color>       - Nhân Vật   :<color=green> "..ObjName.."<color>\n- Cấp độ   :<color=green> "..lev.."<color>           - Kinh nghiệm: <color=green>"..xp.."%<color>\n- Màu      :<color=green> "..cam.."<color>            - Môn phái   : <color=green>"..fac.."<color>\n- Tiền Mặt :<color=green> "..(cash/10000).." vạn<color>   - Tiền Đồng  : <color=green>"..lif.." đồng<color>\n- Vị trí   : <color=blue>"..w.."<color>,<color=green>"..x.."<color>,<color=green>"..y.."<color>", getn(tbSay), tbSay)
    Msg2Player("Người chơi <color=cyan>"..xinxi) 
end 
end; 


--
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

--


function shop11()
Sale(179); 
end

function onFoundryItem() 
FoundryItem();     
end 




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



function gotobosssatthu()
	
	local tab_Content = {
		"Boss Sát thủ 2x/#gopos_2x()",
		"Boss Sát thủ 3x/#gopos_3x()",
		"Boss Sát thủ 4x/#gopos_4x()",
		"Boss Sát thủ 5x/#gopos_5x()",
		"Boss Sát thủ 6x/#gopos_6x()",
		"Boss Sát thủ 7x/#gopos_7x()",
		"Boss Sát thủ 8x/#gopos_8x()",
		"Boss Sát thủ 9x/#gopos_9x()",
		"Thoat/no"
	}
	Say("Hãy chọn nơi ngươi muốn di chuyển đến đó.", getn(tab_Content), tab_Content);
end;




tab_lv2xmap = {
		{73,1544,2944,"Trác Lãnh Cầm","Phục Lưu Động",},
		{73,1416,3024,"Tiêu Thiên Ngạo","Phục Lưu Động",},
		{73,1640,3088,"Mục Minh Kiệt","Phục Lưu Động",},
		{73,1736,3040,"Tất Vưu Phóng","Phục Lưu Động",},
		{43,1600,3024,"Lục Cửu U","Kiếm Các Trung Nguyên",},
		{43,1712,3136,"Bộ Hiêu Trần","Kiếm Các Trung Nguyên",},
		{43,1800,3056,"Cốc Kiếm Thu","Kiếm Các Trung Nguyên",},
		{43,1784,2736,"Thiệu Hoa Dung","Kiếm Các Trung Nguyên",},
		{71,1680,3136,"Quan Tử Mạc","Bạch Thủy động",},
		{71,1600,3072,"Bành Thích Hải","Bạch Thủy động",},
		{71,1576,3184,"Bích Phù Bình","Bạch Thủy động",},
		{71,1592,3280,"Trượng Lãnh sơn ","Bạch Thủy động",},
		{83,1512,3072,"Tiêu Kiếm Tuyết","Hỏa Lang động",},
		{83,1560,2880,"Kha Thiếu Gia","Hỏa Lang động",},
		{83,1720,3024,"Chưởng Bát Phương","Hỏa Lang động",},
		{83,1696,3184,"Mộng ất  Phi","Hỏa Lang động",},
		{14,1792,3520,"Tư Đồ Tuyệt Chủy","Mãnh Hổ động",},
		{14,1712,3312,"Thượng Quan Lãng","Mãnh Hổ động",},
		{14,1624,3136,"Dương Thanh ẩn","Mãnh Hổ động",},
		{14,1704,3200,"Ngụy Chiêm Thân","Mãnh Hổ động",},    
}

tab_lv3xmap = {
	{4,1576,2992,"Đào Đoạt Thu","Kim Quang động",},
	{4,1752,3248,"Xà Bá Đông ","Kim Quang động",},
	{4,1744,2960,"Lương Tư Nam ","Kim Quang động",},
	{4,1536,2880,"Trác Thất Lang","Kim Quang động",},
	{22,1720,3184,"Kiều Đỉnh Thiên","Bạch Vân động",},
	{22,1784,3040,"Trọng Vô Cấp ","Bạch Vân động",},
	{22,1888,3200,"Khí Cầm Sĩ ","Bạch Vân động",},
	{22,1720,3344,"Đinh Văn Dục","Bạch Vân động",},
	{77,1368,3504,"Phong Ngũ ấn","Yến Tử động",},
	{77,1440,3344,"Khang  Bất Hối","Yến Tử động",},
	{77,1648,3264,"Phương Dực Viêm","Yến Tử động",},
	{77,1616,3520,"Ninh Tâm Cuồng","Yến Tử động",},
	{141,1568,3264,"Hình Phụ Sinh","tầng 1 Dược Vương động",},
	{141,1552,3216,"Hoắc Trấn Phi","tầng 1 Dược Vương động",},
	{141,1656,3264,"Quản Vô Yếm","tầng 1 Dược Vương động",},
	{141,1632,3184,"Diệp Vĩnh Ân","tầng 1 Dược Vương động",},
	{193,1248,2960,"Âu chí Phong","Vũ Di sơn",},
	{193,912,2656,"Độc Cô Hiệp ","Vũ Di sơn",},
	{193,960,2704,"Hạng Phù Nhai","Vũ Di sơn",},
	{193,1440,3168,"Nghê Đại Chu","Vũ Di sơn",},
}
tab_lv4xmap = {
{5,1616,3472,"Du Thán Giang ","Kinh Hoàng động",},
{5,1440,3376,"Hạ Hùng Phi","Kinh Hoàng động",},
{5,1600,3280,"Tống Vũ Phong","Kinh Hoàng động",},
{5,1752,3616,"Lộ Thượng Nhân","Kinh Hoàng động",},
{168,1760,3216,"Nhậm Tông Hoành","Phụng Nhãn động",},
{168,1760,3024,"Hàn Khanh Long","Phụng Nhãn động",},
{168,1640,2912,"Trì Phẩm Chân","Phụng Nhãn động",},
{168,1520,2928,"Chung Thiết Thối","Phụng Nhãn động",},
{23,1696,3168,"Điêu Dịch Đao","Thần Tiên động",},
{23,1768,3072,"Đồ Tàn Sinh","Thần Tiên động",},
{23,1864,3168,"Bàng Vô Tĩnh","Thần Tiên động",},
{23,1768,3312,"Lý Hoa Độ","Thần Tiên động",},
{91,1536,3008,"Thích ảnh Sa","Kê Quán động",},
{91,1528,2784,"Nguy Nhân Tử ","Kê Quán động",},
{91,1688,2960,"Cố Viễn Khê ","Kê Quán động",},
{91,1656,3088,"Tang Ninh Cốc","Kê Quán động",},
{135,1736,2960,"Diêm Tự Hữu","Kiến Tính Phong sơn  động",},
{135,1808,3040,"Đàm Thiên Bộc","Kiến Tính Phong sơn  động",},
{135,1608,3088,"Thạch Cố Kiều","Kiến Tính Phong sơn  động",},
{135,1536,2896,"ứng Thái Hiệp","Kiến Tính Phong sơn  động",},

}
tab_lv5xmap = {
{12,1792,3168,"Mạnh Đạp Hồng","Mật đạo Tín Tướng tự",},
{12,1720,3104,"Ân  Tức Hận","Mật đạo Tín Tướng tự",},
{12,1696,3200,"Hoắc Thanh Sương","Mật đạo Tín Tướng tự",},
{12,1776,3264,"Miên Tư Đạo","Mật đạo Tín Tướng tự",},
{24,1792,3232,"Tiếu Vọng Du","Hưởng Thủy động",},
{24,1896,3280,"Cao Nãi Khoát","Hưởng Thủy động",},
{24,1952,3376,"Mạnh Tử  Vũ ","Hưởng Thủy động",},
{24,2064,3216,"Đường Nghĩa Chi","Hưởng Thủy động",},
{42,1592,2928,"Lâu Vi Thiện","Thiên Tâm động",},
{42,1520,3152,"Lỗ Tranh Tranh","Thiên Tâm động",},
{42,1632,2992,"Sử Tiêu sơn ","Thiên Tâm động",},
{42,1704,3104,"Tây Môn Vô Giới","Thiên Tâm động",},
{66,1720,3232,"Giới Tình Chỉ ","sơn  động dưới đáy Động Đình Hồ",},
{66,1696,3312,"Lôi Huyễn Khách","sơn  động dưới đáy Động Đình Hồ",},
{66,1832,3232,"Diệp Ngũ Long","sơn  động dưới đáy Động Đình Hồ",},
{66,1656,3184,"Tiết Tiểu Bách","sơn  động dưới đáy Động Đình Hồ",},
{194,1720,3360,"Mậu Tuất Nhung","Ngọc Hoa động",},
{194,1768,3200,"Dương Diễm Quân","Ngọc Hoa động",},
{194,1536,3104,"Du Tiêu Cường","Ngọc Hoa động",},
{194,1480,3456,"Cô Dự  Tẩu","Ngọc Hoa động",},

}
tab_lv6xmap = {
{164,1784,3120,"Uông  Thệ Thủy","tầng 1 Thiên Tầm tháp",},
{164,1776,2928,"Yến Lưu  Sanh","tầng 1 Thiên Tầm tháp",},
{164,1720,3072,"Tang Thương Hải","tầng 1 Thiên Tầm tháp",},
{164,1568,3040,"Bồ Thập Tam ","tầng 1 Thiên Tầm tháp",},
{117,1664,3008,"Hậu  Khất Kiếm","tầng  2 Tường Vân động",},
{117,1528,3104,"Hậu Yến Tân","tầng  2 Tường Vân động",},
{117,1656,3136,"Thiệu Thất Sát","tầng  2 Tường Vân động",},
{117,1680,3248,"Du Vạn Lý ","tầng  2 Tường Vân động",},
{56,1464,3440,"Cừu Duẫn Sam","ở Hoành sơn  phái",},
{56,1536,3376,"Thượng Quan Chất","ở Hoành sơn  phái",},
{56,1504,3232,"Tái Viễn Bạc","ở Hoành sơn  phái",},
{56,1624,3152,"Tưởng Huyền Viễn","ở Hoành sơn  phái",},
{148,1536,3296,"Khuất Lộc Vinh","tầng 4 Tuyết Báo động",},
{148,1560,3280,"Lô Quán Bắc ","tầng 4 Tuyết Báo động",},
{148,1560,3312,"Giải Qui Nam ","tầng 4 Tuyết Báo động",},
{148,1624,3200,"Tùng Vô ảnh","tầng 4 Tuyết Báo động",},
{196,1528,3040,"Tiễn Thê Thanh ","Dương Giác động",},
{196,1648,2944,"Bạch Thương Nham","Dương Giác động",},
{196,1768,3184,"Biện Lưu Thiện"," Dương Giác động",},
{196,1656,3344,"Thái Tinh Thần","Dương Giác động",},

}
tab_lv7xmap = {
{123,1600,3200,"Hạng Lệnh Ti","Lão Hổ động",},
{123,1704,3248,"Tào Nhân  Phủ ","Lão Hổ động",},
{123,1576,3360,"Trình Phúc Ba","Lão Hổ động",},
{123,1552,3296,"Đặng An Khuê ","Lão Hổ động",},
{94,1664,3120,"ứng  Tiêu Phong","Linh Cốc động",},
{94,1752,3168,"Thương Triều Sương","Linh Cốc động",},
{94,1584,3248,"Phùng Song Dực","Linh Cốc động",},
{94,1608,3040,"Phó Khâu Tu","Linh Cốc động",},
{319,1656,3296,"Lạc Long Hiền","trên Lâm Du Quan",},
{319,1856,3264,"Cổ Thanh Dương","trên Lâm Du Quan",},
{319,1928,3632,"Quan Thiên Vấn","trên Lâm Du Quan",},
{319,1808,3408,"Hạ Thiếu Hùng","trên Lâm Du Quan",},
{72,1624,3120,"Tô Cổ Ngâm","Đại Tù động",},
{72,1800,3200,"Hồ Nhất Lang","Đại Tù động",},
{72,1584,3232,"Hoàng Vạn Kiếp","Đại Tù động",},
{72,1560,2976,"Giang Trầm Nhạn ","Đại Tù động",},
{76,1648,3136,"Cảnh Dung Phục","Sơn Bảo động",},
{76,1584,3152,"Khương Tự Dao","Sơn Bảo động",},
{76,1832,3056,"Khổng Dong Nhân","Sơn Bảo động",},
{76,1608,3024,"Lăng Tận Trung","Sơn Bảo động",},

}
tab_lv8xmap = {
{201,1768,3200,"Diệp ức Anh","Băng Hà động",},
{201,1648,3184,"Lạc Nhĩ Kim","Băng Hà động",},
{201,1696,3312,"Mạc Nam Trúc","Băng Hà động",},
{201,1832,3360,"Tần Tử Du","Băng Hà động",},
{10,1744,2992,"Cô Vô Thường","Nhạn Thạch động",},
{10,1848,3216,"Liễu Tứ Gia","Nhạn Thạch động",},
{10,1752,3216,"Thi Đại Thiếu","Nhạn Thạch động",},
{10,1672,3136,"Tôn Văn Bưu ","Nhạn Thạch động",},
{202,1544,2832,"Đồng Bất Phục","Phù Dung động",},
{202,1712,2912,"Đường Bác Văn","Phù Dung động",},
{202,1608,3136,"Đào Đảo Chủ ","Phù Dung động",},
{202,1512,2656,"Điền Vô Đạo","Phù Dung động",},
{181,1592,3104,"Viên Niệm Tịch","Lưỡng Thủy động",},
{181,1624,2960,"Trịnh Trác Quần","Lưỡng Thủy động",},
{181,1696,3024,"Chương Nguyên Sùng","Lưỡng Thủy động",},
{181,1688,3216,"Tạ Trọng Hậu","Lưỡng Thủy động",},
{143,1536,3152,"Vu Cửu  Đồ","tầng 3 Dược Vương động",},
{143,1528,3248,"Viên Thiên Thọ ","tầng 3 Dược Vương động",},
{143,1640,3120,"Nhạc Thượng Côn","tầng 3 Dược Vương động",},
{143,1632,3248,"Chiêm Phúc Vân","tầng 3 Dược Vương động",},

}
tab_lv9xmap = {
{93,1640,3264,"Giả Giới Nhân","Tiến Cúc động",},
{93,1640,3056,"Trịnh Cửu Nhật","Tiến Cúc động",},
{93,1736,3200,"Chu Sở Bá ","Tiến Cúc động",},
{93,1608,3152,"Trang Minh Trung","Tiến Cúc động",},
{225,1584,3312,"Cam Chính Cô ","Sa Mạc sơn  động",},
{225,1271,3244,"Vũ Nhất Thế ","Sa Mạc sơn  động",},
{225,1448,3376,"Dương Phong  Dật","Sa Mạc sơn  động",},
{225,1424,3104,"Hà Sinh Vong","Sa Mạc sơn  động",},
{75,1704,3184,"Tăng Chỉ óan","Khoả Lang động",},
{75,1752,3120,"Vệ Biên Thành","Khoả Lang động",},
{75,1824,3184,"Cố Thủ Đằng","Khoả Lang động",},
{75,1632,3152,"Gia Cát Kinh Hồng","Khoả Lang động",},
{321,1248,2992,"Phan Ngạt Nhạn","ở Trường Bạch nam",},
{321,1480,2736,"Liên Hình Thái","ở Trường Bạch nam",},
{321,1288,2608,"Bào Triệt sơn ","ở Trường Bạch nam",},
{321,1112,2560,"Vạn Hồ Tinh","ở Trường Bạch nam",},
{340,1216,2736,"Trử Thiên Mẫn","ở Mạc Cao Quật",},
{340,1720,2752,"Đoạn Lăng Nguyệt","ở Mạc Cao Quật",},
{340,1272,2736,"Tả  Dật Minh","ở Mạc Cao Quật",},
{340,1928,2752,"Nhậm Thương Khung","ở Mạc Cao Quật",},

}
--Boss Sát thủ 2x
function gopos_2x(ns, ne)
	if (not ns) then
		ns_1 = 1;
		ne_1 = 7;
	else
		ns_1 = ns;
		ne_1 = ne;
	end
	
	if (ne_1 - ns_1 > 6) then
		ne_1 = ns_1 + 6;
	end
	
	local n_count = getn(tab_lv2xmap);
	
	local tab_Content = {};
	for i = ns_1, ne_1 do
		tinsert(tab_Content, tab_lv2xmap[i][4].."/#gopos_2xdi("..i..")");
	end
	
	if (ns_1 ~= 1) then
		tinsert(tab_Content, "Trang trước/#gopos_2x(1,"..(ns_1-1)..")");
	end
	
	if (ne_1 < n_count) then
		tinsert(tab_Content, "Trang kế/#gopos_2x("..(ne_1+1)..","..n_count..")");
	end
	
	tinsert(tab_Content, "Rời khỏi./no");
	Say("Hãy chọn tên Boss ngươi muốn tiêu diệt, ta sẽ đưa ngươi đến chổ hắn.", getn(tab_Content), tab_Content);
end


function gopos_2xdi(nIdx)
	NewWorld(tab_lv2xmap[nIdx][1], tab_lv2xmap[nIdx][2], tab_lv2xmap[nIdx][3])
	Say("Hãy tiêu diệt tên: <color=Yellow>"..tab_lv2xmap[nIdx][4].."<color> cho ta!");
	SetFightState(1);
	Msg2Player("Hãy ngồi yên, chúng ta đi đến <color=Green>"..tab_lv2xmap[nIdx][5].."<color> để tiêu diệt <color=Yellow>"..tab_lv2xmap[nIdx][4].."<color> nào!");
end
--Boss Sát thủ 3x
function gopos_3x(ns, ne)
	if (not ns) then
		ns_1 = 1;
		ne_1 = 7;
	else
		ns_1 = ns;
		ne_1 = ne;
	end
	
	if (ne_1 - ns_1 > 6) then
		ne_1 = ns_1 + 6;
	end
	
	local n_count = getn(tab_lv3xmap);
	
	local tab_Content = {};
	for i = ns_1, ne_1 do
		tinsert(tab_Content, tab_lv3xmap[i][4].."/#gopos_3xdi("..i..")");
	end
	
	if (ns_1 ~= 1) then
		tinsert(tab_Content, "Trang trước/#gopos_3x(1,"..(ns_1-1)..")");
	end
	
	if (ne_1 < n_count) then
		tinsert(tab_Content, "Trang kế/#gopos_3x("..(ne_1+1)..","..n_count..")");
	end
	
	tinsert(tab_Content, "Rời khỏi./no");
	Say("Hãy chọn tên Boss ngươi muốn tiêu diệt, ta sẽ đưa ngươi đến chổ hắn.", getn(tab_Content), tab_Content);
end


function gopos_3xdi(nIdx)
	NewWorld(tab_lv3xmap[nIdx][1], tab_lv3xmap[nIdx][2], tab_lv3xmap[nIdx][3])
	Say("Hãy tiêu diệt tên: <color=Yellow>"..tab_lv3xmap[nIdx][4].."<color> cho ta!");
	SetFightState(1);
	Msg2Player("Hãy ngồi yên, chúng ta đi đến <color=Green>"..tab_lv3xmap[nIdx][5].."<color> để tiêu diệt <color=Yellow>"..tab_lv3xmap[nIdx][4].."<color> nào!");
end
--Boss Sát thủ 4x
function gopos_4x(ns, ne)
	if (not ns) then
		ns_1 = 1;
		ne_1 = 7;
	else
		ns_1 = ns;
		ne_1 = ne;
	end
	
	if (ne_1 - ns_1 > 6) then
		ne_1 = ns_1 + 6;
	end
	
	local n_count = getn(tab_lv4xmap);
	
	local tab_Content = {};
	for i = ns_1, ne_1 do
		tinsert(tab_Content, tab_lv4xmap[i][4].."/#gopos_4xdi("..i..")");
	end
	
	if (ns_1 ~= 1) then
		tinsert(tab_Content, "Trang trước/#gopos_4x(1,"..(ns_1-1)..")");
	end
	
	if (ne_1 < n_count) then
		tinsert(tab_Content, "Trang kế/#gopos_4x("..(ne_1+1)..","..n_count..")");
	end
	
	tinsert(tab_Content, "Rời khỏi./no");
	Say("Hãy chọn tên Boss ngươi muốn tiêu diệt, ta sẽ đưa ngươi đến chổ hắn.", getn(tab_Content), tab_Content);
end


function gopos_4xdi(nIdx)
	NewWorld(tab_lv4xmap[nIdx][1], tab_lv4xmap[nIdx][2], tab_lv4xmap[nIdx][3])
	Say("Hãy tiêu diệt tên: <color=Yellow>"..tab_lv4xmap[nIdx][4].."<color> cho ta!");
	SetFightState(1);
	Msg2Player("Hãy ngồi yên, chúng ta đi đến <color=Green>"..tab_lv4xmap[nIdx][5].."<color> để tiêu diệt <color=Yellow>"..tab_lv4xmap[nIdx][4].."<color> nào!");
end
--Boss Sát thủ 5x
function gopos_5x(ns, ne)
	if (not ns) then
		ns_1 = 1;
		ne_1 = 7;
	else
		ns_1 = ns;
		ne_1 = ne;
	end
	
	if (ne_1 - ns_1 > 6) then
		ne_1 = ns_1 + 6;
	end
	
	local n_count = getn(tab_lv5xmap);
	
	local tab_Content = {};
	for i = ns_1, ne_1 do
		tinsert(tab_Content, tab_lv5xmap[i][4].."/#gopos_5xdi("..i..")");
	end
	
	if (ns_1 ~= 1) then
		tinsert(tab_Content, "Trang trước/#gopos_5x(1,"..(ns_1-1)..")");
	end
	
	if (ne_1 < n_count) then
		tinsert(tab_Content, "Trang kế/#gopos_5x("..(ne_1+1)..","..n_count..")");
	end
	
	tinsert(tab_Content, "Rời khỏi./no");
	Say("Hãy chọn tên Boss ngươi muốn tiêu diệt, ta sẽ đưa ngươi đến chổ hắn.", getn(tab_Content), tab_Content);
end


function gopos_5xdi(nIdx)
	NewWorld(tab_lv5xmap[nIdx][1], tab_lv5xmap[nIdx][2], tab_lv5xmap[nIdx][3])
	Say("Hãy tiêu diệt tên: <color=Yellow>"..tab_lv5xmap[nIdx][4].."<color> cho ta!");
	SetFightState(1);
	Msg2Player("Hãy ngồi yên, chúng ta đi đến <color=Green>"..tab_lv5xmap[nIdx][5].."<color> để tiêu diệt <color=Yellow>"..tab_lv5xmap[nIdx][4].."<color> nào!");
end
-- 6x
function gopos_6x(ns, ne)
	if (not ns) then
		ns_1 = 1;
		ne_1 = 7;
	else
		ns_1 = ns;
		ne_1 = ne;
	end
	
	if (ne_1 - ns_1 > 6) then
		ne_1 = ns_1 + 6;
	end
	
	local n_count = getn(tab_lv6xmap);
	
	local tab_Content = {};
	for i = ns_1, ne_1 do
		tinsert(tab_Content, tab_lv6xmap[i][4].."/#gopos_6xdi("..i..")");
	end
	
	if (ns_1 ~= 1) then
		tinsert(tab_Content, "Trang trước/#gopos_6x(1,"..(ns_1-1)..")");
	end
	
	if (ne_1 < n_count) then
		tinsert(tab_Content, "Trang kế/#gopos_6x("..(ne_1+1)..","..n_count..")");
	end
	
	tinsert(tab_Content, "Rời khỏi./no");
	Say("Hãy chọn tên Boss ngươi muốn tiêu diệt, ta sẽ đưa ngươi đến chổ hắn.", getn(tab_Content), tab_Content);
end


function gopos_6xdi(nIdx)
	NewWorld(tab_lv6xmap[nIdx][1], tab_lv6xmap[nIdx][2], tab_lv6xmap[nIdx][3])
	Say("Hãy tiêu diệt tên: <color=Yellow>"..tab_lv6xmap[nIdx][4].."<color> cho ta!");
	SetFightState(1);
	Msg2Player("Hãy ngồi yên, chúng ta đi đến <color=Green>"..tab_lv6xmap[nIdx][5].."<color> để tiêu diệt <color=Yellow>"..tab_lv6xmap[nIdx][4].."<color> nào!");
end
--7x
function gopos_7x(ns, ne)
	if (not ns) then
		ns_1 = 1;
		ne_1 = 7;
	else
		ns_1 = ns;
		ne_1 = ne;
	end
	
	if (ne_1 - ns_1 > 6) then
		ne_1 = ns_1 + 6;
	end
	
	local n_count = getn(tab_lv7xmap);
	
	local tab_Content = {};
	for i = ns_1, ne_1 do
		tinsert(tab_Content, tab_lv7xmap[i][4].."/#gopos_7xdi("..i..")");
	end
	
	if (ns_1 ~= 1) then
		tinsert(tab_Content, "Trang trước/#gopos_7x(1,"..(ns_1-1)..")");
	end
	
	if (ne_1 < n_count) then
		tinsert(tab_Content, "Trang kế/#gopos_7x("..(ne_1+1)..","..n_count..")");
	end
	
	tinsert(tab_Content, "Rời khỏi./no");
	Say("Hãy chọn tên Boss ngươi muốn tiêu diệt, ta sẽ đưa ngươi đến chổ hắn.", getn(tab_Content), tab_Content);
end


function gopos_7xdi(nIdx)
	NewWorld(tab_lv7xmap[nIdx][1], tab_lv7xmap[nIdx][2], tab_lv7xmap[nIdx][3])
	Say("Hãy tiêu diệt tên: <color=Yellow>"..tab_lv7xmap[nIdx][4].."<color> cho ta!");
	SetFightState(1);
	Msg2Player("Hãy ngồi yên, chúng ta đi đến <color=Green>"..tab_lv7xmap[nIdx][5].."<color> để tiêu diệt <color=Yellow>"..tab_lv7xmap[nIdx][4].."<color> nào!");
end
--8x
function gopos_8x(ns, ne)
	if (not ns) then
		ns_1 = 1;
		ne_1 = 7;
	else
		ns_1 = ns;
		ne_1 = ne;
	end
	
	if (ne_1 - ns_1 > 6) then
		ne_1 = ns_1 + 6;
	end
	
	local n_count = getn(tab_lv8xmap);
	
	local tab_Content = {};
	for i = ns_1, ne_1 do
		tinsert(tab_Content, tab_lv8xmap[i][4].."/#gopos_8xdi("..i..")");
	end
	
	if (ns_1 ~= 1) then
		tinsert(tab_Content, "Trang trước/#gopos_8x(1,"..(ns_1-1)..")");
	end
	
	if (ne_1 < n_count) then
		tinsert(tab_Content, "Trang kế/#gopos_8x("..(ne_1+1)..","..n_count..")");
	end
	
	tinsert(tab_Content, "Rời khỏi./no");
	Say("Hãy chọn tên Boss ngươi muốn tiêu diệt, ta sẽ đưa ngươi đến chổ hắn.", getn(tab_Content), tab_Content);
end


function gopos_8xdi(nIdx)
	NewWorld(tab_lv8xmap[nIdx][1], tab_lv8xmap[nIdx][2], tab_lv8xmap[nIdx][3])
	Say("Hãy tiêu diệt tên: <color=Yellow>"..tab_lv8xmap[nIdx][4].."<color> cho ta!");
	SetFightState(1);
	Msg2Player("Hãy ngồi yên, chúng ta đi đến <color=Green>"..tab_lv8xmap[nIdx][5].."<color> để tiêu diệt <color=Yellow>"..tab_lv8xmap[nIdx][4].."<color> nào!");
end
--9x
function gopos_9x(ns, ne)
	if (not ns) then
		ns_1 = 1;
		ne_1 = 7;
	else
		ns_1 = ns;
		ne_1 = ne;
	end
	
	if (ne_1 - ns_1 > 6) then
		ne_1 = ns_1 + 6;
	end
	
	local n_count = getn(tab_lv9xmap);
	
	local tab_Content = {};
	for i = ns_1, ne_1 do
		tinsert(tab_Content, tab_lv9xmap[i][4].."/#gopos_9xdi("..i..")");
	end
	
	if (ns_1 ~= 1) then
		tinsert(tab_Content, "Trang trước/#gopos_9x(1,"..(ns_1-1)..")");
	end
	
	if (ne_1 < n_count) then
		tinsert(tab_Content, "Trang kế/#gopos_9x("..(ne_1+1)..","..n_count..")");
	end
	
	tinsert(tab_Content, "Rời khỏi./no");
	Say("Hãy chọn tên Boss ngươi muốn tiêu diệt, ta sẽ đưa ngươi đến chổ hắn.", getn(tab_Content), tab_Content);
end


function gopos_9xdi(nIdx)
	NewWorld(tab_lv9xmap[nIdx][1], tab_lv9xmap[nIdx][2], tab_lv9xmap[nIdx][3])
	Say("Hãy tiêu diệt tên: <color=Yellow>"..tab_lv9xmap[nIdx][4].."<color> cho ta!");
	SetFightState(1);
	Msg2Player("Hãy ngồi yên, chúng ta đi đến <color=Green>"..tab_lv9xmap[nIdx][5].."<color> để tiêu diệt <color=Yellow>"..tab_lv9xmap[nIdx][4].."<color> nào!");
end