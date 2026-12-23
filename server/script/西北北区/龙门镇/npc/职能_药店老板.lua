-- 龙门镇 职能 药店老板
-- By: Dan_Deng(2003-09-16)
Include("\\script\\task\\newtask\\education\\jiaoyutasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")
function main()
		Say("Đã đến Long Môn trấn này thì nên mua ít thương dược để phòng trái gió trở trời!", 3, "Giao dịch/yes","Ta đến nhận nhiệm vụ Sơ nhập/yboss", "Không giao dịch/no")
end;

function yes()
	Sale(27);  			--弹出交易框
end;

function no()
end;
