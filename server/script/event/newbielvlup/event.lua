if not EVENTHEAD_LUA then
	Include ("\\script\\event\\eventhead.lua")
end	

TKID_NEWBIELEVELUP = 1080	--本次活动需要用到的任务变量编号
TKVAL_NEWBIELEVELUP_OPEN = 1 --接任务以后，1080号任务变量设为1

ENewbieLevelUp = {
	To20Level = function()
		if not validateDate(DATESNEWBIELEVELUP,DATEENEWBIELEVELUP) then
			return
		end
		local level = GetLevel()
		if(level ==1) then
			for i=1,19 do
				AddOwnExp(100000)
			end
			SetTask(TKID_NEWBIELEVELUP,TKVAL_NEWBIELEVELUP_OPEN)
		end
	end,
	PayDoubleExp = function()
		if not validateDate(DATESNEWBIELEVELUP,DATEENEWBIELEVELUP) then
			Talk(1,"","Xin lỗi! Thời gian diễn ra hoạt động đã chấm dứt rồi!")
			return
		end
		local ret = ENewbieLevelUp.validate()
		if(ret ==1) then
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn đã vượt quá cấp 60 không thể nhận phần thưởng tăng đôi điểm kinh nghiệm trong 2 giờ.")
			return
		end
		if(ret == 2) then
			Talk(1,"","Xin lỗi! Bạn không phải nhân vật mới tạo nên không thể nhận phần thưởng tăng đôi điểm kinh nghiệm trong 2 giờ.")
			return
		end
		AddSkillState(531,10,1,2*60*60*18)
		AddSkillState(461, 1, 1,2*60*60*18)
		Talk(1,"","Hoan nghênh bạn tham gia 'Hoạt động tân thủ luyện cấp', đây là phần thưởng tăng đôi điểm kinh nghiệm trong 2 giờ.")
		Msg2Player("Bạn nhận được phần thưởng tăng đôi điểm kinh nghiệm trong 2 giờ ")
		return
	end,
	validate = function()
		local level = GetLevel()
		if (level > 60) then
			return 1
		end
		local flag = GetTask(TKID_NEWBIELEVELUP)
		if (flag ~= TKVAL_NEWBIELEVELUP_OPEN) then
			return 2
		end
		return 0
	end
}

function BTNNewbieLevelUp()
	local msg = "Hoan nghênh tham gia 'Hoạt động tân thủ luyện cấp'."
	local btns = {
		"Ta đến nhận tăng đôi điểm kinh nghiệm trong 2 giờ /PayDoubleExp",
		"Tìm hiểu hoạt động lần này/AboutNewbieLevelUp",
	}
	Say(msg,getn(btns),btns)
end

function PayDoubleExp()
	ENewbieLevelUp.PayDoubleExp() 
end

function AboutNewbieLevelUp()
	local msg = ": Trong thời gian hoạt động, chỉ cần nhân vật mới tạo lên đến cấp 20 và dưới cấp 60 có thể đến Lễ Quan nhận tăng đôi điểm kinh nghiệm trong 2 giờ."
	local btns = {
		"Trở lại/BTNNewbieLevelUp",
		"Thoát ra/Quit"
	}
	Describe(LIGUAN_TAG(msg),getn(btns),btns)
end
