
-- 龙泉村傅雷书脚本
-- Edited by peres
-- 2005/01/17

Include("\\script\\task\\newtask\\newtask_head.lua");
Include("\\script\\task\\newtask\\lib_setmembertask.lua");
Include("\\script\\task\\newtask\\master\\xiepai\\maintask.lua");
Include("\\script\\task\\random\\treasure_head.lua");  -- 藏宝图鉴赏功能

function main()

local myTaskValue = GetTask(1003)

	if (myTaskValue==140) then
		task_level30_09();
		return
	elseif (myTaskValue==150) then
		Say("Mặc Thù Hương chủ Tang Chu của Ngũ Độc giáo ở phía Đông Nam Long Tuyền Thôn, ta nói vậy đã đủ chưa?",0);
		return
	elseif (myTaskValue==151) then
		task_level30_10();
		return
	elseif (myTaskValue==160) then -- 见了桑珠后回到龙泉村与傅雷书的对话
		task_level30_16();
		return
	elseif (myTaskValue==230) then
		task_level50_01(); -- 得到了镇冥之链后回到龙泉村与傅雷书的对话
		return
	end
	
	local tbOpp = {
		--"我是来请您鉴定一下藏宝图的/CheckTreasureMap_Say",
		"Ta không có chuyện gì /OnExit"
		};
	
	
	Say("Khụ! Khụ!....Lại đến tìm lão có việc gì?",
				getn(tbOpp),
				tbOpp	);

end;


function CheckTreasureMap_Say()
	Say("A......Đây là Tàng Bảo đồ, gồm tất cả các địa điểm chứa bảo vật tuyệt thế,  người thường xem không hiểu được, nếu ngươi có 30 vạn <color=yellow>30 vạn<color>...Khụ! Khụ!...",2,
		"Được! 30  thì 30/CheckMoney",
		"Bạn không có đủ tiền/OnExit");
	return 1;
end;


function CheckMoney()

	-- 在这里第一次判断金钱，准备鉴定时再判断一次
	if GetCash()>=300000 then
		-- 弹出给予界面
		GiveItemUI("Giám định Tàng Bảo đồ","Xin đặt Tàng Bảo đồ của bạn vào","CheckTreasureMap","OnExit");
		return
	else
		Say("HahaBạn trẻ, không đủ tiền thì nói làm gì, đừng tưởng lão già này ngu muội. Ngươi và vật kỳ trân dị bảo tuyệt thế này có thể là vô duyên rồi.",0);
		return
	end;

end;

