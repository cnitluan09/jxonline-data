-- 大理城恶霸秘道 战斗NPC ？？？（翠烟门40级任务）
-- byÊºDan_Deng(2003-07-26)

function OnDeath()
	UTask_cy = GetTask(6)
	if (UTask_cy == 40*256+10) and (random(0,100) < 40) then				-- 40%的机率成功
		SetTask(6,40*256+20)
		AddNote("Giải cứu những thiếu nữ bị bắt trong mật đạo, được biết tên ác bá đã mang những người con gái khác đi Điểm Thương sơn rồi. ")
		Msg2Player("Đánh bại trợ thủ của tên ác bá, giải cứu những thiếu nữ bị bắt trong mật đạo, được biết tên ác bá đã mang những người con gái khác đi Điểm Thương sơn rồi. ")
	end
end;
