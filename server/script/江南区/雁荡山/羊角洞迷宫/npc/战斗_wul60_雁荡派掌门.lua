-- 雁荡山羊角洞迷宫 战斗NPC 大BOSS01（五毒出师任务）
-- byÊºDan_Deng(2003-08-05)

function OnDeath()
	UTask_wu = GetTask(10)
	if (UTask_wu == 60*256+20) and (HaveItem(222) == 0) and (random(0,99) < 50) then
		AddEventItem(222)
		AddNote("Bạn đánh bại được tên đầu lĩnh của Nhạn Đãng phái, lấy lại Từ Độc Chu cho Ngũ Độc Giáo ")
		Msg2Player("Bạn đánh bại được tên đầu lĩnh của Nhạn Đãng phái, lấy lại Từ Độc Chu cho Ngũ Độc Giáo ")
	end
end;
