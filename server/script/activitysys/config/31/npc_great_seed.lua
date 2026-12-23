function main()
	local nPlayerLevel = GetLevel();
	local nNpcIdx = GetLastDiagNpc();
	
	if (nPlayerLevel < 90) then
		nGetSeedLevel = 1;
	elseif (nPlayerLevel >= 90 and nPlayerLevel < 120) then
		nGetSeedLevel = 2;
	elseif (nPlayerLevel >= 120) then
		nGetSeedLevel = 3;
	end
	local nSeedLevel = GetNpcParam(nNpcIdx, 1)
	
	if  nSeedLevel ~= 4 and nGetSeedLevel~= nSeedLevel then -- 如果级别不对,不能进行拾取
		--这里告诉玩家级别不对,不能拾取
		if (1 == GetNpcParam(nNpcIdx, 1)) then
			Msg2Player("Chỉ có người chơi cấp dưới 90 mới có thể hái quả này!")
		elseif (2 == GetNpcParam(nNpcIdx, 1)) then
			Msg2Player("Loại quả này chỉ từ cấp 90 đến cấp 119 người chơi mới có thể hái được.")
		else
			Msg2Player("Loại quả này người chơi từ cấp 120 trở lên mới có thể hái!")
		end
		return
	elseif nSeedLevel == 4 and nGetSeedLevel ~= 3 then
			Msg2Player("Chỉ có người chơi từ cấp 120 trở lên mới có thể hái quả này!")
			return
	end;
	Msg2Player("Quả vẫn chưa chín, phải đợi 5 phút nữa.")
end;