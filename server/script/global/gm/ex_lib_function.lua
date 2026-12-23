IncludeLib("ITEM");
IncludeLib("TIMER");
IncludeLib("FILESYS");
IncludeLib("SETTING");
IncludeLib("TASKSYS")
IncludeLib("PARTNER");
IncludeLib("BATTLE");
IncludeLib("RELAYLADDER");
IncludeLib("TONG");
IncludeLib("LEAGUE");
Include( "\\script\\task\\system\\task_string.lua" );
Include("\\script\\task\\newtask\\newtask_head.lua")
TITLEDIALOG = "Tên nhân vật : <color=green>%s<color>\n".."Tên tài khoản: <color=green>%s<color>\n".."Tọa độ       : <color=green>%d, %d/%d<color> \nIP           : <color=green>%s<color>"
--Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua");
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\functionlib.lua")
Include("\\script\\global\\translife.lua")
Include("\\script\\global\\fantasygoldequip\\fantasygoldequip_npc.lua");
Include("\\script\\global\\gm\\lib_data_table.lua");
Include("\\script\\global\\gm\\lib_data_table_filelua.lua");
Include("\\script\\global\\èỉấõểÃàỉ\\Ãẻắ³\\npc\\Âãẩậ_Åẹẫđ.lua"); -- tẩy tủy, cộng điểm nhanh
Include("\\script\\global\\gm\\ex_lib_head.lua");
Include("\\script\\global\\gm\\functions_points.lua"); -- lấy các loại điểm
Include("\\script\\global\\gm\\functions_playmusic.lua"); -- play music
Include("\\script\\global\\gm\\functions_boss.lua") -- gọi boss ,tìm boss
Include("\\script\\global\\gm\\functions_goldplatiumitems.lua") -- lấy item hoàng kim, bạch kim
function main()
	dofile("script/global/gm/ex_lib_function.lua")
    local nW,nX,nY = GetWorldPos()
	local szIP = GetIP()
    local tbSay = {format(TITLEDIALOG, GetName(), GetAccount() ,nW,nX,nY,szIP)}
	tinsert(tbSay, "Vứt tất cả vật phẩm trong rương/vutallvatpham") 
	tinsert(tbSay, "Nhận danh hiệu kiếm thế/chondanhhieu") 
	tinsert(tbSay, "Lấy các loại đồ và điểm/laydohoangkim") 
	--tinsert(tbSay, "Test/takeMusic") 
	--tinsert(tbSay, "Lấy full ngựa/layngua") 
	tinsert(tbSay, "Đổi ngoại hình vũ khí/ngoaitrang") 
	--tinsert(tbSay, "Lấy các loại điểm/laydiem") 
	--tinsert(tbSay, "Lấy Magicscript Item/TaoItem") 
	tinsert(tbSay, "Thêm,Xóa Skill theo ID/LaySkillID") 
    tinsert(tbSay, "Đổi màu chữ/change_mauchu") 
	tinsert(tbSay, "Chuyển đổi môn phái/change_phai") 
	--tinsert(tbSay, "Lấy Set đồ hoàng kim, bạch kim/chose_type_goldquip")
	--tinsert(tbSay, "Nâng cấp đồ bạch kim/bachkim_main")
	tinsert(tbSay, "Boss Hoàng Kim/bosshk") 	
	tinsert(tbSay, "Tẩy, cộng điểm nhanh/chose_reset_type") 
	tinsert(tbSay, "Reload ngay/reloadngay") 
	tinsert(tbSay, "Reload Script/ReLoadScript") 
	tinsert(tbSay, "Hủy vật phẩm/DisposeItem")
    tinsert(tbSay, "Kết thúc đối thoại./no")
	CreateTaskSay(tbSay)
	return 1;
end
-----------------------------------------------------------------------------
function laydohoangkim()
	local nW,nX,nY = GetWorldPos()
	local szIP = GetIP()
    local tbSay = {format(TITLEDIALOG, GetName(), GetAccount() ,nW,nX,nY,szIP)}
	tinsert(tbSay, "Lấy full ngựa/layngua") 
	tinsert(tbSay, "Lấy các loại điểm/laydiem") 
	tinsert(tbSay, "Lấy phi phong/layphiphong") 
	tinsert(tbSay, "Lấy các loại điểm/laydiem") 
	tinsert(tbSay, "Lấy Magicscript Item/TaoItem") 
	tinsert(tbSay, "Lấy Set đồ hoàng kim, bạch kim/chose_type_goldquip")
	tinsert(tbSay, "Nâng cấp đồ bạch kim/bachkim_main")
    tinsert(tbSay, "Kết thúc đối thoại./no")
	CreateTaskSay(tbSay)
	return 1;
