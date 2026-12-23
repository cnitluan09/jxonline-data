--中原北区 伏牛山3to天心洞3
--Trap ID：中原北区 20

function main(sel)
	if (GetTask(129) == 50) then			-- 周云泉任务
		Say("Vừa đến cửa động, đột nhiên bạn nghe tiếng kêu thảm thương, hình như là tiếng của Chu Vân Tuyền..",2,"Đi cứu người /U129_50","Không chú ý đến, đi vào động Thiên Tâm. /enter_cave")
	elseif (GetTask(129) == 55) then		-- 战斗未结束，强迫进入天心洞
		Talk(1,"go_Zhome","Đứng lại! Tiếp chiêu đây! ")
	else
		enter_cave()
	end
end;

function enter_cave()
	SetFightState(1)
	NewWorld(42, 1676, 2901);
	AddTermini(109)
end

function U129_50()
	SetTask(129,55)
	Talk(4,"go_Zhome","Tại sao các ngươi tại sao làm hại Chu huynh? ","Ngươi từ đâu đến? Đừng có nhiều chuyện!","Xem ra bức thư giả mạo này, thì ra là mưu ma chước quỷ của bọn ngươi!","Hừ! Thiên Nhẫn bọn ta hành sự, không ai có thể biết được. Nhưng ngươi đã biết được chuyện này, thì bọn ta đành tiễn ngươi cùng hắn về bên kia thế giới vậy. ")
end

function go_Zhome()
	SetFightState(1)
	NewWorld(232,1612,3204)
end
