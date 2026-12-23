-- 雁荡山羊角洞迷宫 战斗NPC 1代弟子（五毒出师任务）
-- byÊºDan_Deng(2003-08-05)

function OnDeath()
	UTask_wu = GetTask(10)
	if ((UTask_wu == 60*256+10) and (HaveItem(222) == 0)) then		-- 在任务中，尚未得到任务物品
		i = GetTaskTemp(48) + random(0,2)			-- 计数器随机加0到2，加到5即可打大BOSS
		if (i >= 5) then
			SetTask(10,60*256+20)
			SetTaskTemp(48,0)
			AddNote("Chưởng môn của Nhạn Đãng phái đã xuất hiện ")
			Msg2Player("Sau khi ngươi giết vô số tên, chưởng môn Nhạn Đãng phái cuối cùng đã xuất hiện ")
		else
			SetTaskTemp(48,i)
			Msg2Player("Bạn giết được một tên đệ tử của Nhạn Đãng phái ")
		end
	end
end;