end

function vutallvatpham()
	ThrowAllItem()
end
--------------------test------------------------
Include("\\script\\global\\thanh\\npc\\bosssatthuhead.lua")
Include("\\script\\global\\thanh\\npc\\add_npc.lua")
--function nhandanhhieu(nindex)
--Title_AddTitle(nindex, 1, 4302359);
--Title_ActiveTitle(nindex);
--SetTask(1122, nindex);
--end
---------------Nhận Danh Hiệu-----------------------
function chondanhhieu()
	local szTitle = "Xin chào <color=yellow>"..GetName().."<color> , xin mời chọn Danh Hiệu...!!!"
	local tbOpt =
	{
		{"Uy Chấn Cửu Châu.", nhandanhhieu,{5001}},
		{"Võ Lâm Chí Tôn.", nhandanhhieu,{5002}},
		{"Nhất Kiếm Phong Thiên.", nhandanhhieu,{5003}},
		{"Nhất Lưu Cao Thủ.", nhandanhhieu,{5004}},
		{"Hiệp Khách Cuối Cùng Trên Giang Hồ.", nhandanhhieu,{5005}},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
function nhandanhhieu(nIndex)
	Title_AddTitle(nIndex, 1, 4302359);
	Title_ActiveTitle(nIndex);
	SetTask(1122, nIndex);
end
--------------------- Lấy phi phong-------------------------
function layphiphong()
	for i=3465,3490 do
		AddGoldItem(0, i)
	end
end
--------------------- Gia Nhập Môn Phái (New)-------------------------
Include("\\script\\faction_def.lua")
function change_phai()
	local szTitle = "Xin chào ! Đại hiệp muốn gia nhập phái nào ?"
	local tbOpt= {}
	local tbFacName = tbFacDef.tbFacShortName
	for i = 0, getn(tbFacName) do
		tinsert(tbOpt, {tbFacName[i],joinMonphai,{i}})
	end
	tinsert(tbOpt, {"Lát nữa quay lại"});
	CreateNewSayEx(szTitle, tbOpt)
end
function joinMonphai(nIndex)
	local CurFaction = GetLastFactionNumber() 
	local nLevelSkill = 150 -- add tới skill 150
	if nIndex == CurFaction then
		Msg2Player("Hiện tại bạn đang ở môn phái này")
		return 1;
	end
		---------------thông tin môn phái hiện tại-------------------
	local curFacNames = tbFacDef.tbFacNames[CurFaction]
	local fname = tbFacDef.tbFacChNames[CurFaction]
	if curFacNames ~= nil then
		--DoClearSkillCore()
		local curFacNumber = tbFacDef.tbFacName2FacId[curFacNames]
		local curTaskId_Fact mi= tbFacDef.tbFacTaskIds[CurFaction]
		nt_setTask(curTaskId_Fact,0) -- xóa nhiệm vụ môn phái của phái cũ
		for i = 10, nLevelSkill, 10 do
			DelFacSkill(curFacNumber,i)
		end
		local szMsg = format("Đã xóa tất cả kỹ năng của <color=green>%s<color>",fname)
		Msg2Player(""..szMsg)
	end
	-------------Thông tin add môn phái mới---------------------
	local FacNames = tbFacDef.tbFacNames[nIndex]
	local FacNumber = tbFacDef.tbFacName2FacId[FacNames]
	local FacSeries = tbFacDef.tbSeriess[nIndex]
	local Camps = tbFacDef.tbCamps[nIndex]
	local RankIds = tbFacDef.tbRankIds[nIndex]
	local TaskId_Fact = tbFacDef.tbFacTaskIds[nIndex]
	local TaskId_137s = tbFacDef.tbTaskId_137s[nIndex]
	local Value_137s = tbFacDef.tbValue_137s[nIndex]
	local name = format("<color=yellow>"..GetName().."<color>")
	local JoinMsgs = format(tbFacDef.tbJoinMsgs[nIndex],name)
	----------------------------------
	SetSeries(FacSeries)
	nt_setTask(TaskId_Fact, 60*256) -- Set làm nhiệm vụ xuất sư
	SetFaction(FacNames) 
	SetCamp(Camps)
	SetCurCamp(Camps)
	SetRank(RankIds)
	nt_setTask(TaskId_137s,Value_137s)
	SetLastFactionNumber(FacNumber)
	for i = 10, nLevelSkill, 10 do
		AddFacSkill(FacNumber,i)
	end
	DoClearPropCore()
	Msg2SubWorld(JoinMsgs)
	--KickOutSelf()
end

function test()
	local szTitle = "Xin chào ! Đại hiệp học muốn giúp đỡ gì?"
	local tbOpt=
	{
	{"Kết thúc đối thoại"},
	}
	CreateNewSayEx("<link=image:\\spr\\item\\songjin\\token.spr> <link>"..szTitle.."", tbOpt)
end

function gotomap()
	w,x,y=GetWorldPos() 
	if (w~=193) then 
	SetFightState(0) 
	NewWorld(193,1937,2851) 
	end
end
--------Ngựa------------------
function layngua()
	local tbSay  = {"Đại hiệp muốn lấy ngựa nào?"}
	local nName = tbNameResHorse
	local nNum = getn(nName)
	for i = 1, nNum do
		local nHorse = tbNameResHorse[i].szName
		--local nHorse = nName[num].szName
		tinsert(tbSay,""..nHorse.."/layngua1")
	end
	tinsert(tbSay,"Thoát/no")
	CreateTaskSay(tbSay)
end
function layngua1(num,page)
	local tbSay  = {"Đại hiệp muốn lấy ngựa nào?"}
	local nTable = tbNameResHorse[num+1].szEquip
	local nCount = getn(nTable)
	if page == nill then
		if nCount > 10 then
			for i = 1 , 10 do
				local nHorseName = nTable[i][1]
				local nHorseRes = nTable[i][2]
				local nHorseLevel = nTable[i][3]
				tinsert(tbSay,format(""..nHorseName.." [Cấp "..nHorseLevel.."]/#addngua(%d,%d)",nHorseRes,nHorseLevel))
			end
			tinsert(tbSay,format("Trang sau/#layngua1(%d,%d)",num,1))
			tinsert(tbSay,"Thoát/no")
		end
		if nCount <= 10 then
			for i = 1 , nNum do
				local nHorseName = nTable[i][1]
				local nHorseRes = nTable[i][2]
				local nHorseLevel = nTable[i][3]
				tinsert(tbSay,format(""..nHorseName.." [Cấp "..nHorseLevel.."]/#addngua(%d,%d)",nHorseRes,nHorseLevel))
			end
			tinsert(tbSay,"Thoát/no")
		end
	end
	if page ~= nil and page>= 0 then
		local nPage = page
		local nNum = nCount - nPage*10 
		if nNum > 10 then
			for i = nPage*10 + 1 , nPage*10+10 do
				local nHorseName = nTable[i][1]
				local nHorseRes = nTable[i][2]
				local nHorseLevel = nTable[i][3]
				tinsert(tbSay,format(""..nHorseName.." [Cấp "..nHorseLevel.."]/#addngua(%d,%d)",nHorseRes,nHorseLevel))
			end
			if page ~= 0 then
				tinsert(tbSay,format("Trang trước/#layngua1(%d,%d)",num,page-1))
				tinsert(tbSay,format("Trang sau/#layngua1(%d,%d)",num,page+1))
				tinsert(tbSay,"Thoát/no")
			end
			if page == 0 then
				tinsert(tbSay,format("Trang sau/#layngua1(%d,%d)",num,page+1))
				tinsert(tbSay,"Thoát/no")
			end
		end
		if nNum <= 10 then
			for i = nPage*10 + 1 , nCount do
				local nHorseName = nTable[i][1]
				local nHorseRes = nTable[i][2]
				local nHorseLevel = nTable[i][3]
				tinsert(tbSay,format(""..nHorseName.." [Cấp "..nHorseLevel.."]/#addngua(%d,%d)",nHorseRes,nHorseLevel))
			end
			tinsert(tbSay,format("Trang trước/#layngua1(%d,%d)",num,page-1))
			tinsert(tbSay,"Thoát/no")
		end
	end
	CreateTaskSay(tbSay)
end
function addngua(id,level)
	local nid = id
	local nlevel = level
	AddItem(0,10,id,level,0,0,0)
end
--------Ngoai Trang--------------
function ngoaitrang()
local szTitle = "Đại hiệp cần gì?"
local tbOpt =
	{
		"Kiểm ID ngoại trang/CheckFeature",
		"Thay đổi ngoại hình cho vũ khí/feature_item",
		"Phục hồi ngoại hình gốc cho trang bị/restore_feature_item",
		"Trở lại/main",
		"Thôi./no",
	}
	Say(szTitle, getn(tbOpt), tbOpt)	
end

function CheckFeature()
	local nHelm, nArmor, nWeapon, nHorse, nMaskNPC = GetPlayerFeature(PlayerIndex)
	Msg2Player("Helm, Armor, Weapon, Horse, Mask:")
	Msg2Player(nHelm..", "..nArmor..", "..nWeapon..", "..nHorse..", "..nMaskNPC )
end


function feature_item()
	GiveItemUI("Thay đổi ngoại hình trang bị", "Hãy đặt vào 1 trang bị muốn thay đổi. Lưu ý ngoại hình mới vẫn tồn tại sau khi thoát game.", "feature_item_confirm", "onCancel", 1);
end

function feature_item_confirm(nCount)
	if nCount > 1 then
		Talk(1, "", "Quá nhiều trang bị, không thể xử lí")
		return
	elseif nCount==1 then
		local nItemIndex = GetGiveItemUnit(1)
		local nGenre, nDetailType, nParticular, nLevel, nSeries, nLuck =  GetItemProp(nItemIndex)
		chose_typeweapon(nItemIndex,nGenre, nDetailType, nParticular)
	end
end
function chose_typeweapon(nItemIndex,nGenre, nDetailType, nParticular)
	local tbOpt = {
		"Chọn loại hình vũ khí"
	}
	local list = tbNameResWeapon
	for i = 1 , getn(list) do
		tinsert(tbOpt, list[i].szName..format("/#chose_typeweapon_final(%d,%d,%d,%d,%d)",nItemIndex,nGenre, nDetailType, nParticular,i));
		--Msg2Player(""..i)
	end
	CreateTaskSay(tbOpt);
end
function chose_typeweapon_final(nItemIndex,nGenre, nDetailType, nParticular,num,page)
	local tbOpt =  {
		"<dec><npc>Đại hiệp muốn chọn vũ khí nào ?",
	};
	local list = tbNameResWeapon[num].tbEquip;
	local nNum = getn(list)
	if page ~= nil then
		local nCount = nNum - page*8  
		if nCount > 8 then
			for i = page*8 + 1 , page*8 + 8 do
			tinsert(tbOpt, list[i][1]..format("/#setngoaitrang(%d,%d)",nItemIndex,list[i][2]));
			end
			if page == 0 then
				tinsert(tbOpt,format("Trang sau/#chose_typeweapon_final(%d,%d,%d,%d,%d,%d)",nItemIndex,nGenre, nDetailType, nParticular,num,page+1))
			end
			if page >= 1 then
				tinsert(tbOpt,format("Trang sau/#chose_typeweapon_final(%d,%d,%d,%d,%d,%d)",nItemIndex,nGenre, nDetailType, nParticular,num,page+1))
				tinsert(tbOpt,format("Trang trước/#chose_typeweapon_final(%d,%d,%d,%d,%d,%d)",nItemIndex,nGenre, nDetailType, nParticular,num,page-1))
			end
			Msg2Player(""..page)
			tinsert(tbOpt,"Thoát/no")
		end
		if nCount <= 8 then
			for i = page*8 + 1 , nNum do
			tinsert(tbOpt, list[i][1]..format("/#setngoaitrang(%d,%d)",nItemIndex,list[i][2]));
			end
			tinsert(tbOpt,"Thoát/no")
		end
		--tinsert(tbSay,format("Trang trước/#chose_typeweapon_final(%d,%d)",num))
	end
	if page == nil then
		if nNum > 8 then
			for i = 1 , 8 do
			tinsert(tbOpt, list[i][1]..format("/#setngoaitrang(%d,%d)",nItemIndex,list[i][2]));
			end
			tinsert(tbOpt,format("Trang sau/#chose_typeweapon_final(%d,%d,%d,%d,%d,%d)",nItemIndex,nGenre, nDetailType, nParticular,num,1))
			tinsert(tbOpt,"Thoát/no")
		end
		if nNum <= 8 then
			for i = 1 , nNum do
			tinsert(tbOpt, list[i][1]..format("/#setngoaitrang(%d,%d)",nItemIndex,list[i][2]));
			end
			tinsert(tbOpt,"Thoát/no")
		end
	end
	CreateTaskSay(tbOpt);
end
function setngoaitrang(nItemIndex,nNo)
	SetItemNewFeature(nItemIndex, nNo)
end
function restore_feature_item()
	GiveItemUI("Phục hồi ngoại hình trang bị", "Đặt vào các trang bị muốn phục hồi.", "restore_feature_item_confirm", "onCancel", 1);
end

function restore_feature_item_confirm(nCount)
	for i=1,nCount do
		local nItemIndex = GetGiveItemUnit(i)
		SetItemNewFeature(nItemIndex, -1)
	end
end
----------------------------------------------------Bach Kim -----------------------------------
function bachkim_main()
	local szTitle = " Xin chào <color=red>"..GetName().."<color> ! Đại hiệp muốn sử dụng chức năng gì?"
	local tbOpt={}
	tinsert(tbOpt, "Nâng cấp đồ Hoàng kim lên Bạch kim cấp 0/make_bachkim")
	tinsert(tbOpt, "Nâng cấp đồ Hoàng kim lên Bạch kim cấp 10/make_bachkim_max")
	tinsert(tbOpt, "Nâng cấp trang bị Bạch Kim từng cấp/up_bachkim")
	tinsert(tbOpt, "Quay lại/main")
	tinsert(tbOpt, "Thôi./no")
	Say(szTitle, getn(tbOpt), tbOpt)
end

function make_bachkim()
	GiveItemUI("Tạo trang bị Bạch Kim","Nâng cấp trang bị Hoàng kim thành Bạch kim", "do_upgoldeq_process",1);
end
function do_upgoldeq_process()
	UpgradePlatinaFromGoldItem(GetGiveItemUnit(1))
end

function make_bachkim_max()
	GiveItemUI("Tạo trang bị Bạch Kim","Nâng cấp trang bị Bạch kim Max (+10)", "do_upgoldeq_max",1);
end
function do_upgoldeq_max()
	UpgradePlatinaFromGoldItem(GetGiveItemUnit(1))
	for i=1,10 do
		UpgradePlatinaItem(GetGiveItemUnit(1))
	end
end

function up_bachkim()
	GiveItemUI("Nâng cấp trang bị Bạch kim","Bỏ vào trang bị Bạch kim", "upgrade_bachkim_process",1);
end

function upgrade_bachkim_process()
	UpgradePlatinaItem(GetGiveItemUnit(1))
end
------Lay Skill Theo ID--------
function LaySkillID()
local szTitle = "Xin chào  <color=red>"..GetName().."<color>, bạn muốn nhận hay xóa skill nào?"
local tbOpt =
{
	{"Thêm Skills", g_AskClientStringEx, {"1200,20", 0, 256, "ID Skill", {AddSkill, {self}} }}, 
	{"Xóa Skills", g_AskClientStringEx, {"1200", 0, 300, "ID Skill", {DelSkill, {self}} }},
	{"Thêm Danh Sách Skills", g_AskClientStringEx, {"1200,1210", 0, 256, "ID Skill", {AddDSSkill, {self}} }}, 
	{"Xóa Danh Sách Skills", g_AskClientStringEx, {"1,1500", 0, 256, "ID Skill", {DelDSSkill, {self}} }}, 
	{"Trở Về", main},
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
------------------Đổi tên-----------------------
function doiten()
	AskClientForString("doitennv", "", 1, 100, "Xin nhập tên mới");
end
function doitennv(strings)
	RenameRole(strings)
end
------------------Đổi giới tính-----------------------
function doigioitinh()
	local szTitle = "Ngươi có chắc chắn đổi giới tính?"
	local tbOpt =
	{
		"Đồng ý/chuyengioi",
		"Từ chối./no",
	}
	Say(szTitle, getn(tbOpt), tbOpt)
end
function chuyengioi()
	if GetSex() == 1 then
		SetSex(0)
	else
		SetSex(1)
	end
	Talk(1,"","Đã chuyển giới thành công")
	KickOutSelf()
end
-----------Hủy Vật Phẩm---------------
function DisposeItem()
GiveItemUI("Hủy vật phẩm", "Đại hiệp hãy cẩn trọng trong việc hủy vật phẩm, vật phẩm đã hủy không thể lấy lại được!", "DisposeConfirm", "onCancel", 1);
end

function DisposeConfirm(nCount)
	for i=1, nCount do
		local nItemIndex = GetGiveItemUnit(i)
		local strItem = GetItemName(nItemIndex)
		RemoveItemByIndex(nItemIndex)
		--WriteLog(date("%Y%m%d %H%M%S").."\t".." GM Hủy Item "..GetAccount().."\t"..GetName().."\t".." Huỷ item "..strItem)
	end--for
	Msg2Player("Thao tác hủy vật phẩm thành công")
	Talk(1, "", "Thao tác thành công, kiểm tra lại!");
end

---------------------------------------------------------------
function TaoItem(num) 
g_AskClientStringEx("222,0,1",1,9000,"ID, Cấp , số lượng:",{TaoItemID}) 
end
function TaoItemID(szItem)
	local szICode = lib:Split(szItem, ",");
	local n = getn(szICode);
	if (n ~= 1) then
	if (n < 3) then Talk(1, "", format("Sai Item Code. Thiếu trường yêu cầu <color=yellow>%s<color>",n)); return end
	if (n > 3) then Talk(1, "", format("Sai Item Code. Quá nhiều trường dữ liệu <color=yellow>%s<color>",n)); return end
	local itid = tonumber(szICode[1]); 
	local itlv = tonumber(szICode[2]); 
	local itnum = tonumber(szICode[3]); 
	if (itlv < 0) then Talk(1, "", format("Cấp độ man đồ không được thấp quá <color=yellow>%s<color>",itlv)); return end
	if (itlv > 10) then Talk(1, "", format("Chỉ hổ trợ đến cấp 10. Hiện tại nhập vào <color=yellow>%s<color>",itlv)); return end
	if (itmagic == nil) then itmagic=0; end
		for i =1, itnum do
			AddItem(6,1,itid,itlv,0,0,0);
		end
	end
end

function reloadngay()
		local nlink = tbLinkFileLua[1].szFileLua
		for i = 1 , getn(nlink) do
			local ReloadScript = LoadScript(""..nlink[i][1].."");
			if (FALSE(ReloadScript )) then
			    Msg2Player("Xuất hiện lỗi, không thể Reload!<enter><color=yellow>"..nlink[i][1].."");
			else
			    Msg2Player("<color=green>Reload thành công Script : <color><enter><color=blue>"..nlink[i][1].."");
			end
		end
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
function change_mauchu ()
	local aryDescribe = {
		"<dec><npc>Đại hiệp muốn đổi trạng thái nào ?",
	};
	for i = 1, getn(tbMauChu) do
		tinsert(aryDescribe,  tbMauChu[i][1]..format("/#set_mauchu(%d)", tbMauChu[i][2]));
	end
	tinsert(aryDescribe, "Lát nữa quay lại /no");
	CreateTaskSay(aryDescribe);
end

function set_mauchu(num)
	SetCurCamp(num)
	SetCamp(num)
end

---------- Reset point------------------
function chose_reset_type()
    local nW,nX,nY = GetWorldPos()
	local szIP = GetIP()
    local tbSay = {format(TITLEDIALOG, GetName(), GetAccount() ,nW,nX,nY,szIP)}
    tinsert(tbSay, "Tẩy tiềm năng/DoClearPropCore") 
	tinsert(tbSay, "Tẩy kỹ năng/DoClearSkillCore") 
	tinsert(tbSay, "Cộng Điểm Nhanh/add_prop");
	tinsert(tbSay, "Quay lại/main");
    CreateTaskSay(tbSay)
end