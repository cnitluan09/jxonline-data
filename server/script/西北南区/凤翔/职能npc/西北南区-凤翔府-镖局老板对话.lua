--西北南区 凤翔府 镖局老板对话
Include("\\script\\task\\newtask\\branch\\zhongli\\branch_zhonglitasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main(sel)
	if allbrother_0801_CheckIsDialog(188) == 1 then
		allbrother_0801_FindNpcTaskDialog(188)
		return 0;
	end
	
	Uworld1055 = nt_getTask(1055)
	if ( Uworld1055 ~= 0 ) then
		branch_shuangying()
	else
		i = random(0,1)
		if (i == 0) then
		Say("Song Ưng tiêu cục chúng ta ở Tây Bắc, bạn bè tốt xấu đều có. Vì vậy công việc bảo Tiêu không thất thoát, cũng nhờ vào sự nể mặt của bạn bè trên giang hồ ",0)
		else
		Say("Chúng ta là những người bảo Tiêu, ngoài khả năng còn phải dựa vào hai chữ 'giao tình' với bằng hữu trên giang hồ. Có lúc còn hiệu quả hơn rất nhiều", 0)
		end;
	end
end
		
		