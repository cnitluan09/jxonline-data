-- 黄河源头迷宫 宝箱 昆仑出师任务
-- byÊºDan_Deng(2003-07-31)

function main()
	UTask_kl = GetTask(9)
	if (UTask_kl == 60*256+20) then
		if ((HaveItem(11) == 1) and (HaveItem(12) == 1) and (HaveItem(13) == 1) and (HaveItem(14) == 1) and (HaveItem(15) == 1)) then
			DelItem(11)
			DelItem(12)
			DelItem(13)
			DelItem(14)
			DelItem(15)
			AddEventItem(16)
			AddNote("Phái lấy Ngũ Sắc Thạch ")
			Msg2Player("Bạn dùng 5 chiếc chìa khóa treo phía trên để mở rương lấy Ngũ Sắc Thạch ")
		else
			Talk("Không có 5 chiếc chìa khóa kia, bạn không thể mở được rương để lấy đá ")
		end
	else
		Talk(1,"","Bảo rương này đã khóa rồi")
	end
end;
