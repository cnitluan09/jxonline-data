Include("\\script\\event\\change_destiny\\head.lua");

function main(nItemIndex)
	return tbChangeDestiny:onUse(nItemIndex);
end


function tbChangeDestiny:onUse(nItemIndex)
	
--	if self:isCarryOn() ~= 1 then
--		Say("逆天改命诀随风消散了。。。", 0 );
--		return 0;
--	end
	
	if self:canJoin() ~= 1 then
		Say("Chỉ có người chơi chuyển sinh lần 1 có cấp 160 đến 179 mới có thể sử dụng!", 0 );
		return 1;
	end
	
	local nHasAward	= self:getTask(self.nTask_GaiMing_HasReceive);
	local nHasUsed	= self:getTask(self.nTask_GaiMing_HasUsed);
	
	if nHasAward ~= 1 then
		Say("Vật này lai lịch không rõ ràng, tốt nhất là ngươi đừng nên sử dụng.", 0 );
		return 1;
	end
	
	if nHasUsed ~= 0 then
		Say("Vật phẩm này tiềm lực rất mạnh, dùng nhiều sẽ không tốt cho sức khỏe.", 0 );
		return 1;
	end
	
	local nOldSkill = GetSkillMaxLevelAddons();
	local nNewSkill = nOldSkill + self.nLimit_AddSkill;
	
	SetSkillMaxLevelAddons(nNewSkill);
	self:setTask(self.nTask_GaiMing_HasUsed, 1);
	
	local szMsg = format("[ChangeDestiny]Eat GaiMingJue: %s Use GaiMingJue and add skill from %d to %d.",GetName(), nOldSkill, nNewSkill);
	WriteLog(szMsg);
	
	Say(format("Đại hiệp đã sử dụng nghịch thiên cải mệnh quyết, điểm kỹ năng được tăng thêm từ %d đến %d.", nOldSkill, nNewSkill), 0);
	return 0;
end

