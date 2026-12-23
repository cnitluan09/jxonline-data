--西北南区 凤翔府 路人8阿牛对话

Include("\\script\\task\\newtask\\branch\\zhongli\\branch_zhonglitasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")
function main(sel)
	Uworld1055 = nt_getTask(1055)
	if ( Uworld1055 ~= 0 ) then
		branch_aniu()
	else
		Say("Người ta nói Nữ Oa đẹp nhất, cũng không biết là thật hay giả nữa!",0)
	end
end;