-- 江南区 桃花岛 路人_船夫.lua
-- by: Dan_deng(2004-05-15)

Include("\\script\\missions\\autohang\\head.lua")
g_mapList = {235, 236, 237, 238, 239, 240, 241};
function main()
	-- 免费双经验
	if (AEXP_IsFreeTimeDoubleExp() == 1) then-- 免费双经验日子
		Say("Gần đây linh khí của Đào Hoa Đảo rất thịnh. Không cần dùng cháo Lạp Bát cũng có thể luyện công. Cơ hội tốt thế này. Cần phải biết tận dụng. Nếu như muốn trở về phải trả 1800 ngân lượng. ", 2, "Về thành/go_yes", "Chưa về /no")		
		return 1;
	end
	
	nValue = GetTask(AEXP_TASKID);
	if (nValue > AEXP_TIME_UPDATE) then -- 仍有挂机时间
		Say("Vị khách này! Xem thần khí của người như vậy, nhất định là đã dùng thứ cháo truyền thuyết Lạp Bát ở đây rồi phải không? Nghe nói cháo Lạp Bát chỉ có ở Đào Hoa đảo này mới có công hiệu. Chỉ có một giờ, cần phải tận dụng. Nếu như muốn về thành thì phải trả 1800 ngân lượng.", 2, "Về thành/go_yes", "Chưa về /no")
	else 
		Say("Vị khách này! Xem thần khí của người như vậy, nhất định là đã dùng thứ cháo truyền thuyết Lạp Bát ở đây rồi phải không? Nghe nói cháo Lạp Bát chỉ có ở Đào Hoa đảo này mới có công hiệu. Chỉ có một giờ, cần phải tận dụng. Nếu như muốn về thành thì phải trả 1800 ngân lượng.",2,"Về thành/go_yes","Chưa về /no")
	end
end

function go_yes()
	if (GetCash() >= 1800) then
		Pay(1800)
		Msg2Player("Ngồi chắc nhé! Chúng ta về thành ")
		SetAutoHangMapFlag(0) -- 设置退出挂机地图标记(放开原来被屏蔽的公聊、回城等功能)
		
		-- 记录离开时的在线时间
		nOLTime = GetGameTime();
		SetTask(AEXP_OLTIME_TASKID, nOLTime);
		
		back_home();
		SetFightState(1)
	else
		Talk(1,"","Muốn về thành phải trả 1800 ngân lượng. Mau lấy tiền ra đây")
	end
end;

function back_home()
	nSubWorldID = SubWorldIdx2ID();

	if (nSubWorldID == g_mapList[1]) then
		NewWorld(176, 1614, 2561) -- 临安
	elseif (nSubWorldID == g_mapList[2]) then
		NewWorld(80, 1345, 3359) -- 扬州
	elseif (nSubWorldID == g_mapList[3]) then
		NewWorld(78, 1299, 3483) -- 襄阳
	elseif (nSubWorldID == g_mapList[4]) then
		NewWorld(37, 1938, 2459) -- 汴京
	elseif (nSubWorldID == g_mapList[5]) then
		NewWorld(162, 1642, 2935) -- 大理
	elseif (nSubWorldID == g_mapList[6]) then
		NewWorld(11,3100,4822) -- 成都
	elseif (nSubWorldID == g_mapList[7]) then
		NewWorld(1, 1528, 2733) -- 凤翔
	else
		Msg2Player("Báo lỗi! Bạn đã đi từ thành thị nào đến Đào Hoa đảo? Xin lập tức liên hệ với GM để phản ảnh!");
	end	
end;

function no()
end;
