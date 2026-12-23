CAKE_ITEM = 
{
{"Bánh sinh nhật",200000},
{"Bánh Sinh nhật thượng hạn",1000000},
}

MAX_EXP_CAKE = 50000000
TASK_CAKE_EXP = 1743

function main()
	if (GetTask(TASK_CAKE_EXP) < MAX_EXP_CAKE) then
		Msg2Player("Bạn đã ăn 1 "..CAKE_ITEM[caketype][1]..", nhận được phần thưởng"..CAKE_ITEM[caketype][2].."điểm kinh nghiệm.")
		AddOwnExp(CAKE_ITEM[caketype][2])
		SetTask(TASK_CAKE_EXP,GetTask(TASK_CAKE_EXP) + CAKE_ITEM[caketype][2]) 
		if (GetTask(TASK_CAKE_EXP) >= MAX_EXP_CAKE) then
			Msg2Player("Bạn chỉ có thể nhận được 50 triệu điểm kinh nghiệm từ bánh sinh nhật mà thôi!")
		else
			Msg2Player("Bạn có thể ăn thêm bánh sinh nhật để nhận "..(MAX_EXP_CAKE-GetTask(TASK_CAKE_EXP)).."điểm kinh nghiệm.")
		end
		return 0
	else
		Say("Bạn chỉ có thể nhận được 50 triệu điểm kinh nghiệm từ bánh sinh nhật mà thôi!",0)
		return 1
	end
end