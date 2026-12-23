-- 玩ZingPlay获得奖品
-- 领取奖励NPC———ZingPlay使者

Include("\\script\\task\\system\\task_string.lua");	-- 对话处理头文件

-- COMMON 常量 --
ZingPlay_Start_Date	= 20081018;		-- 活动起始时间
ZingPlay_End_Date	= 20081102;		-- 领取限期

function main()
	local n_date = tonumber(GetLocalDate("%Y%m%d"));
	local tb_Msg = {"<dec><npc>Từ 18-10-2008 đến 31-10-2008, Tất cả nhân sĩ võ lâm khi tham gia các trò chơi của ZingPlay, khi đủ các yêu cần thiết (tham khảo tại trang chủ của ZingPlay) có thể đến gặp Sứ Giả ZingPlay để nhận phần thưởng Bao Lì Xì ZingPlay. Thời gian nhận thưởng đến hết ngày 02-11-2008."};
	
	if (n_date >= ZingPlay_Start_Date and n_date <= ZingPlay_End_Date) then
		tinsert(tb_Msg, "Ta đến nhận bao lì xì ZingPlay./take_zingplay_bag");
	end
	
	tinsert(tb_Msg, "Kết thúc đối thoại/OnCancel");
	
	CreateTaskSay(tb_Msg);
end

function OnCancel()
end

function take_zingplay_bag()
	local ext_pointid = 4;
	local ext_value = GetExtPoint(ext_pointid);
	
	if (ext_value ~= 1) then
		CreateTaskSay({"<dec><npc>Các hạ chưa thể nhận thưởng lần này.", "Kết thúc đối thoại/OnCancel"});
		return 0;
	end
	
	PayExtPoint(ext_pointid, 1);
	
	local nIdx = AddItem(6,1,1826,1,1,0);
	local szMsg = format("Thu được 1 %s",GetItemName(nIdx))
	
	Msg2Player(szMsg);
	
	WriteLog(format("%s\tName:%s\tAccount:%s\t%s",
			GetLocalDate("%Y-%m-%d_%X"),
			GetName(),
			GetAccount(),
			szMsg	));
end
