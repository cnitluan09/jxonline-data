-- description	: 关闭比赛定时器
-- author		: wangbin
-- datetime		: 2005-07-13

Include("\\script\\missions\\challengeoftime\\include.lua")

function timeout()
	Msg2MSAll(MISSION_MATCH, "<#> Thời gian làm nhiệm vụ đã kết thúc, đội ngũ của bạn khiêu chiến thất bại");
end

function OnTimer()
	timeout();
	close_close_timer();
	close_match();
	close_board_timer();
end
