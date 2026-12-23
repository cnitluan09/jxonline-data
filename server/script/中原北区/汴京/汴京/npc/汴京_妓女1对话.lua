--中原北区 汴京府 妓女1对话

-- 修改后与邪教主线相关的汴京如玉脚本
-- Edited by peres
-- 2005/01/18

Include("\\script\\task\\newtask\\newtask_head.lua");
Include("\\script\\task\\newtask\\lib_setmembertask.lua");
Include("\\script\\task\\newtask\\master\\xiepai\\maintask.lua");

function main(sel)

-- 新任务系统与邪教主线相关的脚本 --

local myTaskValue = GetTask(1003)
local myCamp = nt_getCamp()

	if (myTaskValue==300) then -- 在汴京与如玉的对话
		task_level50_03();
		return
	end

	
-- 新任务系统与邪教主线相关的脚本 --

if ( GetSex() == 0 ) then      -- 玩家性别为男
Say("Công tử! Đường xa mõi mệt! Vào uống với tiểu nữ 1 ly rượu đi!",0)
else			       -- 玩家性别为女
Say("Xem dáng công tử phong trần thanh nhã! Cho phép tiểu nữ ngồi cạnh nhé!", 0)
end;

end;


