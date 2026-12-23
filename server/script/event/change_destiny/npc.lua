IncludeLib("ITEM")
Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\event\\change_destiny\\head.lua");

function main()
	return tbChangeDestiny:talk()
end

function callBack_giveZhenDan_sure(nCount)
	return tbChangeDestiny:giveZhenDan_sure(nCount)
end


-- 加载NPC
function tbChangeDestiny:addNpc() 

--	if tonumber(GetLocalDate("%Y%m%d")) > self.nCloseDate then
--		 return 
--	end
	-- L2TH OFF
	for i=1,getn(self.tbNpcPos) do
		npcindex = AddNpc(self.nNpcResIdx, 1, SubWorldID2Idx(self.tbNpcPos[i][1]), self.tbNpcPos[i][2] * 32, self.tbNpcPos[i][3] * 32);
		if npcindex > 0 then
			SetNpcScript(npcindex, "\\script\\event\\change_destiny\\npc.lua");
		end
	end
	
end

-- 检查基本的参与条件
function tbChangeDestiny:checkBaseCondition()
	
--	if self:isCarryOn() ~= 1 then
--		CreateTaskSay({"<dec><npc>大侠来晚了一步，老夫正打算回乡种田了。", "真是遗憾啊，您老多多保重。/Cancel"});
--		return 0;
--	end
	
	if self:canJoin() ~= 1 then
		CreateTaskSay({"<dec><npc>Đại hiệp có công lực chưa đủ thâm hậu, môn pháp tu hành nghịch thiên này không dễ tu luyện đâu.", "Thì ra là vậy, đa tạ cao nhân chỉ điểm/Cancel"});
		return 0;
	end
	
	return 1;
end

-- NPC对话
function tbChangeDestiny:talk() 
	
	if self:checkBaseCondition() ~= 1 then
		return
	end
	
	if self.bDeBug == 1 then
		Msg2Player("*************************")
		Msg2Player(format("DayGiveCount:%d  DayGiveDate:%d", self:getTask(self.nTask_ZhenDan_GiveCount), self:getTask(self.nTask_ZhenDan_GiveDate)));
		Msg2Player(format("TotalGive:%d  Receive:%d  Used:%d", self:getTask(self.nTask_ZhenDan_TotalCount), self:getTask(self.nTask_GaiMing_HasReceive), self:getTask(self.nTask_GaiMing_HasUsed)));
		Msg2Player(format("Mission%d: %d	%d", self.nMissionID_Battle, self:getMissionInfo(self.nMissionID_Battle)));
		Msg2Player(format("Mission%d: %d	%d", self.nMissionID_NieShiChen, self:getMissionInfo(self.nMissionID_NieShiChen)));
		Msg2Player(format("Mission%d: %d	%d", self.nMissionID_WaterThief, self:getMissionInfo(self.nMissionID_WaterThief)));
		Msg2Player(format("Mission%d: %d	%d", self.nMissionID_Killer, self:getMissionInfo(self.nMissionID_Killer)));
		Msg2Player(" ")
	end
	
	CreateTaskSay({
		"<dec><npc>Vị đại hiệp này có duyên với ta, lão phu không giấu diếm gì ngươi. Ta có biết một môn pháp tu luyện nghịch thiên hành, đại hiệp có hứng thú tìm giúp ta <color=green>180<color> viên <color=green>thần nông chân đơn<color> và giao cho lão phu. Ta sẽ truyền món nghề này cho ngươi. Lão chỉ dừng tại đây nữa tháng, đại hiệp hãy nhanh chân lên nhé.", 
		"Ta đã tìm được một số thần nông chân đơn, xin mời lão nhận lấy./#tbChangeDestiny:giveZhenDan()",
		"Xin hỏi ta đã nộp đủ thần nông chân đơn chưa?/#tbChangeDestiny:queryTotalCount()",
--		"请问如何得到神农真丹？/#tbChangeDestiny:zhenDanTask()",
		"Ta đã hoàn thành theo yêu cầu của lão, có thể dạy ta môn pháp này được không?/#tbChangeDestiny:awardGaiMingJue()",
		"Được rồi, để ta thử xem./Cancel",
		});
end

