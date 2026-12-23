Include("\\script\\missions\\chatworld\\head.lua");

-- 使用替身丸，最多可同时使用24个
function main()
	nLevel = GetLevel();
	if (nLevel < AEXP_NEEDLEVEL) then
		Msg2Player("你的级别少于"..AEXP_NEEDLEVEL.."级，不能使用替身丸！");
		return 0;
	end
	
	nValue = GetTask(AEXP_TASKID);
	if (nValue > (AEXP_POINT_MAX - AEXP_POINT_ONE)) then
		Msg2Player("<#11250>")
		return 0
	end
	
	-- Msg2Player("你使用了替身丸。")
	
	SetTask(AEXP_TASKID,  nValue + AEXP_POINT_ONE);
end;
