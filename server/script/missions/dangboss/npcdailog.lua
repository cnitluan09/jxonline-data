Include("\\script\\missions\\dangboss\\dangbaossclass.lua")
Include("\\script\\lib\\composeclass.lua")
Include("\\script\\event\\qingren_jieri\\200902\\event.lua");	
Include("\\script\\global\\pgaming\\configserver\\phanthuonghoatdong.lua")

if not tbDangBossDailog then
	tbDangBossDailog = tbBaseClass:new()
end




function tbDangBossDailog:_init(tbTaskCtrl)
	self.szClassName = "tbDangBossDailog"
	self.tbTask = tbTaskCtrl
	self.nStartDate = 090117
	self.nEndDate = 200218
end

function tbDangBossDailog:IsActDay()
	local nDate = tonumber(GetLocalDate("%y%m%d"))
	--return self.nStartDate <= nDate and nDate <= self.nEndDate
	return 1
end

function tbDangBossDailog:Main()
	--Talk(1, "", "Hoạt động tạm  đóng.")
	--do return end
	--if self:IsOpenModule() ~= 1 then
		--return Talk(1, "", "Hoạt động tạm  đóng.")
	--end
	
	if self:IsActDay() ~= 1 then
		return Talk(1, "", "Hoạt động đã kết thúc.")
	end
	
	local tbSay = 
	{
		"<dec><npc>“Gần đây quan phủ có tổ chức các hoạt động đấu ngưu ở phía bên kia sông, xin hỏi các hạ có muốn sang kia không?",
		format("Ta muốn báo danh tham gia hoạt động đấu ngưu/#%s:DailogSignUp(1)", self.szClassName),
		format("Ta là người thắng cuộc và đến nhận thưởng/#%s:GetAward(1)", self.szClassName),
		format("Ta muốn tìm hiểu hoạt động đấu ngưu/#%s:Explain()", self.szClassName),
		"Ta sẽ quay lại sau!/OnCancel",
		
	}
	
	CreateTaskSay(tbSay)
end

function tbDangBossDailog:Explain(nStep)
	local tbSay = 
	{
		"<dec><npc>Mỗi tối từ 21:00-22:00 hoạt động sẽ bắt đầu. Từ 21:00 người chơi cấp 80 có thể đến đây báo danh, mỗi đợt chỉ được 100 người. Một người sẽ biến thân thành kim ngưu, những người khác sẽ đấu ngưu. Nếu như trong vòng 5 phút đánh bại kim ngưu thì sẽ được thưởng kim ngưu bảo rương. Nếu không thì nhân vật biến thành kim ngưu sẽ được quan phủ trọng thưởng.",
		"Ta đã hiểu rồi/OnCancel",
	}
	
	CreateTaskSay(tbSay)
end


function tbDangBossDailog:DailogSignUp(nStep)
	
	local nMapId = 895
	local nMoney = 0
	
	local nCurMatchId = tbDangBoss:GetMissionV(tbDangBoss.tbMissionV.MATCH_ID, nMapId)
	local nContinueCount = self.tbTask:GetContinueCount(nCurMatchId) + 1
	local nMissionState = tbDangBoss:GetMissionState(nMapId)
	local nPlayerCount = tbDangBoss:GetMSPlayerCount(0, nMapId)
	if nStep == 1 then
		if nMissionState == 2 then
			nMoney = nContinueCount * 1e5
			local tbSay = 
			{
				format("<dec><npc>Thời gian báo danh đã qua, hiện tại phải chi trả %d ngân lượng mới có thể vào. Xác nhận muốn chi trả?", nMoney),
				format("Đương nhiên, ta muốn đi báo thù/#%s:DailogSignUp(2)", self.szClassName),
				"Không cần!/OnCancel",
			}
			return CreateTaskSay(tbSay)
		end
		
	elseif nStep == 2 then
		if nMissionState == 2 then
			nMoney = nContinueCount * 1e5
		end
		
		if GetCash() < nMoney then
			return Talk(1, "", format("Ngân lượng không đủ, cần %d", nMoney))
		end
	end	
	
	if tbDangBoss:IsPlayerEligible() ~= 1 then
		Talk(1, "", format("Cấp %d trở lên và %s mới có thể tham gia", tbDangBoss.nMinLevel, (tbDangBoss.bIsCharged == 1 and "Nộp") or ""))
		return 0
	end
	
	if nMissionState ~= tbDangBoss.READY_STATE and nMissionState ~= tbDangBoss.BATTLE_STATE then
		Talk(1, "", "Rất tiếc thời gian báo danh đã qua. Xin hãy đợi đợt sau")
		return 0
	end
	if nPlayerCount >= tbDangBoss.nMaxPlayerCount then
		Talk(1, "", format("Số người báo danh đã đạt đến %d. Rất tiếc, xin hãy đợi đợt sau", tbDangBoss.nMaxPlayerCount))
		return 0
	end
	
	
	
	local nMapId, nPosX16, nPosY16 = GetWorldPos()
	self.tbTask:SetLastPos(nMapId, nPosX16, nPosY16)
	tbDangBoss:GotoBattlePlace()
end

function tbDangBossDailog:GetAward(nStep, nCurCount)
	local nTotalCount = self.tbTask:GetAwardCount()
	
	if nTotalCount == 0 then
		return Talk(1, "", "Rất tiếc, trong đợt đấu ngưu vừa rồi không phải là người thắng cuộc hoặc đã nhận thưởng rồi.")
	end
	
	if nStep == 1 then
		local tbSay = 
		{
			format("<dec><npc>Hôm nay có thể nhận %d phần thưởng, <color=red>(Nếu như hôm nay không nhận ngày mai sẽ mất đi)<color>Ngươi muốn:", nTotalCount),
			format("Nhận tất cả/#%s:GetAward(2, %d)", self.szClassName, nTotalCount),
			format("Chỉ nhận 1 phần/#%s:GetAward(2, 1)", self.szClassName, 1),
			"Kết thúc đối thoại/OnCancel"
		}
		CreateTaskSay(tbSay)
	elseif nStep == 2 then
		if CalcFreeItemCellCount() >= nCurCount then
			tbAwardTemplet:GiveAwardByList(%PhanThuongNguoiThangCuocDauNguu, "Nhận phần thưởng kim ngưu sinh tồn", nCurCount)
			self.tbTask:PayAwardCount(nCurCount)
		else
			Talk(1, "", format("Hành trang không đủ nhận %d phần thưởng", nTotalCount))
		end
	end	
end

function tbDangBossDailog:IsOpenModule()
	return gb_GetModule("chunjie2009_dangboss")
end

tbDangBossDailog:_init(tbDangBossTaskCtrl)