-- 上交神农真丹
function tbChangeDestiny:giveZhenDan()
	
	if self:checkBaseCondition() ~= 1 then
		return
	end
	
	local nGiveDate   = self:getTask(self.nTask_ZhenDan_GiveDate);
	local nGiveCount  = self:getTask(self.nTask_ZhenDan_GiveCount);
	local nTotalCount = self:getTask(self.nTask_ZhenDan_TotalCount);
	local nDate 	  = floor(FormatTime2Number(GetCurServerTime())/10000);	-- 当前日期

	if nDate ~= nGiveDate then
		nGiveDate  = nDate;
		nGiveCount = 0; 
		self:setTask(self.nTask_ZhenDan_GiveDate,   nGiveDate);
		self:setTask(self.nTask_ZhenDan_GiveCount,  nGiveCount);
	end
	
	if nTotalCount >= self.nLimit_TotalGive then
		CreateTaskSay({"<dec><npc>Đại hiệp đã hoàn thành yêu cầu của lão rồi, không cần phải nộp thêm thần nông chân đơn nữa đâu!", "Được rồi./Cancel"});
		return
	end
	
	if nGiveCount >= self.nLimit_DayGive then
		CreateTaskSay({format("<dec><npc>Hôm nay đại hiệp đã nộp cho lão %d Thần Nông Chân Đơn rồi, đợi ngày mai hãy quay lại nhé!", self.nLimit_DayGive), "Được rồi./Cancel"});
		return 
	end
	
	GiveItemUI("Nộp Thần Nông Chân Đơn", format("Mỗi ngày nhiều nhất chỉ nộp được %d viên Thần Nông Chân Đơn, hôm nay đại hiệp đã nộp %d viên rồi.", self.nLimit_DayGive, nGiveCount), "callBack_giveZhenDan_sure", "Cancel", 1);
end

-- 核实上交神农真丹
function tbChangeDestiny:giveZhenDan_sure(nCount)
	
	if self:checkBaseCondition() ~= 1 then
		return
	end
	
	if nCount <= 0 then
		CreateTaskSay({"<dec><npc>Đại hiệp đang đùa ta à, lão phu vẫn chưa thấy đại hiệp nộp vật phẩm gì cả.", "He he./Cancel"});
		return 
	end
	
	for i = 1, nCount do
		local nItemidx = GetGiveItemUnit(i);
		local g, d, p = GetItemProp(nItemidx);
		if (g ~= self.tbItem_ShenLongZhenDan[1] or d ~= self.tbItem_ShenLongZhenDan[2] or p ~= self.tbItem_ShenLongZhenDan[3]) then
			CreateTaskSay({"<dec><npc>Đại hiệp không cần nộp vật phẩm gì khác, chỉ cần đưa ta <color=yellow> Thần Nông Chân Đơn <color> là được rồi.", "Được rồi./Cancel"});
			return 
		end
	end
	
	local nGiveDate   = self:getTask(self.nTask_ZhenDan_GiveDate);
	local nGiveCount  = self:getTask(self.nTask_ZhenDan_GiveCount);
	local nTotalCount = self:getTask(self.nTask_ZhenDan_TotalCount);
	local nDate 	  = floor(FormatTime2Number(GetCurServerTime())/10000);	-- 当前日期

	if nDate ~= nGiveDate then
		nGiveDate  = nDate;
		nGiveCount = 0; 
		self:setTask(self.nTask_ZhenDan_GiveDate,   nGiveDate);
		self:setTask(self.nTask_ZhenDan_GiveCount,  nGiveCount);
	end
	
	local nCanGive = self.nLimit_DayGive - nGiveCount;
	
	if nCount > nCanGive or nCanGive <= 0 then
		CreateTaskSay({format("<dec><npc>Hôm nay đại hiệp chỉ cần đưa ta %d viên Thần Nông Chân Đơn là được, không cần nhiều hơn đâu.", nCanGive), "Được rồi./Cancel"});
		return 
	end
	
	local nCanGive_Total = self.nLimit_TotalGive - nTotalCount;
	
	if nCount > nCanGive_Total or nCanGive_Total <= 0 then
		CreateTaskSay({format("<dec><npc>Đại hiệp chỉ cần nộp cho ta %d Thần Nông Chân Đơn là đã hoàn thành yêu cầu của ta rồi, không cần nhiều hơn đâu.", nCanGive_Total), "Được rồi./Cancel"});
		return 
	end
	
	for i = 1, nCount do
		local nItemidx = GetGiveItemUnit(i);
		RemoveItemByIndex(nItemidx)
	end;

	nGiveCount  = nGiveCount  + nCount;
	nTotalCount = nTotalCount + nCount;
	
	self:setTask(self.nTask_ZhenDan_GiveDate,   nGiveDate);
	self:setTask(self.nTask_ZhenDan_GiveCount,  nGiveCount);
	self:setTask(self.nTask_ZhenDan_TotalCount, nTotalCount);
	
	local szMsg = format("[ChangeDestiny]GiveZhenDan: %s give %d ZhenDan On %d. Now the DayCount is %s and TotalCount is %s.",GetName(), nCount, nGiveDate, nGiveCount, nTotalCount);
	WriteLog(szMsg);
	
	CreateTaskSay({format("<dec><npc>Hôm nay đại hiệp đã nộp cho ta %d viên Thần Nông Chân Đơn rồi, tổng cộng đã nộp %d, chỉ cần đại hiệp không ngừng nỗ lực sau này sẽ thành công nhanh mà.", nGiveCount, nTotalCount), "Ta sẽ trở lại sau./Cancel"});
