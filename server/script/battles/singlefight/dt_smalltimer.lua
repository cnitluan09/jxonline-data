Include("\\script\\battles\\singlefight\\dt_head.lua")
Include("\\script\\battles\\battlehead.lua")

function OnTimer()
	t = GetMissionV(MS_TIME1_ACC) + 1
	SetMissionV(MS_TIME1_ACC , t)

	if (t == EXPRETIME) then  --如果到了结束前10秒钟则提示将要退出
		Msg2MSAll(GetMissionV(MS_DTMISSION), "<#> Khu vực Đơn đấu sau 10 giây nữa sẽ kết thúc!")
	else
		RestTime = (TIMER_2 - t * TIMER_1)/FRAME2TIME
		RestMin, RestSec = GetMinAndSec(RestTime)
		if (RestSec == 0) then
			str = "<#> Thời gian đơn đấu còn lại:"..RestMin.."phút"
		else
			str = "<#> Thời gian đơn đấu còn lại:"..RestMin.."phút"..RestSec.." giây"
		end
		Msg2MSAll(GetMissionV(MS_DTMISSION),str)
	end
end  