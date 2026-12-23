--两湖区 南岳镇 驿站车夫对话  世界任务
-- Update: Dan_Deng(2003-09-16)暂时屏蔽任务（以后重写重开放）

CurStation = 11;
Include("\\script\\global\\station.lua")
--Include("\\script\\global\\skills_table.lua")

function main(sel)
--	check_update()					-- 技能更新、门派加标识（2004-05-31）
--	UTask_world15 = GetTask(15)
--	if (UTask_world15 < 255) then	
--		Say("车夫：唉，现在的生意越来越难做了，原本还有不少富商大爷去神农架那儿游玩，可是最近不知从哪儿窜出一群黑叶猴，沿路打劫客人，搞得我生意大受影响，如果有人能赶走这些黑叶猴就好了。你帮我赶走十只猴子，就可以免费在我这里使用一次车马。您要坐车吗？", 2, "帮忙/yes", "不帮忙/no")
--		SetTask(15, 1)
--	else
		Say("Làm nghề Xa phu thật là khổ cực, có lúc đến cháo trắng cũng không có mà ăn!", 4, "Những nơi đã đi qua/WayPointFun", "Những thành thị đã đi qua/StationFun", "Quay lại địa điểm cũ /TownPortalFun", "Không cần đâu/OnCancel");
--	end
end;

function yes()
	Task0013 = GetTaskTemp(13);
	if (Task0013 < 10) then			--没有杀到十只黑叶猴
		Say("Làm nghề Xa phu thật là khổ cực, có lúc đến cháo trắng cũng không có mà ăn!", 4, "Những nơi đã đi qua/WayPointFun", "Những thành thị đã đi qua/StationFun", "Quay lại địa điểm cũ /TownPortalFun", "Không cần đâu/OnCancel");
	else
		SetTaskTemp(13, 0)
		Say("Cảm ơn ngươi đã bắt dùm ta Hắc Diệp Hầu! Ta đưa ngươi đi miễn phí!", 4, "Những nơi đã đi qua/WayPointFun", "Những thành thị đã đi qua/StationFun", "Quay lại địa điểm cũ /TownPortalFun", "Không cần đâu/OnCancel")
	end
end;

function  OnCancel()
	Say("Không tiền không thể ngồi xe!",0)
end;
