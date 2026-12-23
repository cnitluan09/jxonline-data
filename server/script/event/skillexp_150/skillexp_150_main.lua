-- 文件名　：skillexp_150_main.lua
-- 创建者　：wangjingjun
-- 内容　　：150技能熟练度对话npc
-- 创建时间：2011-07-27 14:27:15

Include("\\script\\global\\autoexec_head.lua")
Include("\\script\\missions\\basemission\\lib.lua")
Include("\\script\\lib\\progressbar.lua")
Include("\\script\\misc\\eventsys\\type\\npc.lua")
-- [stripped post-SHXT] Include("\\script\\vng_event\\tochieukynang150\\head.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\bittask_lib.lua")

--TSK_DAILY_CHANGE = 2902  -- 每天最多提升的次数
--TSK_CHANGE_DAY = 2903	-- 记录最后一次提升的日期
--By: Ngavn 2011/12/06
DAILY_CHANGE_MAX_VALUE = 30		-- 每天兑换上限 
MAP_ID = 967		-- 地图id
--By: Ngavn
NDEL_PLAYEXP_PER = 10000000	-- 每次兑换需要消耗的玩家经验
NADD_SKILLEXP_PER = 50		-- 每次兑换可以获得的熟练度

szScriptPath = "\\script\\event\\skillexp_150\\skillexp_150_main.lua"
szPosition_chefu = "\\settings\\maps\\skillexp_150\\wagoner.txt"
szPosition_shibei = "\\settings\\maps\\skillexp_150\\shibei.txt"

local tbChefu = {
	{nNpcId = 108, szName = "ẩn sỹ", nLevel = 1, szScriptPath = "\\script\\event\\skillexp_150\\npc_trans.lua"},
		}

-- 24个相关的npc
local tbShibeiNpc = {
	{nNpcId = 1623, szName = "Đại Lực Kim Cang Chưởng Bia", tbNpcParam = {1055},},
	{nNpcId = 1623, szName = "Vi Đà hiến Xử Bia", tbNpcParam = {1056},},
	{nNpcId = 1623, szName = "Tam Giới Quy Thiền Bia", tbNpcParam = {1057},},
	{nNpcId = 1623, szName = "Tung Hoành Bát Hoang Bia", tbNpcParam = {1059},},
	{nNpcId = 1623, szName = "Bá Vương Tạm Kim Bia", tbNpcParam = {1060},},
	{nNpcId = 1623, szName = "Hào Hùng Trảm Bia", tbNpcParam = {1058},},
	{nNpcId = 1623, szName = "Hình Tiêu Cốt Lập Bia", tbNpcParam = {1066},},
	{nNpcId = 1623, szName = "U Hồn Phệ ảnh Bia", tbNpcParam = {1067},},
	{nNpcId = 1623, szName = "Vô ảnh Xuyên Bia", tbNpcParam = {1069},},
	{nNpcId = 1623, szName = "Thiết Liên Tứ Sát Bia", tbNpcParam = {1070},},	-- 10
	{nNpcId = 1623, szName = "Càn Khôn Nhất Trịch Bia", tbNpcParam = {1071},},
	{nNpcId = 1623, szName = "Kiếm Hoa Vãn Tinh Bia", tbNpcParam = {1061},},
	{nNpcId = 1623, szName = "Băng Vũ Lạc Tinh Bia", tbNpcParam = {1062},},
	{nNpcId = 1623, szName = "Ngọc Tuyền Tâm Kinh Bia", tbNpcParam = {1114},},
	{nNpcId = 1623, szName = "Băng Tước Hoạt Kỳ", tbNpcParam = {1063},},
	{nNpcId = 1623, szName = "Thủy Anh Man Tú Bia", tbNpcParam = {1065},},
	{nNpcId = 1623, szName = "Giang Hải Nộ Lan Bia", tbNpcParam = {1075},},
	{nNpcId = 1623, szName = "Tật Hỏa Liệu Nguyên Bia", tbNpcParam = {1076},},
	{nNpcId = 1623, szName = "Bổng Huýnh Lược Địa Bia", tbNpcParam = {1074},},
	{nNpcId = 1623, szName = "Thời Thặng Lục Long Bia", tbNpcParam = {1073},},	-- 20
	{nNpcId = 1623, szName = "Kiếm Thùy Tinh Hà Bia", tbNpcParam = {1079},},
	{nNpcId = 1623, szName = "Tạo Hóa Thái Thanh Bia", tbNpcParam = {1078},},
	{nNpcId = 1623, szName = "Cửu Thiên Cương Phong Bia", tbNpcParam = {1080},},
	{nNpcId = 1623, szName = "Thiên Lôi Chấn Nhạc Bia", tbNpcParam = {1081},},
	}	

