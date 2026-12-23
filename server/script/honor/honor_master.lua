-------------------------------------------------------------------------
-- FileName		:	honor_master.lua
-- Author		:	zhangyifan
-- CreateTime	:	2009-05-12
-- Desc			:   排名npc
-------------------------------------------------------------------------

Include( "\\script\\honor\\honor_head.lua" )
Include( "\\script\\task\\system\\task_string.lua" )
Include("\\script\\lib\\awardtemplet.lua")


tbHonor_Sys_2009.nHonor_QuestTime_Task = 2599
tbHonor_Sys_2009.nHonor_QuestChance_Task = 2600 -- 0 没有答题机会了, 1 有一次答题机会, 2 有两次答题机会两, 3 没接任务, 4答对问题可以领奖了 

tbHonor_Sys_2009.tbMasterContent = 
{
	strTalk1 = "<dec><npc>Ta là đường chủ ở đây, nơi đây đặt những bức điêu khắc của thập đại cao thủ đương đại. Ngươi có thể tùy ý tham quan nhưng không được làm hư hỏng bất cứ thứ gì trong đó. Ngoài ra tại đây có 1 nhiệm vụ nhỏ, ngươi có muốn tham gia không?",
	strTalk2 = "<dec><npc>Nơi đây được gọi là Danh Nhân Đường và cũng là nơi vinh danh các đại cao thủ trong võ lâm, chỉ cần được thế gian công nhận là cao thủ thì ở nơi đây sẽ có một bức tượng mà các nhân sỹ khác phải ao ước.",
	strTalk3 = "<dec><npc>Nhiệm vụ này rất đơn giản, ngươi đi quan sát những bức tượng kia là ai rồi quay trở về đây tìm ta, ta sẽ hỏi một số câu. Trả lời đúng thì phần thưởng sẽ thuộc về ngươi!",
	strTalk4 = "<dec><npc>Ngươi đi nhanh thế? Đã chuẩn bị xong chưa?",
	strTalk5 = "<dec><npc>Hôm nay ngươi có <color=green>%d<color> cơ hội trả lời câu hỏi <enter>Trong bảng xếp hạng giang hồ <color=yellow>%s<color> người thứ<color=yellow>%d<color> là ai?",
	strTalk6 = "<dec><npc>Hôm nay đã trả lời câu hỏi này rồi, xin đợi ngày mai hãy tiếp tục.",
	strTalk7 = "<dec><npc>Chúc mừng câu trả lời đúng!",
	strTalk8 = "<dec><npc>Thật đáng tiếc! Câu trả lời không chính xác, ngày mai hãy đến lại nhé!",
	strTalk9 = "<dec><npc>Chúc mừng đại hiệp đã đoán đúng câu hỏi! Nhưng hành trang không đủ chỗ, xin mời để thừa  <color=green>3<color> ô trống trong hành trang rồi đến nhận lại nhé!",
	strSelect1 = "Xin hỏi đây là nơi nào?/#tbHonor_Sys_2009:master_introduce()",
	strSelect2 = "Ta muốn nhận nhiệm vụ/#tbHonor_Sys_2009:master_quest()",
	strSelect3 = "Câu hỏi thật đơn giản, ta đi xong về ngay./#tbHonor_Sys_2009:accept_quest()",
	strSelect4 = "Đã chuẩn bị xong/#tbHonor_Sys_2009:doing_quest()",
	strReturn = "Ta còn một số vấn đề cần hỏi/#tbHonor_Sys_2009:master_main()",
	strCancel1 = "Kết thúc đối thoại/#tbHonor_Sys_2009:master_onCancel()",
	strCancel2 = "Bây giờ ta có chút việc bận, sẽ quay lại sau./#tbHonor_Sys_2009:master_onCancel()",
	strCancel3 = "Ta còn một số việc khác, sẽ quay lại sau./#tbHonor_Sys_2009:master_onCancel()",
	strCancel4 = "Ta vẫn chưa chuẩn bị xong./#tbHonor_Sys_2009:master_onCancel()",
}

tbHonor_Sys_2009.tb_reward = 
{
    {
        {szName = "Tiên Thảo Lộ ", tbProp={6, 1, 71, 1, 0, 0}, nCount = 3, nBindState = -2}
    }
}
	

function main()
	tbHonor_Sys_2009:master_main()
end

function tbHonor_Sys_2009:master_main()
	local tbTalk = {};
	tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strTalk1;
	tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strSelect1;
	tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strSelect2;
	tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strCancel1;
	CreateTaskSay(tbTalk);
end

function tbHonor_Sys_2009:master_introduce()
	local tbTalk = {};
	tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strTalk2;
	tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strReturn;
	tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strCancel1;
	CreateTaskSay(tbTalk);
end

