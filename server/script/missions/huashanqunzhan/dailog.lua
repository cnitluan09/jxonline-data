-- 华山擂台对话
Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\missions\\huashanqunzhan\\high_grade\\ready\\readyclass.lua")
Include("\\script\\missions\\huashanqunzhan\\mid_grade\\ready\\readyclass.lua")
Include("\\script\\lib\\awardtemplet.lua")


function huashanqunzhan_SignUpMain(nStep)
	local tbSay = nil
	local nPlayerLevel = GetLevel()
	
	local tbReadyMission = nil
	if nPlayerLevel < 50 then
		tbReadyMission = nil
	elseif nPlayerLevel < 120 then
		tbReadyMission = huashanqunzhan_tbReady_M
	else
		tbReadyMission = huashanqunzhan_tbReady_H
	end
	
	local nState = tbReadyMission and tbReadyMission:CheckMathState() or nil
	if nStep == 1 then
		if nState == 1 then
			tbSay = 
			{
				format("<dec><npc>%s đã bắt đầu báo danh, phí báo danh là 20 vạn lượng, đại hiệp có đồng ý không?",tbReadyMission.tbRef.szMatchName),
				 "Báo danh tham gia/#huashanqunzhan_SignUpMain(2)",
			}
		elseif nState == 0 or nState == -1 then
			local tbWorld = 
			{
				{"-","-","-"},

			}
			local szMsg = nState == 0 and "Trận đấu vẫn chưa bắt đầu." or "Trận đấu đang được tiến hành."
			tbSay = 
			{
				"<dec><npc>"..szMsg.."Thời gian thi đấu như sau:<enter>"..huashanqunzhan_drawtable(tbWorld),
			}
		elseif nState == -2 then
			local tbMacthMission	= tbReadyMission.tbRef
			
			local szWinerName		= tbMacthMission:GetMissionS(tbMacthMission.tbMissionS.WINER_INDEX)
			local szMsg				= (szWinerName and szWinerName ~= "")  and format("Người chiến thắng: <color=yellow>%s<color>", szWinerName) or "Trận này không có Người chiến thắng"
			
			tbSay = 
			{
				format("<dec><npc>Trận %s đã phân thắng bại, %s", tbMacthMission.szMatchName, szMsg),
				
			}
		elseif nState == nil then
			tbSay = 
			{
				"<dec><npc>Người chơi cấp trên 50 đã nạp thẻ mới có thể tham gia Hoa Sơn Đại Chiến. Cấp từ 50 đến 119 có thể tham gia Hoa Sơn Đại Chiến trung cấp; cấp 120 trở lên có thể tham gia Hoa Sơn Đại Chiến cao cấp. Ngươi chưa đủ đẳng cấp để tham gia.",
			}
		end		
	elseif nStep == 2 then
		if GetCash() < tbReadyMission.nMoney then
			return Say(format("Phí báo danh là %d lượng, ngân lượng trên người không đủ.", tbReadyMission.nMoney), 0)
		end
		
		
		if tbReadyMission == nil then
			return Say("Đẳng cấp chưa đủ 50, không thể tham gia báo danh.", 0)
		else
			return huashanqunzhan_SignUpStep(tbReadyMission)
		end
	end
	
	if  huashanqunzhan_CheckGetAward(tbReadyMission.tbRef) then
		tinsert(tbSay,2,"Phần thưởng cho người chiến thắng./huashanqunzhan_GetAward")
	end
	
	tinsert(tbSay, "Kết thúc đối thoại/OnCancel")
	CreateTaskSay(tbSay)
end


function huashanqunzhan_SignUpStep(tbMission)
	local nState = tbMission:CheckMathState()
	if nState == 1 then
		tbMission:GotoReadyPlace()
	elseif nState == 0 then
		Say("Trận đấu vẫn chưa bắt đầu.", 0)
	elseif nState == -1 then
		Say("Trận đấu đang tiến hành, xin đợi đến trận sau.", 0)
	elseif nState == -2 then
		
		local tbMacthMission	= tbMission.tbRef
		local szWinerName		= tbMacthMission:GetMissionS(tbMacthMission.tbMissionS.WINER_INDEX)
		local szMsg				= szWinerName and format("Người chiến thắng: <color=yellow>%s<color>", szWinerName) or "Trận này không có Người chiến thắng"
		local tbSay = 
		{
			format("<dec><npc>Trận %s đã phân thắng bại, %s", tbMacthMission.szMatchName, szMsg),
			"Kết thúc đối thoại/OnCancel"
		}
		CreateTaskSay(tbSay)
	end
	
end

function huashanqunzhan_GetAward()
	if CalcFreeItemCellCount() < 20 then
		return Say("Túi hành trang đã đầy, hãy dọn dẹp hành trang để bảo đảm an toàn cho vật phẩm.",0)
	end
	local tbAward = 
	{
		{szName="Lam Thủy Tinh", tbProp={4, 238, 1, 1, 0, 0}, nCount = 2},
		{szName="Lục Thủy Tinh", tbProp={4, 240, 1, 1, 0, 0}, nCount = 2},
		{szName="Tử Thủy Tinh", tbProp={4, 239, 1, 1, 0, 0}, nCount = 2},
		{szName="Tinh Hồng Bảo Thạch", tbProp={4, 353, 1, 1, 0, 0}, nCount = 12},
		{szName="Võ Lâm Mật Tịch", tbProp={6, 1, 26, 1, 0, 0}},
		{szName="Tẩy Tủy Kinh", tbProp={6, 1, 22, 1, 0, 0}},
	}
	local nCount = GetTask(huashanqunzhan.TSK_Winer)
	
	tinsert(tbAward, { nJxb = 90000 * nCount})
	
	tbAwardTemplet:GiveAwardByList(tbAward, "Lôi Đài Hoa Sơn Đại Chiến")
	SetTask(huashanqunzhan.TSK_Winer, 0)
end


function huashanqunzhan_CheckGetAward(tbMission)
	local nState = tbMission:GetMissionState()
	local nPlayerMathId = GetTask(tbMission.TSK_MatchId)
	local nMathId = tbMission:GetMissionV(tbMission.tbMissionV.MATCH_ID)
	if nPlayerMathId == nMathId and nState == 2 and GetTask(tbMission.TSK_Winer) > 0 then
		
		return 1
	end
	return nil
end

function OnCancel()
	
end




function huashanqunzhan_drawtable(tbWord)
	local nLen = 0
	local str = ""
	for _, tb2 in tbWord do
		for _, sz in tb2 do
			if sz and nLen < strlen(sz) then
				nLen = strlen(sz)
			end
		end
	end
	for _, tb2 in tbWord do
		local str_space
		for j, sz in tb2 do
			if sz ~= "-" or ( sz == "-" and j==1 )then
				str = str.."|"
			else
				str = str.."-"
			end
			 str_space = sz == "-" and "-" or " "
			str = str..strfill_center(sz,nLen, str_space)
		end
		str = str.."|"
	
		str = str.."<enter>"
	end
	return str
end
