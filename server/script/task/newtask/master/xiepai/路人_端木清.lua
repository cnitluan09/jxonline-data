
-- 龙门镇端木清脚本
-- Edited by peres
-- 2005/01/17

Include("\\script\\task\\newtask\\newtask_head.lua");
Include("\\script\\task\\newtask\\lib_setmembertask.lua");
Include("\\script\\task\\newtask\\master\\xiepai\\maintask.lua");

function main()

local myTaskValue = GetTask(1003)

	if (myTaskValue==400) then
		task_level60_03();
		return
	elseif (myTaskValue==409) then
		task_level60_04();
		return
	elseif (myTaskValue==420) then
		task_level60_07();
		return
	end
	
	Say("Đừng có đi qua đi lại hoài thế, làm ta chóng mặt quá!",0);
	
	return
		

end