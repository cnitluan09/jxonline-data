--中原南区 扬州府 路人6江一萧对话

Include("\\script\\task\\newtask\\branch\\zhongli\\branch_zhonglitasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main(sel)
	if allbrother_0801_CheckIsDialog(194) == 1 then
		allbrother_0801_FindNpcTaskDialog(194)
		return 0;
	end
	Uworld1054 = nt_getTask(1054)
	if ( Uworld1054 ~= 0 ) then
		branch_jiangyixiao()
	else
		i = random(0,1)

			if (i == 0) then
			Say("Không có cô gái nào sánh bằng cô ấy, trong mắt ta, chỉ có một mình nàng. Nhưng vì sao thì ta không giải thích được?",0)
			return
			end;
			
			if (i == 1) then
			Say("Ta tuy nghèo, nhưng ta đối với Hiểu Chân là thật lòng!",0)
			end;
			
			
	end
end