end

-- 查询缴纳了多少神农真丹
function tbChangeDestiny:queryTotalCount()
	
	if self:checkBaseCondition() ~= 1 then
		return
	end
	
	local nTotalCount = self:getTask(self.nTask_ZhenDan_TotalCount);
	
	if nTotalCount >= self.nLimit_TotalGive then
		CreateTaskSay({"<dec><npc>Chúc mừng đại hiệp, đại hiệp đã hoàn thành yêu cầu của lão phu rồi!", "Thật không lão? Thật là không dễ dàng gì đạt được!/Cancel"});
		return
	else
		CreateTaskSay({format("<dec><npc>Đại hiệp đã nộp cho lão %d Thần Nông Chân Đơn rồi, chỉ cần sự cố gắng thì nhất định sẽ đạt được thỏa nguyện.", nTotalCount), "Ta sẽ cố gắng nỗ lực!/Cancel"});
		return
	end
	
end

-- 发放逆天改命诀
function tbChangeDestiny:awardGaiMingJue()
	
	if self:checkBaseCondition() ~= 1 then
		return
	end
	
	local nTotalCount = self:getTask(self.nTask_ZhenDan_TotalCount);
	local nHasAward	  = self:getTask(self.nTask_GaiMing_HasReceive);
	
	if nTotalCount < self.nLimit_TotalGive then
		CreateTaskSay({"<dec><npc>Làm người phải có lòng trung thực, không dễ gì lừa được lão phu đâu.", "Ta chỉ đùa ngươi thôi, đừng tưởng thật nhé!/Cancel"});
		return
	end
	
	if nHasAward ~= 0 then
		CreateTaskSay({"<dec><npc>Lão phu bình sinh rất ghét bọn tiểu nhân có lòng tham vô đáy, không phải ngươi đã nhận rồi hay sao?", "Lão phu giáo huấn chí phải, vãn bối biết lỗi rồi!/Cancel"});
		return
	end
	
	local free = FindFreeRoomByWH(1, 1)
	if (free ~= 1) then
		CreateTaskSay({"<dec><npc>Hành trang không đủ ô trống, xin mời sắp xếp hành trang rồi quay trở lại nhé.", "Được rồi./Cancel"});
		return
	end
	
	local item = AddItem(self.tbItem_GaiMingJue[1],self.tbItem_GaiMingJue[2],self.tbItem_GaiMingJue[3],1,0,0)
	if (item == 0) then
			WriteLog(format("[ChangeDestiny]Failed to give GaiMingJue to %s", GetName()));
			CreateTaskSay({"<dec><npc>Ta cảm nhận có gì không ổn, vật phẩm tuyệt thế này tạm thời không thể giao phó cho ngươi được.", "Tại sao?/Cancel"});
			return
	else
