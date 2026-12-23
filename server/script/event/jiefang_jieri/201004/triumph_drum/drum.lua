-- 凯旋鼓
Include("\\script\\event\\jiefang_jieri\\201004\\triumph_drum\\head.lua")
Include("\\script\\event\\jiefang_jieri\\201004\\triumph_drum\\drum_npc.lua")
Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\tong\\tong_header.lua");
Include("\\script\\global\\judgeoffline_limit.lua");
IncludeLib("TONG");

function main(nItemIndex)
	return tbTriumphDrum:OnUse(nItemIndex);
end

-- 使用
function tbTriumphDrum:OnUse(nItemIndex)
	
	-- 活动结束
	if tbTriumphDrum:IsCarryOn() ~= 1 then
		Msg2Player("Trống khải hoàn bị hư bởi vì lưu giữ quá lâu");
		return 0;
	end
	
	-- 等级不够
	if GetLevel() < self.nLimit_Level then
		CreateTaskSay({"Đẳng cấp của các hạ không đủ!",  "Được rồi./Cancel",});
		return 1;
	end 
	
	-- 没有帮会
	local szTongName, nTongId = GetTongName();
	if nTongId == 0 then
		CreateTaskSay({"Các hạ vẫn chưa gia nhập bang hội!",  "Được rồi./Cancel",});
		return 1;
	end
	
	-- 没有职位
	local nFigure = GetTongFigure();
	if nFigure ~= 0 and nFigure ~= 1 then
		CreateTaskSay({"Đại hiệp không phải là bang chủ hoặc là trưởng lão!",  "Được rồi./Cancel",});
		return 1;
	end
	
	-- 战斗状态
	if GetFightState() == 1 then
		CreateTaskSay({"Xin hãy sử dụng tại khu vực phi chiến đấu!",  "Được rồi./Cancel",});
		return 1;
	end
	
	-- 限制区域
	if offlineCheckPermitRegion() ~= 1 then
		CreateTaskSay({"Xin hãy sử dụng tại khu vực ít người!",  "Được rồi./Cancel",});
		return 1;
	end	
	
	-- 非使用时间
	local nTime = tonumber(GetLocalDate("%H%M"));
	if nTime < self.nStartTime or nTime > self.nCloseTime then
		CreateTaskSay({"Xinh hãy sử dụng trong thời gian hoạt động!",  "Được rồi./Cancel",});
		return 1;
	end
	
	-- 本帮今天使用过
	local nTask_LastUseDay = TONG_GetTaskValue(nTongId, TONGTSK_TriumphDrum_LastUseDay);
	local nTask_BeUsed = TONG_GetTaskValue(nTongId, TONGTSK_TriumphDrum_BeUsed);
	local nCurDay = tonumber(GetLocalDate("%Y%m%d"));
	
	if nCurDay ~= nTask_LastUseDay then 
		nTask_LastUseDay = nCurDay;
		nTask_BeUsed = 0;
	end
	
	if nTask_BeUsed >= self.nLimit_DayUse then
		CreateTaskSay({"Vượt quá giới hạn sử dụng cho phép",  "Được rồi./Cancel",});
		return 1;		
	end
	
	nTask_BeUsed = nTask_BeUsed + 1;
	TONG_ApplySetTaskValue(nTongId, TONGTSK_TriumphDrum_LastUseDay, nTask_LastUseDay);
	TONG_ApplySetTaskValue(nTongId, TONGTSK_TriumphDrum_BeUsed, nTask_BeUsed);
	
	-- 出现鼓
	tbDrumNpc:New(szTongName, nTongId);
	return 0;
end
