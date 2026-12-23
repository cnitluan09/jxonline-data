ITEMTYPE = 1; --公共道具
szItem = "Hàn Phong Ngọc"
szEffect = "Giảm tốc độ 7 giây";
nSkillId = 674;
nSkillLevel = 15;
nTime = 7;

function main(nItemID, nNpcIndex)
	
	local nTargetPlayerIndex = NpcIdx2PIdx(nNpcIndex)
	if nTargetPlayerIndex == 0 then
		Msg2Player("Đạo cụ này chỉ có thể sử dụng đối với người chơi!");
		return 1
	end
	
	local szSelfName = GetName()
	local szTargetName = GetNpcName(nNpcIndex)
	local szItemName = GetItemName(nItemID)
	
	local nOldPlayerIndex = PlayerIndex
	
	PlayerIndex = nTargetPlayerIndex
	AddSkillState(nSkillId, nSkillLevel, 0, nTime * 18)
	Msg2Player(format("%s sử dụng với ngươi rồi :%s!", szSelfName, szItemName));
	PlayerIndex = nOldPlayerIndex
	
	Msg2Player(format("Ngươi đối với mục tiêu:%s sử dụng :%s!", szTargetName, szItemName));
	
	return 0
end