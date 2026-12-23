--使用技能大白驹丸脚本
--2004.11.24
Include("\\script\\global\\baijuwanhead.lua")

function main(itemindex)
	SetTaskTemp(AEXP_TEMPOFFLINETASKID, itemindex)
	str=
	{	"<#> Đại Bạch Câu hoàn (kỹ năng) , sau khi sử dụng nhận được <color=red>8giờ<color> rời mạng vẫn treo máy.",
		"<#> Sử dụng Đại Bạch Câu hoàn (kỹ năng) /use",
		"<#> Để ta suy nghĩ lại!/cancel",
		"<#> Tra xem thời gian treo máy còn lại của ta/get_left_time",
		"<#> Chọn kỹ năng rời mạng vẫn treo máy/#selectofflineskill('cancel')",
		"<#> Giới thiệu chi tiết về cách chơi treo máy/help"
	};
	Say(str[1], 4,str[2],str[3],str[4],str[5]);
	return 1
end

--选择使用技能大白驹丸
function use()
	sparetime = GetTask(AEXP_SKILL_TIME_TASKID);
	if (sparetime == nil) then
		sparetime = 0;	
	end

	if ((sparetime + AEXP_SKILLCHANGE) > AEXP_MAXTIME) then
		minutes = floor(sparetime / (FRAME2TIME * 60));		--给用户提示显示到分钟
		hours = floor(minutes / 60);
		minutes = minutes - hours * 60; 	
		Say("Thời gian rời mạng vẫn treo máy còn lại của bạn là <color=red>"..hours.."<color>giờ<color=red>"..minutes.."<color>phút, thống kê thời gian rời mạng vẫn treo máy của bạn không được vượt quá <color=red>10000giờ<color>, một thời gian sau mời bạn sử dụng lại Đại Bạch Câu hoàn (kỹ năng) .", 0);
    else	
		itemindex = GetTaskTemp(AEXP_TEMPOFFLINETASKID);
		if (IsMyItem(itemindex) ~= 1) then
			return
		end
		
		nresult = RemoveItemByIndex(itemindex);

		if (nresult == 1) then 
			ntotaltime = sparetime + AEXP_SKILLCHANGE;
			SetTask(AEXP_SKILL_TIME_TASKID, ntotaltime);
			minutes = floor(ntotaltime / (FRAME2TIME * 60));		--给用户提示显示到分钟
			hours = floor(minutes / 60);
			minutes = minutes - hours * 60; 
			Say("Thành công sử dụng, thời gian rời mạng vẫn treo máy của bạn là <color=red>"..hours.."<color>giờ<color=red>"..minutes.."<color> phút",0);
			WriteLog( "["..date("%Y-%m-%d %X").."] "..GetAccount().."("..GetName()..") Đã sử dụng một viên Đại Bạch Câu hoàn (kỹ năng) . (Current OnlineTime:"..GetGameTime().." sec)" );
		else
			Say("Không có Đại Bạch Câu hoàn (kỹ năng) có thể sử dụng", 0);	
		end
	end
end

--选择再考虑考虑
function cancel()
	return 0
end