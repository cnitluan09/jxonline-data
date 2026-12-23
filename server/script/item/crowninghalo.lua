Include([[\script\lib\string.lua]]);
Include([[\script\lib\coordinate.lua]]);
IL("TIMER")
IL("TONG")
MAPFILE = [[\settings\item\004\mask.txt]];

--====Task Value====--
TIMER_ID	= 78				-- ID，填写在\settings\timertask.txt
TIMER_LAST	= 3 * 60 * 60 * 18	-- 可使用总时间，10分钟
TIMER_FREQ	= 10 * 18			-- 释放频率，5秒
USE_YES = 1						-- 正在使用
USE_NO = 0						-- 没有使用

TTK_FACE = {1024, 1025, 1026, 1027, 1028, 1029, 1030, 1031, 1032, 1033};
WSSZ_TK_USING = 1758		--是否正在使用无双杀阵
TK_MASK = 1759;				--无双杀阵面具的Idx

function main(nItem)
	local nRestCount = GetItemParam(nItem, 1)
	
	if (nRestCount <= 0) then
		Say("Vô song sát trận đã mở ra, có muốn đóng lại không?", 2, "Đóng/#closebook("..nItem..")", "Tạm dừng/no")
			--, "再给一本/addbook", "选择我想要的面具/selectface")
	else
		Say("Vô song sát trận đã đóng, có muốn mở ra không?", 2, "Mở ra /#openbook("..nItem..")", "Tạm dừng/no")
		--, "再给一本/addbook", "选择我想要的面具/selectface")
	end
	return 1;
end

function addbook()
	local nItem = AddItem(6,1,1106,1,0,0,0)	-- 要填一个新物品在magicscript.txt
	set_rest_count(nItem, TIMER_LAST/TIMER_FREQ)
end

function openbook(nItem)
	local nRestCount = GetItemParam(nItem, 1)
	ItemGenre, DetailType, ParticualrType = GetItemProp(nItem); --得到物品类别
	if (PlayerIndex ~= GetItemBelong(nItem) or ItemGenre ~= 6 or DetailType ~= 1 or ParticualrType ~= 1106) then
		return
	end;
	
	if (GetTask(WSSZ_TK_USING) == USE_YES) then
		Say("Đã mở ra 1 Vô song sát trận", 0);
		Msg2Player("Đã mở ra 1 Vô song sát trận");
		return
	end;
	
	SetTaskTemp(193, nItem);
	local nMaskIdx = GetItemParam(nItem, 2);
	Say("Vô song sát trận vẫn chưa chọn khuôn mẫu, có thể chỉnh sửa loại hình đã có. Có muốn lựa chọn khuôn mẫu không?", 2, 
	"Chọn khuôn mẫu đặc sắc/sel_face", 
	"Ta cảm thấy loại này cũng tốt rồi/select_no");
end

function sel_face()
	nItem = GetTaskTemp(193);
	_, nTongID = GetTongName();
	local tab_face = {};
	local nMaskIdx;
	local szMaskName = "";
	for i = 1, 10 do
		nMaskIdx = TONG_GetTaskValue(nTongID, TTK_FACE[i]);
		if (nMaskIdx > 0) then
			szMaskName = gettabfilestring(MAPFILE, (nMaskIdx + 2), 1);
			tinsert(tab_face, szMaskName.."khuôn mẫu khá tốt/#sel_mask("..i..")");
		end;
	end;
	
	if (getn(tab_face) == 0) then
		Say("Quí bang chưa thêm vào hình thù Vô song sát trận, bang chủ hoặc trưởng lão có thể đến Cột biểu tượng để thay đổi. Tối đa có 10 khuôn mẫu, có đồng ý sử dụng Vô song sát trận không?", 2,
		"Ta cảm thấy khuôn mẫu nhím cũng tốt/select_no",
		"Kết thúc đối thoại/no");
		return
	end;
	
	tinsert(tab_face, "Kết thúc đối thoại/no");
	Say("Hình thù Vô song sát trận quí bang hiện có gồm những cái bên dưới, tối đa có 10 cái, bang chủ hoặc trưởng lão có thể đến Cột biểu tượng của bang để thay đổi, ngươi chọn khuôn mẫu nào", getn(tab_face), tab_face);
end;

function select_no()
	SetTask(TK_MASK, 35);
	start_book(0);
end;

function sel_mask(nMaskIdx)
	local nItem = GetTaskTemp(193);
	if (nItem <= 0) then
		return
	end;
	local nMask = TONG_GetTaskValue(nTongID, TTK_FACE[nMaskIdx]);
	if (nMask == 0) then
		nMask = 35;
	end
	SetTask(TK_MASK, nMask);
	
	SetSpecItemParam(nItem, 2, nMaskIdx);
	SyncItem(nItem);
	start_book(nMaskIdx)
end;
	
