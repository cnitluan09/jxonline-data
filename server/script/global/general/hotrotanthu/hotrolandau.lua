
function HoTroLanDau()
	if (GetLevel() > 150) then
		Talk(1,"", "Đẳng cấp của bạn đã vượt quá đẳng cấp hỗ trợ!")
	return end

	if (GetTaskModule(SUPPORT_PLAYER, GetName(), TASKMODULE_NEWBIE) ~= 0) then
		Talk(1,"", "Bạn đã nhận phần thưởng hỗ trợ này từ trước đó rồi!")
	return end

	ST_LevelUp(150 - GetLevel());
	
	-- local tbSupportList = {
		-- {szName="Thần Hành Phù", tbProp={6,1,1266,1,0,0}, nExpiredTime=7*24*60, nBindState=-2},
		-- {szName="Thổ địa phù (sử dụng vô hạn)", tbProp={6,1,438,1,0,0}, nExpiredTime=7*24*60, nBindState=-2},
		-- {szName="Tiên Thảo Lộ", tbProp={6,1,71,1,0,0}, nCount=3, nBindState=-2},
		-- {szName="Tiên Thảo Lộ (đặc biệt)", tbProp={6,1,1181,1,0,0}, nCount=2, nBindState=-2},
	-- };
	-- tbAwardTemplet:GiveAwardByList(tbSupportList, "Hỗ trợ tân thủ lần đầu tham gia vào game");
	SetTaskModule(SUPPORT_PLAYER, GetName(), TASKMODULE_NEWBIE, 1)
end