--			ITEM_SetExpiredTime(item, self.nCloseDate, 235959)
			SyncItem(item)
			SetItemBindState(item, -2)

			self:setTask(self.nTask_GaiMing_HasReceive, 1);
			WriteLog(format("[ChangeDestiny]Give GaiMingJue to %s", GetName()))
			CreateTaskSay({"<dec><npc>Đây là phần thưởng cho ngươi! Từ nay về sau ngươi hãy cố rèn luyện võ công để không phụ lòng lão phu nhé.", "Đa tạ tiền bối!/Cancel"});
			return
	end
end

-- 神农真丹任务
function tbChangeDestiny:zhenDanTask()
	
	if self:checkBaseCondition() ~= 1 then
		return
	end
	
	local nTotalCount = self:getTask(self.nTask_ZhenDan_TotalCount);
	
	if nTotalCount >= self.nLimit_TotalGive then
		CreateTaskSay({"<dec><npc>Đại hiệp đã hoàn thành yêu cầu của lão phu rồi, vật phẩm thần nông chân đơn này ta không cần thêm nữa đâu.", "Ta đã hiểu rồi!/Cancel"});
		return
	end
	
	CreateTaskSay({
		"<dec><npc>Lão phu tuổi ta đã cao, có những việc muốn mà không làm được, đại hiệp có muốn giúp lão phu một phen không, thần nông chân đơn này là tặng phẩm nếu ngươi giúp ta.",
		"Tiền bối quá lời rồi, đây là việc ta cần làm, xin lão phu cứ giao phó!/#tbChangeDestiny:zhenDanTask_accepte()",
		"Những việc tiền bối giao phó ta đã làm xong rồi./#tbChangeDestiny:zhenDanTask_delivery()",
		"Tại hạ đã rõ rồi./Cancel",
		});
	
end

-- 神农真丹任务 接受任务
function tbChangeDestiny:zhenDanTask_accepte()
	
	if self:checkBaseCondition() ~= 1 then
		return
	end
	
	CreateTaskSay({
		"<dec><npc>Ta đây có một số nhiệm vụ, phiền đại hiệp một phen.",
		format("Tại hạ muốn nhận nhiệm vụ “3000 điểm tích lũy Tống Kim”./#tbChangeDestiny:zhenDanTask_accepte_hand(%d)", self.nMissionID_Battle),
		format("Tại hạ muốn nhận nhiệm vụ “Đánh bại Nhiếp Thí Trần”./#tbChangeDestiny:zhenDanTask_accepte_hand(%d)", self.nMissionID_NieShiChen),
		format("Tại hạ muốn nhận nhiệm vụ “Đánh bại Thủy Tặc đầu lĩnh”./#tbChangeDestiny:zhenDanTask_accepte_hand(%d)", self.nMissionID_WaterThief),
		format("Tại hạ muốn nhận nhiệm vụ “Đả bại tứ đại sát thủ”./#tbChangeDestiny:zhenDanTask_accepte_hand(%d)", self.nMissionID_Killer),
		"Có một số nhiệm vụ hơi khó, xin hãy để tại hạ có thời gian chuẩn bị./Cancel",
		});
end

-- 神农真丹任务 处理接受申请
function tbChangeDestiny:zhenDanTask_accepte_hand(nMissionID)
	
	if self:checkBaseCondition() ~= 1 then
		return
	end
	
	local nMissionStep, nMissionDate = self:getMissionInfo(nMissionID);
	local nDate = floor(FormatTime2Number(GetCurServerTime())/10000);	-- 当前日期
	
	if nMissionStep ~= self.nStep_free then
		CreateTaskSay({format("<dec><npc>Đại hiệp đã nhận nhiệm vụ rồi, xin hãy cố gắng hoàn thành nhiệm vụ. Mục tiêu nhiệm vụ của đại hiệp là: <color=green>%s<color>, hoàn thành xong thu được <color=green>%d<color> viên Thần Nông Chân Đơn!", self.tbMissionInfo[nMissionID][2], self.tbMissionInfo[nMissionID][1]), "Được rồi./Cancel"});
		return
	end
	
	if nMissionDate == nDate then
		CreateTaskSay({"<dec><npc>Đại hiệp hôm nay đã hoàn thành loại nhiệm vụ này rồi, ngày mai quay lại nhé!", "Được rồi./Cancel"});
		return
	end
	
	self:setMissionInfo(nMissionID, self.nStep_accepted , nMissionDate);
	CreateTaskSay({format("<dec><npc>Mục tiêu nhiệm vụ của đại hiệp là: <color=green>%s<color>, hoàn thành xong thu được <color=green>%d<color> Thần Nông Chân Đơn!", self.tbMissionInfo[nMissionID][2], self.tbMissionInfo[nMissionID][1]), "Ta sẽ lên đường ngay!/Cancel"});
	Msg2Player(self.tbMissionInfo[nMissionID][3]);
