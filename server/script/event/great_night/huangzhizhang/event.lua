if not GREATNIGHT_HUANGZHIZHANG  then
GREATNIGHT_HUANGZHIZHANG = 1

Include("\\script\\lib\\gb_taskfuncs.lua")
GN_EVENTNAME = "Hoạt động Hoàng chi chương"
TB_HUANGZHIZHANG_EVENT = {
		"Chiến trường Tống Kim",
		"Nhiệm vụ Tín Sứ ",
		"Thách thức thời gian",
		"Chuỗi nhiệm vụ Dã Tẩu",
		--"同伴剧情任务修炼篇，同伴修炼任务",
	}
GN_HUANG_EVENTID = 1
GN_HUANG_SWITH = 2
GN_HUANG_DATE = 3
function greatnight_huang_event(event)
	--活动还没开始
	if (gb_GetTask(GN_EVENTNAME, GN_HUANG_EVENTID) == 0) then
		return 1
	end
	local award_times = gn_getaward_times()	--当天活动奖励翻倍倍数
	--礼官查询当晚活动
	if (event == nil) then
		--非1表示返回3个参数： 0，活动ID，奖励翻倍倍数
		return 0, gb_GetTask(GN_EVENTNAME, GN_HUANG_EVENTID), award_times
	end
--	--还不是活动时间
--	if (tonumber(GetLocalDate("%H%M")) < 2055 or tonumber(GetLocalDate("%H%M")) > 2255) then
--		return 1
--	end
	--活动还未开始
	if (gb_GetTask(GN_EVENTNAME, GN_HUANG_SWITH) == 0) then
		return 1
	end
	
	if (gb_GetTask(GN_EVENTNAME, GN_HUANG_EVENTID) == event) then
		return award_times
	end
	
	return 1
end

function gn_getaward_times()
--	local nWeek = tonumber(GetLocalDate("%w"))
--	if (nWeek == 6 or nWeek == 0) then
--		return 3	--周末3倍
--	else
		return 2	--平时2倍
--	end
end

function huang_event_hint()
	local swith, eventid, awardtimes = greatnight_huang_event()
	if (swith == 1) then
		return format("%s%s%s%s%s",
				"Hoạt động Hoàng chi chương diễn ra vào <color=yellow>21h00 đến 23h00<color> mỗi tối. Trong khoảng thời gian này, đại hiệp sẽ được nhân đôi phần thưởng khi tham gia một hoạt động yêu cầu. <enter>Hoạt động yêu cầu ngày hôm nay là: <enter>",
				"Tống Kim đại chiến <enter>",
				"Thách thức thời gian <enter>",
				"Chuỗi nhiệm vụ Dã Tẩu <enter>",
				"Mỗi<color=yellow>8 giờ tối <color>, người chơi có thể đến Lễ quan để tìm hiểu chi tiết hoạt động.Đừng bỏ lỡ cơ hội nhận quà của Độc Cô Minh Chủ.")
		
	else
		return format("Thời gian hoạt động 'Hoàng chi chương' là <color=yellow>21h00 đến 23h00<color> hàng đêm. Hoạt động đêm nay là:  <enter><color=yellow>%s<color><enter><enter>Các vị đại hiệp hãy nhanh chân báo danh tham gia.",
					TB_HUANGZHIZHANG_EVENT[eventid])
	end
end

function huang_event_name()
	local swith, eventid, awardtimes = greatnight_huang_event()
	if (swith == 1) then
		return "Chưa biết"
	else
		return TB_HUANGZHIZHANG_EVENT[eventid]
	end
end

function huang_event_msg()
	local name = huang_event_name()
	return format("Hoạt động Hoàng chi chương sẽ diễn ra lúc 21h00 đêm nay, hoạt động nhân đôi phần thưởng liên quan là: <color=yellow>%s<color>",name)
end

function seed_birth_city()
	local MapStr = "Đông môn Dương Châu";
	if (1 == gb_GetTask("hạt Huy Hoàng", 1)) then
		MapStr = "Bắc môn Đại Lý ";
	end;
	return format("12h00 trưa nay sẽ bắt đầu hoạt động Huy chi chương, quả Hoàng Kim sẽ xuất hiện tại <color=yellow>%s<color>",MapStr)
end

if EVENTS_TB then 
EVENTS_TB[getn(EVENTS_TB)+1] = {	--辉之章
			name = "Huy Hoàng",
			describe = seed_birth_city
		}
EVENTS_TB[getn(EVENTS_TB)+1] = {	--煌之章
			name = "Hoàng chi chương",
			describe = huang_event_msg
		}
end
end