function addnpc(szfile, tbNpc)
	local nX = 0
	local nY = 0
	if (TabFile_Load(szfile, szfile) == 0) then
		print(format("can not open file %s", szPosition_chefu))
		return
	end
	local nCount = TabFile_GetRowCount(szfile)
	if (nCount < 2) then
		return
	end
	for i=2,nCount do
		nX = tonumber(TabFile_GetCell(szfile, i, "TRAPX"))
		nY = tonumber(TabFile_GetCell(szfile, i, "TRAPY"))
		local nNpcIndex = basemission_CallNpc(tbNpc[i-1], MAP_ID, nX, nY)
	end
end

function initialization()
	addnpc(szPosition_chefu, %tbChefu)
	
	for i=1,getn(%tbShibeiNpc) do
		%tbShibeiNpc[i].szScriptPath = szScriptPath
	end
	addnpc(szPosition_shibei, %tbShibeiNpc)
end

function checkDailyTask(nSkillId)
--	local nDay = GetTask(TSK_CHANGE_DAY)
--	local nCurDate = tonumber(GetLocalDate("%y%m%d"))
--	if nDay ~= nCurDate then
--		SetTask(TSK_CHANGE_DAY, nCurDate)
--		SetTask(TSK_DAILY_CHANGE, 0)
--	end
	tbTrainSkill150:ResetDailyTask()
	
	local nDayTime;

	if GetCurrentMagicLevel(nSkillId, 0) < 18 then
		 nDayTime = tbVNG_BitTask_Lib:getBitTask(tbTrainSkill150.tbBIT_Free_Use)  + tbVNG_BitTask_Lib:getBitTask(tbTrainSkill150.tbBIT_Fee_Use);
	else
		nDayTime = tbVNG_BitTask_Lib:getBitTask(tbTrainSkill150.tbBIT_Fee_Use)
	end
	local nMaxValue =  tbTrainSkill150:GetMaxTask(nSkillId)
	if nDayTime < nMaxValue then
		return 1
	end
	return 0
end

function addDailyTask_Free(nValue)
--	local nDay = GetTask(TSK_CHANGE_DAY)
--	local nCurDate = tonumber(GetLocalDate("%y%m%d"))
--	if nDay ~= nCurDate then
--		SetTask(TSK_CHANGE_DAY, nCurDate)
--		SetTask(TSK_DAILY_CHANGE, 0)
--	end
	tbTrainSkill150:ResetDailyTask();
	local nDayTime = tbVNG_BitTask_Lib:getBitTask(tbTrainSkill150.tbBIT_Free_Use)
	if nDayTime > 30 then
		tbTrainSkill150:addDailyTask_Fee(1)
	else
		tbVNG_BitTask_Lib:addTask(tbTrainSkill150.tbBIT_Free_Use, nValue)
	end
end

-- npc 被点击主函数
function main()
	local nNpcIdx = GetLastDiagNpc()
	local dwNpcId = GetNpcId(nNpcIdx)
	local nSkillId = GetNpcParam(nNpcIdx, 1)
	local nPlayerLevel = GetLevel()
	if checkDailyTask(nSkillId) ~= 1 then
		Msg2Player("Số lần hôm nay của ngươi đã hết, ngày mai hãy lại đây nhé")
		return
	end
	preMsg2Player(nSkillId)
	if nPlayerLevel >= 200 then
		return
	end
	--开启进度条
	tbProgressBar:OpenByConfig(10, playerexp2skillexp, {nNpcIdx, dwNpcId, nSkillId},onbreak)
end

function playerexp2skillexp(nNpcIndex, dwNpcId, nSkillId)
	if nNpcIndex <= 0 or GetNpcId(nNpcIndex) ~= dwNpcId then
		return 0
	end
	
	local szSkillName = GetSkillName(nSkillId)
--	print("nSkillId = " .. nSkillId)
	if HaveMagic(nSkillId) == -1 then
		Msg2Player("Đối với loại võ công này hào vô đầu tự, hay là đi lĩnh ngộ cái khác đi")
		return
	end
	
	if GetCurrentMagicLevel(nSkillId, 0) >= GetSkillMaxLevel(nSkillId) then
		Msg2Player("Kỹ năng hiện tại đã đạt giới hạn cao nhất, không cần phải tăng thêm nữa")
		return
	end
	
	local nCurPlayerExp = GetExp()
	local nNeedPlayerExp = getNeedPlayerExp(nSkillId)
	local nPlayerLevel = GetLevel()
	
	--Kiểm tra trùng sinh để giới hạn luyện cấp
	local nlevelskill150 = tbTrainSkill150:CheckTS();
	if (GetCurrentMagicLevel(nSkillId, 0) >= nlevelskill150 and nlevelskill150 > 0) then
		if tbTrainSkill150:Check_UseItem(nSkillId) == 0 then
			Msg2Player("Kỹ năng hiện tại đã đạt giới hạn cao nhất, Đại hiệp hãy trùng sinh lên để tăng thêm cấp")
			return
		end
	end
	
	if nNeedPlayerExp > nCurPlayerExp then
		Msg2Player(format("Lãnh ngộ cần phải có %d kinh nghiệm, kinh nghiệm hiện tại của ngươi không đủ", nNeedPlayerExp))
		return 
	end
	