end

-- 神农真丹任务 交付任务
function tbChangeDestiny:zhenDanTask_delivery()
	
	if self:checkBaseCondition() ~= 1 then
		return
	end
	
	CreateTaskSay({
		"<dec><npc>Đại hiệp quả nhiên không làm ta thất vọng, ngươi đã hoàn thành nhiệm vụ nào rồi?",
		format("Tại hạ đến giao nhiệm vụ “3000 điểm tích lũy Tống Kim”./#tbChangeDestiny:zhenDanTask_delivery_hand(%d)", self.nMissionID_Battle),
		format("Tại hạ đến giao nhiệm vụ “Đánh bại Nhiếp Thí Trần”./#tbChangeDestiny:zhenDanTask_delivery_hand(%d)", self.nMissionID_NieShiChen),
		format("Tại hạ đến giao nhiệm vụ “Đánh bại Thủy Tặc đầu lĩnh”./#tbChangeDestiny:zhenDanTask_delivery_hand(%d)", self.nMissionID_WaterThief),
		format("Tại hạ đến giao nhiệm vụ “Đả bại tứ đại sát thủ”./#tbChangeDestiny:zhenDanTask_delivery_hand(%d)", self.nMissionID_Killer),
		"Tại hạ nhớ nhầm, tạm thời vẫn chưa xong nhiệm vụ./Cancel",
		});
end

-- 神农真丹任务 处理交付申请
function tbChangeDestiny:zhenDanTask_delivery_hand(nMissionID)
	
	if self:checkBaseCondition() ~= 1 then
		return
	end
	
	local nMissionStep, nMissionDate = self:getMissionInfo(nMissionID);
	local nDate = floor(FormatTime2Number(GetCurServerTime())/10000);	-- 当前日期
	
	if nMissionStep ~= self.nStep_completed then
		CreateTaskSay({"<dec><npc>Ta tuy già nhưng không hay quên đâu, ngươi đừng hòng lừa gạt ta", "Vãn bối biết lỗi rồi./Cancel"});
		return
	end
	
	if nMissionDate == nDate then
		CreateTaskSay({"<dec><npc>Đại hiệp hôm nay đã hoàn thành loại nhiệm vụ này rồi, ngày mai quay lại nhé!", "Được rồi./Cancel"});
		return
	end
	
	local nFree = CalcFreeItemCellCount();
	local nAwardCount = self.tbMissionInfo[nMissionID][1];
	
	if (nFree < nAwardCount) then
		CreateTaskSay({"<dec><npc>Hành trang không đủ ô trống, xin mời sắp xếp hành trang rồi quay trở lại nhé.", "Được rồi./Cancel"});
		return
	end
	
	for i=1,nAwardCount do
		local item = AddItem(self.tbItem_ShenLongZhenDan[1],self.tbItem_ShenLongZhenDan[2],self.tbItem_ShenLongZhenDan[3],1,0,0);
		if (item == 0) then
			WriteLog(format("[ChangeDestiny]Failed to give ShenLongZhenDan to %s", GetName()));
		else
			ITEM_SetExpiredTime(item, self.nCloseDate, 235959)
			SyncItem(item)
			SetItemBindState(item, -2)
			WriteLog(format("[ChangeDestiny]Give ShenLongZhenDan to %s", GetName()))
		end
	end
	 
	self:setMissionInfo(nMissionID, self.nStep_free , nDate);
	CreateTaskSay({"<dec><npc>Đây là phần thưởng của đại hiệp!", "Đa tạ tiền bối!/Cancel"});
end