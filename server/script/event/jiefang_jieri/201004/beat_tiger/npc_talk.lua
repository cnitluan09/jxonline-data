-- 寻花打虎 留香
Include("\\script\\event\\jiefang_jieri\\201004\\beat_tiger\\head.lua")
Include("\\script\\task\\system\\task_string.lua");

function main()
	return tbBeatTiger:NpcTalk();
end

-- Npc对话
function tbBeatTiger:NpcTalk()
	
	if tbBeatTiger:IsCarryOn() ~= 1 then
		return
	end

	local tbTaskSay = {format("<dec><npc>Trong thời gian hoạt động, chư vị đại hiệp chỉ cần đánh ngã Huyết Sát Lão Hổ xung quanh ta và tại %d giây đến tìm ta thì có thể nhận được 1 hoa sen cạn, hoạt động này mỗi ngày diễn ra hai trận, mỗi người chơi 1 trận chỉ có thể tham dự 1 lần.", self.nLimit_AwardTime),};
	tinsert(tbTaskSay, "Nhận hoa sen cạn/#tbBeatTiger:Award()");
	tinsert(tbTaskSay, "Được!/Cancel");
	CreateTaskSay(tbTaskSay);
end

-- 领取黄金莲
function tbBeatTiger:Award()
	
	if tbBeatTiger:IsCarryOn() ~= 1 then
		return
	end
	
	local nUseCount = self.tbTaskGroup:GetTask(self.nTaskID_UseCount);
	if nUseCount >= self.nLimit_UseCount then
		CreateTaskSay({"<dec><npc>Các hạ đã nhận kinh nghiệm đến mức cao nhất, không thể nhận thưởng được nữa",  "Được rồi./Cancel",});
		return 	
	end
	
	local nFieldId = tbBeatTiger:GetFieldId();
	if  nFieldId <= 0 then
		CreateTaskSay({"<dec><npc>Xin hãy nhận thưởng tại đợt hoạt động đó",  "Được rồi./Cancel",});
		return
	end	

	local tbPlayerInfo = self.nValue_tbPlayerInfo[nFieldId].tbPlayer[GetName()];
	if tbPlayerInfo == nil then
		CreateTaskSay({"<dec><npc>Các hạ vẫn chưa đánh bại Sát Huyết Lão Hổ",  "Được rồi./Cancel",});
		return	
	end
	
	local nDate = tonumber(GetLocalDate("%Y%m%d"));
	if nDate == tbPlayerInfo.nAwardDate then
		CreateTaskSay({"<dec><npc>Các hạ đã nhận phần thưởng của đợt này rồi",  "Được rồi./Cancel",});
		return 			
	end
	
	local nCurTime = GetCurServerTime();
	local nFieldStartTime = self.nValue_tbPlayerInfo[nFieldId].nStartTime;
	local nFieldCloseTime = self.nValue_tbPlayerInfo[nFieldId].nCloseTime;
	local nFieldMaxTime = ((floor(nFieldCloseTime/100) - floor(nFieldStartTime/100) - 1)*60 + mod(nFieldCloseTime, 100) + (60 - mod(nFieldStartTime, 100)) ) * 60;
	
	if nCurTime - tbPlayerInfo.nkillTime > nFieldMaxTime then
		CreateTaskSay({"<dec><npc>Các hạ không phải là người đánh bại Sát Huyết Lão Hổ đợt này",  "Được rồi./Cancel",});
		return			
	end	
	
	if nCurTime - tbPlayerInfo.nkillTime > self.nLimit_AwardTime then
		CreateTaskSay({"<dec><npc>Đã quá thời gian nhận thưởng rồi, xin mời tiếp tục đánh bại lão hổ",  "Được rồi./Cancel",});
		return			
	end
	
	if CalcFreeItemCellCount() < 1 then
		CreateTaskSay({"Xin hãy sắp xếp lại hành trang!",  "Được rồi./Cancel",});
		return 
	end	
	
	-- 发放奖励
	tbPlayerInfo.nAwardDate = nDate;
	
	local tbAwardItem = 
	{
		szName="Hoa Sen Cạn", 
		tbProp={6,1, 2310, 1,0,0},
		nCount = 1,
		nExpiredTime=self.nFlowerDisappearDate,
	};
	tbAwardTemplet:GiveAwardByList(tbAwardItem, "Phát hoa sen cạn");
end
