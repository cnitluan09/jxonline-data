Include("\\script\\battles\\inc.lua")

SJ_PointExChange = {
	Task = {
		Point = 747,
		Date = 5876,
		TotalExp = 5875,
	},
	ExpPerOne = 500,
	NeedLevel = 40,
	LimitPerDay = 10000000,
	--LimitLevelPercent = {80, 10},
}

function SJ_PointExChange:Main()
	return Say("Phần thưởng chiến trường chỉ dành cho các chiến sĩ tận tâm nhất!", 2, 
		"Tại hạ muốn để điểm Tích lũy thành điểm Kinh nghiệm/#SJ_PointExChange:ExChange()",
		"Ta là 1 chiến sĩ tận tâm!/#SJ_PointExChange:No()")
end

function SJ_PointExChange:ExChange(_1)
	local a = GetTask(self.Task.Point)
	local b = GetLevel()
	
	if a <= 0 then
		return battles.Talk("Chỉ chiến sĩ đã tham gia chiến trường và phải có điểm tích lũy mới có thể sử dụng công năng này!")
	end

	if b < self.NeedLevel then
		return battles.Talk("Công năng này chỉ dành cho các chiến sĩ đã tham gia chiến trường hoặc đẳng cấp từ "..self.NeedLevel.." trở lên!")
	end
	
	if _1 and _1 > 0 then
		local c, d, e = GetTask(self.Task.Date), GetTask(self.Task.TotalExp), tonumber(GetLocalDate("%y%m%d"))
		local h = ((GetLevelExp(b, 0) / 100) )
		local f = floor(_1*self.ExpPerOne)
		local i = 0
		
		if c ~= e then
			SetTask(self.Task.Date, e)
			SetTask(self.Task.TotalExp, 0)
		end
		
		if d >= h then
			return battles.Talk("Hiện tại nhân vật của bạn chỉ có thể đổi tối đa "..h.." điểm kinh nghiệm trong 1 ngày, xin hãy đợi đến ngày mai!")
		elseif self.LimitPerDay > 0 and d >= self.LimitPerDay then
			return battles.Talk("Hiện tại nhân vật của bạn chỉ có thể đổi tối đa "..self.LimitPerDay.." điểm kinh nghiệm trong 1 ngày, xin hãy đợi đến ngày mai!")
		elseif a < _1 then
			return battles.Talk("Hiện tại các hạ không đủ ".._1.." điểm tích lũy, cụ thể các hạ còn: "..a.." điểm tích lũy, xin nhập lại số lượng điểm!")
		end
		
		i = (((d + f) > self.LimitPerDay) and 1 or 0)
		
		if i ~= 0 then
			return battles.Talk("Lượng kinh nghiệm bạn muốn đổi và tổng lượng đã đổi hôm nay sẽ vượt giới hạn đổi trong ngày, kinh nghiệm đã đổi hôm nay là "..d..", xin kiểm tra lại!")
		end
		
		SetTask(self.Task.Point, floor(a - _1))
		AddOwnExp(f)
		
		SetTask(self.Task.TotalExp, (GetTask(self.Task.TotalExp) + f))
		
		Msg2Player(battles.C(11, "Đổi thành công ".._1.." điểm tích lũy TK lấy: "..f.." điểm kinh nghiệm!"))
		
		local g = openfile("script/battles/battles_log/mis_SJ_PointExChange.log", "a")
			write(g, GetLocalDate("[%d-%m-%y %H:%M:%S]").."\tAcc: "..GetAccount().."\tName: "..GetName().."\tPoint: ".._1.."\tToExp: "..f.."\tLeftPoint: "..GetTask(self.Task.Point).."\n")
		closefile(g)
		return
	end

	if _1 and _1 == -1 then
		return AskClientForNumber("SJ_PointExChange_ReturnExC",0,GetTask(self.Task.Point),"1 Tích lũy = "..self.ExpPerOne)
	end
	
	return Talk(1, "#SJ_PointExChange:ExChange(-1)", "Tỷ lệ quy đổi hiện tại 1 điểm Tích lũy bằng "..self.ExpPerOne.." điểm Kinh nghiệm (<color=0x00ffff>không cộng dồn<color>), xin chiến sĩ hãy nhập số điểm tích lũy cần quy đổi!")
end
function SJ_PointExChange_ReturnExC(_1)
	return SJ_PointExChange:ExChange(_1)
end

function SJ_PointExChange:No()
	return
end


































