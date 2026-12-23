IL("TITLE");
IncludeLib("ITEM");
IncludeLib("TIMER");
IncludeLib("FILESYS");
IncludeLib("SETTING");
Include("\\script\\gm_tool\\dispose_item.lua");
Include("\\script\\activitysys\\npcdailog.lua");
Include("\\script\\lib\\remoteexc.lua")
Include("\\script\\lib\\common.lua");
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\global\\pgaming\\testserver.lua")
Include("\\script\\global\\general\\thunghiem\\main.lua")
Include("\\script\\gm_tool\\dispose_item.lua");
Include("\\script\\global\\titlefuncs.lua")
Include("\\script\\dailogsys\\dailogsay.lua");
Include("\\script\\global\\systemconfig.lua");
Include("\\script\\dailogsys\\dailogsay.lua");
Include("\\script\\global\\general\\nguyenlieuevent12thang.lua")
Include("\\script\\global\\pgaming\\trangbixanh\\tuychontrangbixanh.lua")
Include("\\script\\global\\gm\\gm_lib.lua");
Include("\\script\\global\\gm\\gm_help.lua");
Include("\\script\\global\\gm\\gm_script.lua");
-- Trước khi sử dụng được chức năng GM, người chơi phải nhập mật khẩu
function GMPassword()
	local nResult, nIdx = CheckGameMaster()
	if (nResult == 0) then
		Talk(1, "", "Bạn không phải là <color=red>GM<color>, không thể sử dụng vật phẩm này");
	return 0 end

	local szName = GetName();
	local szAccount = GetAccount();
	local nIsLogin = GetTaskTemp(TASKTEMP_LOGIN_LBGM);
	if (nIsLogin == 1) then
		DialogMain();
	return 1 end
	
	g_AskClientStringEx("", 1, 50, "Nhập mật khẩu:", {EnterGMPassword, { nIdx, szAccount, szName}})
end

function EnterGMPassword(nIdx, szAccount, szName, szPassword)
	if (TAB_LIST_GAMEMASTER[nIdx]["Password"] ~= szPassword) then
		Talk(1, "", "Mật khẩu không đúng, vui lòng kiểm tra lại!");
	return 0 end
	DialogMain();
	SetTaskTemp(TASKTEMP_LOGIN_LBGM, 1)
	Msg2Player("Bạn đã nhập mật khẩu đúng, đăng nhập thành công! Bây giờ có thể sử dụng được chức năng dành cho GM.")
end

TITLEDIALOG = "Tên nhân vật: <color=green>%s<color>\n".."Tên tài khoản: <color=green>%s<color>\n".."Tọa độ: <color=green>%d, %d/%d<color>" 
function DialogMain(nItemIndex)
	dofile("script/global/gm/lenhbaiadmintestserver.lua")
		local strFaction = GetFaction()
		local nW,nX,nY = GetWorldPos();
		local tbSay = {format(TITLEDIALOG, GetName(), GetAccount() ,nW,nX,nY)};
			tinsert(tbSay, "Test Server/testserver");	
			tinsert(tbSay, "Xóa toàn bộ item trong hành trang/XoaItemHanhTrangGM");
			tinsert(tbSay, "Nhận nguyên liệu hoạt động/nguyenlieuhoatdong");
			--tinsert(tbSay, "Nhận trang bị xanh tùy chọn op 1 dòng/TrangBiXanhOf1DongTuyChon");
			tinsert(tbSay, "Lấy vật phẩm/TakeSpecifiedItem");			
			tinsert(tbSay, "Kỹ năng/SkillsSystem");
			tinsert(tbSay, "Kết thúc đối thoại./no")			
		CreateTaskSay(tbSay)
	return 1;
end
--------------------------------------------------------------
--						Nguyên Liệu Hoạt Động						--
--------------------------------------------------------------

function nguyenlieuhoatdong()
		local strFaction = GetFaction()
		local nW,nX,nY = GetWorldPos();
		local tbSay = {format(TITLEDIALOG, GetName(), GetAccount() ,nW,nX,nY)};	
			if EventTuDong == 1 then
			tinsert(tbSay, "Nhận nguyên liệu event/NguyenLieuEvent");
			end
			tinsert(tbSay, "Nguyên Liệu Nâng Cấp Ngựa/nguyenlieunangcapngua");
			tinsert(tbSay, "Kết thúc đối thoại./no")			
		CreateTaskSay(tbSay)
	return 1;
end

