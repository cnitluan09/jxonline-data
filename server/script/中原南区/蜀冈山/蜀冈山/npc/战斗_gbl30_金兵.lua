-- 蜀冈山 战斗NPC 金兵 丐帮30级任务
-- byÊºDan_Deng(2003-07-28)

function OnDeath()
	UTask_gb = GetTask(8);
	if (UTask_gb == 30*256+20) then			--30级任务中
		SetTask(8,30*256+30)
		AddNote("Đánh bại quân Kim mai phục, các đệ tử Cái Bang vốn mất tích đều bị quân Kim mai phục bắt đi. ")
		Msg2Player("Đánh bại quân Kim mai phục, các đệ tử Cái Bang vốn mất tích đều bị quân Kim mai phục bắt đi. ")
	end
end;
