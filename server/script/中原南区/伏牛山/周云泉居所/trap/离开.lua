-- 周云泉居所 传送点 离开.lua
-- By: Dan_Deng(2004-04-08)
-- 回到伏牛山西（天心洞入口）

function main()
	if (GetSex() == 0) then
		Talk(1,"","Bạn mau chóng đi xuống núi, phía sau vẫn vang lên tiếng chửi mắng của Lôi Quyết: 'Tiểu tử thối! Đừng có chạy'! ")
	else
		Talk(1,"","Bạn mau chóng đi xuống núi, phía sau vẫn vang lên tiếng chửi mắng của Lôi Quyết: 'Tiểu tử thối! Đừng có chạy'! ")
	end
	i = random(0,99)
	if (i < 33) then
		NewWorld(41, 1951, 2989)
	elseif (i < 67) then
		NewWorld(41, 1685, 3268)
	else
		NewWorld(41, 1788, 3085)
	end
end