--	print("nSkillId = " .. nSkillId)
	local nNextExp = GetSkillNextExp(nSkillId)	- GetSkillExp(nSkillId)
--	print("nNextExp = " .. nNextExp)
	local nExp = NADD_SKILLEXP_PER					-- 增加熟练度	
	local nTotalExp = NADD_SKILLEXP_PER	
	if not nNextExp then
		return
	end
	ReduceOwnExp(nNeedPlayerExp)	
	if GetCurrentMagicLevel(nSkillId, 0) < 18 then
		
		if tbVNG_BitTask_Lib:getBitTask(tbTrainSkill150.tbBIT_Free_Use) < tbTrainSkill150:GetValueMaxTask(nSkillId)then
			addDailyTask_Free(1)		-- 增加兑换的计数
		else
			tbTrainSkill150:addDailyTask_Fee(1)
		end
	else
		tbTrainSkill150:addDailyTask_Fee(1)
	end
	while nExp > nNextExp do
		if nNextExp <= 0 then
--			print("150级技能熟练度，下一个等级所需要的技能为0，出错了%%%%%%%%%")
			break
		end 
		-- 达到
		local ncurlevel = GetCurrentMagicLevel(nSkillId, 0)
--		print("ncurlevel = " .. ncurlevel)
		if GetCurrentMagicLevel(nSkillId, 0) >= GetSkillMaxLevel(nSkillId) then
			postMsg2Player(nSkillId)
			return 
		end
		nNeedAddExp = nNextExp
		nExp = nExp - nNeedAddExp
--		print("nExp = " .. nExp)
		AddSkillExp(nSkillId, nNeedAddExp, 1)		
		nNextExp = GetSkillNextExp(nSkillId)
--		print("nNextExp = " .. nNextExp)
	end
--	print("while end")
--	print("nExp = " .. nExp)
	AddSkillExp(nSkillId, nExp, 1)
	
	postMsg2Player(nSkillId)
end

function onbreak()
	Msg2Player("Lãnh ngộ của ngươi bị đứt đoạn.")
end

function OnTimer(nNpcIndex)
end

function getNeedPlayerExp(nSkillId, nNumber)
	local nNeedPlayerExp = NDEL_PLAYEXP_PER
	local nPlayerLevel = GetLevel()
	
	--By: NgaVN 30 lan doi dau tien thi Exp = 1000000, sau 20 lan sau Exp = 15000000
	local nDayTime = tbVNG_BitTask_Lib:getBitTask(tbTrainSkill150.tbBIT_Free_Use) + tbVNG_BitTask_Lib:getBitTask(tbTrainSkill150.tbBIT_Fee_Use)
	if nDayTime > DAILY_CHANGE_MAX_VALUE then
		nNeedPlayerExp = 15000000
	end
	if(nNumber == 1 and nDayTime + 1 > DAILY_CHANGE_MAX_VALUE) then
		nNeedPlayerExp = 15000000
	end

	local _, nRet = tbTrainSkill150:GetMaxTask(nSkillId)
	if 	nRet == 1 then
		nNeedPlayerExp = 15000000
	end
	-- 200级特殊处理
	if nPlayerLevel >= 200 then		
		nNeedPlayerExp = 0
	end
	return nNeedPlayerExp
end

function preMsg2Player(nSkillId)
	local nNeedPlayerExp = getNeedPlayerExp(nSkillId, 1)
	local nPlayerLevel = GetLevel()
	local szSkillName = GetSkillName(nSkillId)
	if nPlayerLevel >= 200 then
		Msg2Player(format("Nhân vật cấp 200 không thể nâng cao <color=yellow> %s <color> độ tu luyện", szSkillName))
	else
		Msg2Player(format("Tiêu hao <color=yellow> %d <color> kinh nghiệm nâng cao đối với <color=yellow> %s <color> độ tu luyện.",nNeedPlayerExp,szSkillName))
	end
end

function postMsg2Player(nSkillId)
	local nPlayerLevel = GetLevel()
	local nNeedPlayerExp = getNeedPlayerExp(nSkillId)
	local szSkillName = GetSkillName(nSkillId)
	local nTotalExp = NADD_SKILLEXP_PER
	
	if nPlayerLevel == 200 then
		Msg2Player(format("Kỹ năng của ngươi <color=yellow> %s <color> độ tu luyện được nâng cao %d",szSkillName, nTotalExp))
	else
		Msg2Player(format("Đã tiêu hao <color=yellow> %d <color> kinh nghiệm để kỹ năng <color=yellow> %s <color> đọ tu luyện được nâng cao <color=yellow> %d <color>",nNeedPlayerExp, szSkillName,nTotalExp))
	end
end

AutoFunctions:Add(initialization)