function tbHonor_Sys_2009:master_quest()
	self:reset_task();
	
	local nQuestChance = GetTask(self.nHonor_QuestChance_Task);
	
	local tbTalk = {};
	
	if (nQuestChance == 3) then
		tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strTalk3;
		tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strSelect3;
		tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strCancel2;
	elseif (nQuestChance == 1 or nQuestChance == 2) then
		tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strTalk4;
		tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strSelect4;
		tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strCancel3;
	elseif (nQuestChance == 4) then
		self:give_reward();
		return
	else
		tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strTalk6;
		tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strCancel1;
	end
	
	CreateTaskSay(tbTalk);
end

function tbHonor_Sys_2009:accept_quest()
	self:reset_task();
	SetTask(self.nHonor_QuestChance_Task, 2);
end

function tbHonor_Sys_2009:doing_quest()
	self:reset_task();
	
	local nQuestChance = GetTask(self.nHonor_QuestChance_Task);
	
	if (nQuestChance == 2 or nQuestChance == 1) then
        local tbTalk = {};
		local tbLadder;
		local nLimit = 100;
	
		repeat
		    local nPos = random(1,getn(self.tbHonor_Ladder_List));
		    tbLadder = self.tbHonor_Ladder_List[nPos];
		    nLimit = nLimit - 1;
		until tbLadder.nCount ~= 0 or nLimit <= 0
		
		local nTotal = tbLadder.nCount;

		if (nTotal == 0) then
		    return
		end
		
		local nTotalSelection = min(nTotal, 4);

		local nRightIdx = random(1, nTotalSelection);

		local i = 1;
		local k = 1;
		local tbSelect = {};
		while i <= nTotalSelection do
		    local nPos = random(1, nTotal);
		    local bNewPos = 1;

	        for k = 1, nTotalSelection do
	            if(nPos == tbSelect[k])then
	                bNewPos = 0;
	            end
	        end
	        if bNewPos == 1 then
	            tbSelect[i] = nPos;
	            if (i == nRightIdx)then
	                tbTalk[1] = format(self.tbMasterContent.strTalk5, nQuestChance, tbLadder.strName, nPos);
	                tbTalk[i + 1] = format("%s/#tbHonor_Sys_2009:right_answer()", tbLadder.tbLadder[nPos].strPlayerName);
	            else
	                tbTalk[i + 1] = format("%s/#tbHonor_Sys_2009:wrong_answer()", tbLadder.tbLadder[nPos].strPlayerName);
	            end
	            i = i + 1;
	        end
		end
		tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strCancel4;
        CreateTaskSay(tbTalk);
	end
	
end

function tbHonor_Sys_2009:right_answer()
	self:reset_task();
    local nQuestChance = GetTask(self.nHonor_QuestChance_Task);
	
	if (nQuestChance == 2 or nQuestChance == 1) then
		SetTask(self.nHonor_QuestChance_Task, 4);
		local tbTalk = {};
		if (CalcFreeItemCellCount() >= 3) then
		    tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strTalk7;
		    self:give_reward();
        else
            tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strTalk9;
		end

	    tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strCancel1;
        CreateTaskSay(tbTalk);
	end
end

function tbHonor_Sys_2009:wrong_answer()
    self:reset_task();
    local nQuestChance = GetTask(self.nHonor_QuestChance_Task);
    
    if (nQuestChance == 2) then
        SetTask(self.nHonor_QuestChance_Task, 1);
        self:doing_quest()
        return
    end
    
    local tbTalk = {};
	SetTask(self.nHonor_QuestChance_Task, 0);
    tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strTalk8;
	tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strCancel1;
    CreateTaskSay(tbTalk);
end

function tbHonor_Sys_2009:give_reward()
    self:reset_task();

	local nQuestChance = GetTask(self.nHonor_QuestChance_Task);

	if (nQuestChance == 4) then
	    if (CalcFreeItemCellCount() < 3) then
	        local tbTalk = {};
	        tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strTalk9;
	        tbTalk[getn(tbTalk)+1] = self.tbMasterContent.strCancel1;
            CreateTaskSay(tbTalk);
        else
            tbAwardTemplet:GiveAwardByList(self.tb_reward, "Honor System Answer Reward");
	        SetTask(self.nHonor_QuestChance_Task, 0);
	    end
	end
end

function tbHonor_Sys_2009:reset_task()
    local nQuestTime = GetTask(self.nHonor_QuestTime_Task);
	local nQuestChance = GetTask(self.nHonor_QuestChance_Task);
	local nCurTime = tonumber(GetLocalDate("%Y%m%d"));
	
	if (nQuestTime ~= nCurTime) then
	    nQuestTime = nCurTime;
	    nQuestChance = 3; -- 没接任务状态
	    SetTask(self.nHonor_QuestTime_Task, nQuestTime);
	    SetTask(self.nHonor_QuestChance_Task, nQuestChance);
	end
end

function tbHonor_Sys_2009:master_onCancel()

end