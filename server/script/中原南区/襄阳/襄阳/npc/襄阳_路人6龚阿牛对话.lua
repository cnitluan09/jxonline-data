--中原南区 襄阳府 路人6龚阿牛对话


Include("\\script\\task\\newtask\\branch\\zhengpai\\branch_zhengpaitasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")


function main(sel)

i = random(0,2)
	Uworld1051 = nt_getTask(1051)
	if ( Uworld1051 ~= 0 ) then
		branch_taokan()
	else
		if (i == 0) then
			Say("Ra khỏi thành, đi về hướng Bắc không xa chính là Võ Đang sơn.",0)
		return
		end;
		
		if (i == 1) then
			Say("Nghe nói Chưởng môn Võ Đang Phái là 1 chân nhân đắc đạo. Không biết có phải sau khi đắc đạo sẽ được trường sinh bất lão?",0)
		return
		end;
		
		if (i == 2) then
			Say("Nếu không phải vì ta còn mẹ già đã 80 tuổi, ta đã sớm lên Võ Đang sơn bái sư học võ từ lâu!",0)
		end;
	end
end;

