-- 随机宝箱物品（随机获得一样物品）
-- By: Dan_Deng(2004-06-01)

function main(sel)
	p=random(0,99)
	if (p < 5) then
		p = random(238,240)
		AddEventItem(p)			-- 水晶
		Msg2Player("Bạn nhận được một viên Thủy Tinh. ")
	elseif (p < 10) then
		AddEventItem(353)			-- 猩红
		Msg2Player("Bạn nhận được một viên Tinh Hồng Bảo Thạch. ")
	elseif (p < 20) then
		AddItem(6,1,15,1,0,0,0)		-- 披风
		Msg2Player("Bạn nhận được một tấm áo khoác. ")
	elseif(p < 40) then
		AddItem(6,1,18,1,0,0,0)		-- 心心相印
		Msg2Player("Bạn nhận được một cái Tâm Tâm Tương ấn phù! ")
	elseif (p < 65) then
		AddItem(6,1,19,1,0,0,0)		-- 吉祥包
		Msg2Player("Bạn nhận được một cái Tâm Tâm Tương ấn phù! ")
	else
		AddItem(6,0,20,1,0,0,0)		-- 玫瑰雨
		Msg2Player("Bạn nhận được một cành hoa hồng. ")
	end
	return 0
end
