-- 点苍山 战斗NPC 土匪（翠烟门30级任务）
-- byÊºDan_Deng(2003-07-26)

function OnDeath()
	UTask_cy = GetTask(6)
	if (UTask_cy == 30*256+20) and (random(0,100) < 50) then				-- 30级任务中，50%机率
		SetTask(6,30*256+30)
		AddNote("Đã cứu cháu gái của Đoạn Hoa Nông từ tay tên thổ phỉ ở Điểm Hương sơn. ")
		Msg2Player("Đã cứu cháu gái của Đoạn Hoa Nông từ tay tên thổ phỉ ở Điểm Hương sơn. ")
	end
end;