function nguyenlieunangcapngua()
		local strFaction = GetFaction()
		local nW,nX,nY = GetWorldPos();
		local tbSay = {format(TITLEDIALOG, GetName(), GetAccount() ,nW,nX,nY)};	
			tinsert(tbSay, "Nhận 1 bộ nâng cấp chiến mã/cotuoivadaythung");
			tinsert(tbSay, "Nhận điểm tích lũy nâng cấp 10.000 điểm/bacdauthuanmadon");
			tinsert(tbSay, "Kết thúc đối thoại./no")			
		CreateTaskSay(tbSay)
	return 1;
end

function cotuoivadaythung()
AskClientForNumber("cotuoivadaythung2",0,1999,"Nhập Số Lượng:") 
end

function cotuoivadaythung2(num)
		tbAwardTemplet:GiveAwardByList({tbProp = {6,1,4891,1,0,0},nCount = num}, "test", 1);
		tbAwardTemplet:GiveAwardByList({tbProp = {6,1,4892,1,0,0},nCount = num}, "test", 1);
		tbAwardTemplet:GiveAwardByList({tbProp = {6,1,4894,1,0,0},nCount = num}, "test", 1);
end


function bacdauthuanmadon()
	SetTask(5953,10000)
Talk(1,"","Vào NPC Nâng Cấp Thần Mã để rút điểm.")
end
--------------------------------------------------------------
--						Xóa Hành Trang						--
--------------------------------------------------------------
function XoaItemHanhTrangGM()
	Say("Bạn có muốn xóa toàn bộ không?", 2, "Đúng vậy!/xoatoanbogm", "Ta nhầm./no")
end

function xoatoanbogm()
--Msg2Player("Xóa thành công!")
local tbEquip  = GetRoomItems(0)
for _,v in tbEquip do
RemoveItemByIndex(v)
end
ItemIndex = AddItem(6,1,4851,0,0,0)
ItemIndex2 = AddItem(6,1,1266,0,0,0)
ItemIndex3 = AddItem(6,1,4850,0,0,0)
ItemIndex4 = AddItem(6,1,4890,0,0,0)
SetItemBindState(ItemIndex, -2)
SetItemBindState(ItemIndex2, -2)
SetItemBindState(ItemIndex3, -2)
SetItemBindState(ItemIndex4, -2)
end
--------------------------------------------------------------
--						Lấy Vật Phẩm						--
--------------------------------------------------------------
function TakeSpecifiedItem()
%tbAloneScript:TakeSpecifiedItem()
end
function SkillsSystem()
%tbAloneScript:SkillsSystem()
end
----------------------------------
function GMLoginInGame()
	if (CheckGameMaster() == 2) then
		if (CalcEquiproomItemCount(6,1,4890,-1) == 0) then
			local nItemIndex = AddItem(6,1,4890,1,0,0);
			SetItemBindState(nItemIndex, -1);
		end
		if (CalcEquiproomItemCount(6,1,1266,-1) == 0) then
			local nItemIndex = AddItem(6,1,1266,1,0,0);
			SetItemBindState(nItemIndex, -1);
		end
		if (GetLevel() < 5) then
			ST_LevelUp(5-GetLevel())
		end
		
		if (Title_GetActiveTitle() ~= 5000) then
			SetTask(1122, 5000)
			Title_AddTitle(5000, 1, 30*24*60*60*18);
			Title_ActiveTitle(5000);
		end
	end
end

function Write()
	local data = "goldequip.txt";
	local str = "";
	for i = 5670, 5919 do
		local nItemIndex = NewItemEx(4,0,1,0,i-1,0,0,0,0,0,0,0,0,0,0,0)
		str = str..format("\t\t{\"%s\",%d},\n",GetItemName(nItemIndex),i)
	end
	-- for i = 4813, 4832 do
		-- local nItemIndex = NewItemEx(4,0,1,0,i-1,0,0,0,0,0,0,0,0,0,0,0)
		-- str = str..format("\t\t{\"%s\",%d},\n",GetItemName(nItemIndex),i)
	-- end
	local Data2 = openfile(""..data.."", "a+");
	write(Data2,tostring(str));
	closefile(Data2);
end

