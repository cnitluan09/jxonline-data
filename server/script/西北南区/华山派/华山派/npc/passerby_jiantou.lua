-- 华山派箭头对话脚本

Include("\\script\\task\\newtask\\branch\\zhengpai\\branch_zhengpaitasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")

function main()
	Uworld1050 = nt_getTask(1050)
	if ( Uworld1050 ~= 0 ) then
		branch_jiantou()
	else
		Talk(1,"","Nghe nói Võ Lâm Truyền Kỳ có nhiệm vụ Hoàng Kim, Đệ tử Hoa Sơn phái đã xuống núi làm nhiệm vụ, sau này ngươi hãy quay lại!");
	end
end
