-- Author by AloneScript (Linh Em)

IncludeLib("LEAGUE");
Include("\\script\\lib\\awardtemplet.lua");

------------------------------ TONG HOP DANH SACH MODULE -------------------------------
SUPPORT_PLAYER = 1; --ID MODULE giành riêng cho hỗ trợ tân thủ theo cấp độ
	--ID Task hỗ trợ tân thủ theo từng cấp
		TASKMODULE_NEWBIE = 1; --Task: Hỗ trợ người chơi mới gia nhập vào game
		-- TASK 10-200: không được sử dụng (chỉ được sử dụng khi cho nhận thưởng hỗ trợ theo từng cấp)
		
PLAYER_CHARGECARD = 2; --ID MODULE hỗ trợ tân thủ cho mốc nạp thẻ
	--ID Task hỗ trợ tân thủ theo từng cấp
		TASKMODULE_CURCARD = 1; --Mốc nạp thẻ hiện tại (đơn vị: KNB hoặc Tiền Đồng) mặc định là KNB
		TASKMODULE_DATACARD = 2; --Giá trị tiền nạp khi người chơi rút tiền tại NPC Tiền Trang
		TASKMODULE_CHARGECARD_20K = 20;
		TASKMODULE_CHARGECARD_50K = 50;
		TASKMODULE_CHARGECARD_100K = 100;
		TASKMODULE_CHARGECARD_200K = 200;
		TASKMODULE_CHARGECARD_500K = 500;

----------------------- Hiện thị nội dung thêm cho câu hội thoại khi là GM thao tác lên nó -----------------------
function Note(szCode)
	return ""
end

----------------------- Tạo hộp thoại theo danh sách table (trang trước, trang kế) -------------------------------
function AddItemByTable(szTitle, tbListItem, nPage)
	local tbOption = {}
	local nMaxOption = 10;
	nPage = nPage or 1;

	if (nPage > 1) then
		tinsert(tbOption, {"Trở về trang trước", AddItemByTable, {szTitle, tbListItem, (nPage-1)}})
	end
	if (getn(tbListItem) <= nMaxOption*nPage) then
		for i = (nMaxOption*(nPage-1)+1), getn(tbListItem) do
			tinsert(tbOption, {format("%s", tbListItem[i]["szName"]), AddItemByTableCheckRoom, {tbListItem[i]}})
		end
	else
		for i = (nMaxOption*(nPage-1)+1), (nMaxOption*nPage) do
			tinsert(tbOption, {format("%s", tbListItem[i]["szName"]), AddItemByTableCheckRoom, {tbListItem[i]}})
		end
		tinsert(tbOption, {"Đi đến trang kế", AddItemByTable, {szTitle, tbListItem, (nPage+1)}})
	end
		tinsert(tbOption, {"Kết thúc đối thoại."})
	CreateNewSayEx(szTitle, tbOption)
end

function AddItemByTableCheckRoom(tbItem)
	local n_IsRoom = IsRoom(tbItem)
	if (n_IsRoom == 0) then
	return end
	
	tbAwardTemplet:GiveAwardByList(tbItem, "AloneScript")
end

function IsRoom(tbItem)
	if not (tbItem["nWidth"]) and not (tbItem["nHeight"]) then
	return 1; end
	
	if (CountFreeRoomByWH(tbItem["nWidth"],tbItem["nHeight"]) < 1) then
		Talk(1, "", format("Để nhận được <color=yellow>%s<color> cần ít nhất <color=red>%dx%d<color> ô trống", tbItem["szName"],tbItem["nWidth"],tbItem["nHeight"]))
	return 0; end
return 1 end

----------------------- NO / CANCEL ------------------------------
SAYNO = "Kết thúc đối thoại./OnCancel";
THINKAGIAN = "Để ta suy nghĩ lại xem./OnCancel";
NOTTRADE = "Không giao dịch./OnCancel";

function OnCancel()
end


function GetTaskModule(nModuleID, szModuleName, nTaskID)
	local lid = LG_GetLeagueObj(nModuleID, szModuleName);
	if (lid == 0) or (lid == nil) then
	return 0 end;
return LG_GetLeagueTask(lid, nTaskID) end

function SetTaskModule(nModuleID, szModuleName, nTaskID, nValueTask)
	local lid = LG_GetLeagueObj(nModuleID, szModuleName);
	if (lid == 0) or (lid == nil) then
		lid = LG_CreateLeagueObj()
		local memberObj = LGM_CreateMemberObj();
		LG_SetLeagueInfo(lid, nModuleID, szModuleName);
		LGM_SetMemberInfo(memberObj, szModuleName, 1, nModuleID, szModuleName);
		LG_AddMemberToObj(lid, memberObj);
		LG_ApplyAddLeague(lid,"\\script\\global\\npc\\hotrotanthu.lua", "CreateTaskModule")
		LG_FreeLeagueObj(lid)
	end
	LG_ApplySetLeagueTask(nModuleID, szModuleName, nTaskID, nValueTask)
end

function CreateTaskModule(nLeagueType, szLeagueName, szMemberName, bSucceed)
	if (bSucceed == 0) then
		WriteLog("TaskModule Create Fail: "..szLeagueName.." - szMember: "..szMemberName)
		print("TaskModule Create Fail: "..szLeagueName.." - szMember: "..szMemberName)
	end
	print("TaskModule Create Success: "..szLeagueName.." - szMember: "..szMemberName)
end