-- Kiểm tra GM (kiểm tra xem tài khoản, nhân vật này có phải là GM hay không?)
-- Giá trị trả về: [-2]: Lỗi table - [0]: không phải GM - [1]: tài khoản là GM - [2]: tên tài khoản và nhân vật là GM
--	Giá trị thứ 2: số thứ tự của TK
function CheckGameMaster()
	if not (TAB_LIST_GAMEMASTER) then
		print("Khong tim thay table!")
	return -2 end
	
	for i = 1, getn(TAB_LIST_GAMEMASTER) do
		if not (TAB_LIST_GAMEMASTER[i]["Account"]) then
			print("Khong tim thay string [Account] trong danh sach table!!!")
		return -2 end
		
		if not (TAB_LIST_GAMEMASTER[i]["Player"]) then
			print("Khong tim thay table [Player] trong danh sach table!!!")
		return -2 end
		
		if not (TAB_LIST_GAMEMASTER[i]["Password"]) then
			print("Khong tim thay string [Password] trong danh sach table!!!")
		return -2 end
		
		if not (TAB_LIST_GAMEMASTER[i]["Rank"]) then
			print("Khong tim thay string [Rank] trong danh sach table!!!")
		return -2 end
		
		if (TAB_LIST_GAMEMASTER[i]["Account"] == GetAccount()) then
			for k = 1, getn(TAB_LIST_GAMEMASTER[i]["Player"]) do
				if (TAB_LIST_GAMEMASTER[i]["Player"][k] == GetName()) then
				return 2, i end
			end
		return 1, i end
	end
return 0 end

function StartGameServer()
	for i = 1, getn(TAB_LINKFILEDATA) do
		FileSystem_LoadFile(TAB_LINKFILEDATA[i][1])
	end
end

-- Thiết lập dữ liệu
--		+ szLinkFile: đường dẫn file dạng "\\data\\log.txt"
--		+ szSection: "SECTION"
--		+ szKey: Từ khóa cần load
--		+ szValue: Giá trị của từ khóa đó
function FileSystem_SetData(szLinkFile, szSection, szKey, szValue)
	IniFile_SetData(szLinkFile, szSection, szKey, szValue)
end

function FileSystem_SaveData(szLinkFile)
	IniFile_Save(szLinkFile, szLinkFile)
end

-- Lấy dữ liệu
--		+ szLinkFile: đường dẫn file dạng "\\data\\log.txt"
--		+ szSection: "SECTION"
--		+ szKey: Từ khóa cần load
function FileSystem_GetData(szLinkFile, szSection, szKey)
	return IniFile_GetData(szLinkFile, szSection, szKey)
end

-- Load dữ liệu
--		+ szLinkFile: đường dẫn file dạng "\\data\\log.txt"
function FileSystem_LoadFile(szLinkFile)
	File_Create(szLinkFile)
	return IniFile_Load(szLinkFile, szLinkFile)
end

-- Lấy danh sách trong file:
--		+ szLinkFile: đường dẫn file dạng "\\data\\log.txt"
--		+ szSection = "TABLE"
--> Giá trị trả về: Số lượng dòng, danh sách table
function FileSystem_GetCount(szLinkFile, szSection)
	local tbKey = {}
	local nFile = TabFile_Load(szLinkFile, szSection)
	if nFile ~= 1 then
		print("Tệp tin không tồn tại hoặc chưa có dữ liệu!")
		return 0
	end
	
	for i = 2, TabFile_GetRowCount(szSection) do
		local szKey = TabFile_GetCell(szSection, i, "["..szSection.."]")
		local strKey = split(szKey, "=")
		if strKey[2] then
			tbKey[getn(tbKey)+1] = strKey;
		end
	end
	
	return getn(tbKey), tbKey
end

function GetIP()
	local tbIP = split(GetIP(), " : ")
	return tbIP[1], tbIP[2]
end

function OnTimer()
	-- SetFightState(0); --Thiết lập trạng thái chiến đấu
	-- ForbidChangePK(1); --Cấm chuyển PK
	-- SetPKFlag(2); --Thiết lập PK
	-- SetChatFlag(1); --Cấm chát
	-- DisabledStall(1); --Cấm bày bán
	-- ForbitTrade(1); --Cấm giao dịch
	-- DisabledUseTownP(1); --Cấm sử dụng THP
	-- ForbidEnmity(1); --Cấm cừu sát
	-- SetCreateTeam(0); --Thiết lập tạo tổ đội
	local nPlayerIndex = PlayerIndex or 0;
	local szName = GetName() or "";
	local szAccount = GetAccount() or "";
	local nTimerOut = GetTaskTemp(TASKTEMP_KICKOUT);
	local nTime = GetCurServerTime();
	local nTimeNow = (nTimerOut - nTime) + TIMER_KICKOUT ;
	Msg2Player("<color=cyan>Bạn còn "..nTimeNow.." giây nửa sẽ bị hệ thống kick ra khỏi game.")
	if (nTimeNow == 0) then
		SetTaskTemp(TASKTEMP_KICKOUT, 0)
		OfflineLive(nPlayerIndex);
		KickOutSelf(nPlayerIndex);
		print(format("[LOCKED] - Nguoi choi %s(%s) da bi kick ra khoi server!", szName, szAccount));
		StopTimer(TIMETASK_ID);
	end
end
