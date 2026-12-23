-- Event Nhận tiên thảo lộ đặc biệt Vinagame
--Tháng 8 năm 2008
-- Created by TuanNA5

TTL_DATE_START = 0808150000
TTL_DATE_END = 0809152400

TTL_GOT_TIME = 1980

MAX_TTL = 8

function get_thaolo()
	local nUsedTime = 0;
	local nTimes = 0;
	
	if check_thaolo_date() == 0 then
		Say("Hoạt động lần này đã kết thúc.",0)
		return 0
	end	
	
	nUsedTime = GetTask(TTL_GOT_TIME)
	nTimes = MAX_TTL - nUsedTime
	
	if nTimes < 0 then
		nTimes = 0
	end
	
	strTalk = "Trong thời gian 10/08/2008 - 10/09/2008 bằng hữu sẽ được tặng 8 Tiên Thảo Lộ đặc biệt. Tiên Thảo Lộ sẽ phát huy tác dụng trong vòng 2 giờ ngay sau khi bằng hữu nhận được. Bằng hữu còn "..nTimes.." lần. Nếu hết thời hạn không nhận hết Tiên Thảo Lộ bằng hữu sẽ không nhận được nữa."
	
	Say(strTalk,2,"Ta muốn nhận/say_yes","Chưa cần/say_no")
	
end

function say_yes()
	if check_thaolo_date() == 1 then
		local nUsedTime = GetTask(TTL_GOT_TIME)
		if nUsedTime >= 0 and nUsedTime < 8 then
			AddSkillState(440, 1, 1, 64800 * 2);
			SetTask(TTL_GOT_TIME, GetTask(TTL_GOT_TIME) +1)
			Say("Tiên Thảo Lộ bắt đầu phát huy tác dụng",0)
			Msg2Player("Bạn nhận được tác dụng Tiên Thảo Lộ trong 2 giờ.")
			WriteLog("[Hoạt động Tiên Thảo Lộ]\t"..date().." \tName:"..GetName().."\tAccount:"..GetAccount().." Nhận được Tiên Thảo Lộ")
		else
			Say("Ngươi đã nhận đủ Tiên Thảo Lộ!",0)
			Msg2Player("Bạn nhận đã nhận đủ 8 Tiên Thảo Lộ.")
			return 0
		end	
	end
end

function check_thaolo_date()
	local nDate = tonumber(GetLocalDate("%y%m%d%H%M"));
	if nDate >=  TTL_DATE_START and nDate <= TTL_DATE_END then
		return 1
	end
	return 0
end

function say_no()
end