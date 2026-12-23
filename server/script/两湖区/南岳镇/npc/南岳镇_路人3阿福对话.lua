--两湖区 南岳镇 路人3阿福对话
Include("\\script\\misc\\eventsys\\eventsys.lua")
Include("\\script\\dailogsys\\dailog.lua")

function main()
	local nNpcIndex = GetLastDiagNpc()
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbDailog = DailogClass:new(szNpcName)
	EventSys:GetType("AddNpcOption"):OnEvent(szNpcName,tbDailog , nNpcIndex)
	if getn(tbDailog.tbOptionList) > 0 then
		tbDailog:AddOptEntry("Ta đến tìm ông có việc khác", old_main)
		tbDailog:Show()
	else
		old_main()
	end
end

function old_main()
	if ( GetTask(1256) == 1) then
	
		 SetTaskTemp(111,GetTaskTemp(111)+1)

		 if ( GetTaskTemp(111) > 3 ) then
		 	Talk(1,"","Nghe nói có một vị sư thái không biết từ miếu nào đến, pháp lực vô biên ngươi đi hỏi thử xem sao.")
		 	SetTask(1256, 2);
		 else
			 Talk(1,"","Ngươi đến thật đúng lúc. Chúng ta mau đi tìm căn nguyên của dịch bệnh này đi! Điền Bà Bà không xong rồi, làm người ta lo lắng quá.")	 	
		 end
		 return
	elseif ( GetTask(1256) == 2) then
		Talk(1,"","Nghe nói có một vị sư thái không biết từ miếu nào đến, pháp lực vô biên ngươi đi hỏi thử xem sao.")
		return
	end

Say("Ta muốn lên Hoành Sơn học võ, muốn làm người như Độc Cô Đại Hiệp, diệt trừ cường bạo, giúp đỡ kẻ yếu, thay trời hành đạo, uy phong lẫm liệt!",0)

end;