function start_book(nMaskIdx)
	local nItem = GetTaskTemp(193);
	if (nItem <= 0) then
		return
	end;
	
	_, nTongID = GetTongName();
	local nRestCount = GetItemParam(nItem, 1)
	local nRestTime = getresttime(nRestCount) * 18;
	local nMask = 35;
	if (nMaskIdx > 0 and nMaskIdx <= 10) then
		nMask = TONG_GetTaskValue(nTongID, TTK_FACE[nMaskIdx]);
	end;

	if (nRestCount > 0) then
		-- TM_SetTimer(频率，ID，次数，类型：0-下线消失,1-真实时间,2-在线时间)
		TM_SetTimer(TIMER_FREQ, TIMER_ID, nRestCount, 2)
		nt_setTask(WSSZ_TK_USING, USE_YES);
		set_rest_count(nItem, 0)
		
		emitskill(nMask, nRestCount)
		Msg2Player("Bạn đã mở ra Vô song sát trận!")
	end
end

function getresttime(nTimes)
	if (nTimes <= 0) then
		return 0
	end;
	return nTimes * 5;
end;

function closebook(nItem)
	local nRestCount = GetItemParam(nItem, 1)
	ItemGenre, DetailType, ParticualrType = GetItemProp(nItem); --得到物品类别
	if (PlayerIndex ~= GetItemBelong(nItem) or ItemGenre ~= 6 or DetailType ~= 1 or ParticualrType ~= 1106) then
		return
	end;
	if (nRestCount <= 0) then
		nRestCount = TM_GetRestCount(TIMER_ID)
		-- 这里还要判断一下现在timer里面的技能和该无双杀阵是不是配套（如果有多种无双杀阵的话）
		-- if (不配套) then nRestCount = 0 end
		TM_StopTimer(TIMER_ID)
		if (not nRestCount or nRestCount <= 0) then
			Msg2Player("Vô song sát trận này đã tiêu hao hết!")
			RemoveItemByIndex(nItem)
		else
			ChangeOwnFeature( 1, 0, 12);
			SetPkReduceState(0, 80, 80, 50);
			Msg2Player("Vô song sát trận đã đóng lại!")
			set_rest_count(nItem, nRestCount)
		end
		nt_setTask(WSSZ_TK_USING, USE_NO);
	else
		Say("Bạn chưa mở ra Vô song sát trận", 0);
		Msg2Player("Bạn chưa mở ra Vô song sát trận");
	end
end

function GetDesc(nItem)
	local nRestCount = GetItemParam(nItem, 1)
	if (nRestCount <= 0) then
		return "<color=blue>Vô song sát trận này đã mở<color>"
	else
		return format("<color=blue>Vô song sát trận này còn có thể sử dụng trong %d giờ %.2f phút<color>", floor(nRestCount / 360), mod(nRestCount, 360) / 6)
	end
end

function set_rest_count(nItem, nRestCount)
	SetSpecItemParam(nItem, 1, nRestCount)
	SyncItem(nItem)
end

function no()
	SetTaskTemp(193, 0);
end

function OnTimer()
	local nRestCount = TM_GetRestCount(TIMER_ID)

	if (nRestCount == 0) then --如果次数为0；
		nt_setTask(WSSZ_TK_USING, USE_NO);
		Msg2Player("Vô song sát trận này đã tiêu hao hết.")
		return
	end
	
	_, nTongID = GetTongName();
	local nMask = GetTask(TK_MASK);
	
	emitskill(nMask, nRestCount);
	if (mod(nRestCount, 30) == 0 and nRestCount > 0) then
		Msg2Player("Bạn đã mở ra <color=yellow>Vô song sát trận<color>, có thể tác dụng <color=yellow>"..floor(nRestCount / 360).."<color> giờ <color=yellow>"..floor(mod(nRestCount, 360) / 6).."<color> phút.");
	end;
end

function emitskill(nMask, nRestCount) --发技能
	local nCamp = GetCamp();
	local nTongID;
	_, dwTongID = GetTongName();
	local tab_P = GetMapPlayerList( nCamp, 1, dwTongID );--这里搜寻全帮
	local nOrgPlayerIdx = PlayerIndex;
	--遍历，然后再设上技能  
	local nRestTime = 15 * 18;
	local nMaskIdx = gettabfiledata(MAPFILE, nMask + 2, 15);
	
	for i = 1, getn(tab_P) do
		PlayerIndex = tab_P[i];
		if (PlayerIndex > 0) then
			SetPkReduceState(nRestTime, 80, 80, 50);
			--变样子
			ChangeOwnFeature( 1, nRestTime, nMaskIdx);
		end;
	end
	
	PlayerIndex = nOrgPlayerIdx;
end;

function nt_setTask(nTaskID, nTaskValue)
	SetTask(nTaskID, nTaskValue)
	SyncTaskValue(nTaskID) -- 同步到客户端
end
