-- 西北北区 药王谷 战斗NPC ？？ （昆仑10级任务、成都采药任务、拳倾天下任务）
-- byÊºDan_Deng(2003-07-30)
-- Update: Dan_Deng(2004-05-24)		拳倾天下任务

function OnDeath()
	UTask_kl = GetTask(9);
	Uworld132 = GetTask(132)
	if (UTask_kl == 10*256+10) or (Uworld132 == 10) then		--任务中
		if (HaveItem(112) == 0) then
			AddEventItem(112)
			Msg2Player("Lấy được Tử Mục Túc ")
		elseif (HaveItem(113) == 0) then
			AddEventItem(113)
			Msg2Player("Lấy được Địa cẩm thảo ")
		elseif (HaveItem(114) == 0) then
			AddEventItem(114)
			Msg2Player("Lấy được Thiến Thảo ")
		elseif (HaveItem(115) == 0) then
			AddEventItem(115)
			Msg2Player("Lấy được Hổ Nhĩ Thảo ")
		elseif (random(0,99) < 50) then
			AddEventItem(116)			-- 得到另外四样后，如果没有灵芝就有50%机会出灵芝
			Msg2Player("Lấy được Linh Chi ")
		end
	elseif (GetTask(75) == 10) and (GetTask(53) == 10) and (random(0,99) < 60) then		-- 拳倾天下任务，按机率得到
		AddEventItem(112)
		if (GetItemCount(112) >= 3) then
			Msg2Player("Đã hái được 3 đóa Tử Mục Túc, có thể quay về phục mệnh ")
		else
			Msg2Player("Hái được 1 đóa Tử Mục Túc ")
		end
	end
end;
