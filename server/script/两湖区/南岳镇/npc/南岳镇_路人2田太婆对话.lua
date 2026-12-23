--两湖区 南岳镇 路人2田太婆对话
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main(sel)
if allbrother_0801_CheckIsDialog(201) == 1 then
		allbrother_0801_FindNpcTaskDialog(201)
		return 0;
	end
	if ( GetTask(1256) == 1 ) then
		 SetTaskTemp(111,GetTaskTemp(111)+1)

		 if ( GetTaskTemp(111) > 3 ) then
		 	Talk(1,"","Nghe nói có một vị sư thái không biết từ miếu nào đến, pháp lực vô biên ngươi đi hỏi thử xem sao.")
		 	SetTask(1256, 2);
		 else
			 Talk(1,"","Khụkhụkhụkhụ, chắc ta không được rồi, không biết bị sao nữa sáng thức dậy cảm thấy đầu nhức dữ dội. Khụkhụ, không biết bệnh này lây không nữa, người mau rời khỏi đi!")	 
		 end
		 return
	elseif ( GetTask(1256) == 2 ) then
		Talk(1,"","Nghe nói có một vị sư thái không biết từ miếu nào đến, pháp lực vô biên ngươi đi hỏi thử xem sao.")
		return
	end

Say("Con ta còn sống cũng lớn giống như ngươi, rồi chỉ đáng tiếc lúc nó 15 tuổi đã bị bệnh chết để một mình lão sống cô độc thế này",0)

end;

