--石鼓镇 路人 柳叶儿 新手任务送饭
-- By: Dan_Deng(2003-09-03)

function main(sel)
	UTask_world22 = GetTask(22)
	if (UTask_world22 == 0) then		-- 任务启动
		if (GetSex() == 0) then
			Say("Ca ca, cha của muội đang dạy võ nghệ ở ngoài thôn, huynh có thể giúp mang cơm cho ông ấy không? ",2,"Giúp cô ấy mang cơm. /W22_get_yes","Không rảnh, đang bận. /W22_get_no")
		else
			Say("Tỷ tỷ, cha của muội đang dạy võ nghệ ở ngoài thôn. Tỷ có thể giúp mang cơm cho ông ấy không? ",2,"Giúp cô ấy mang cơm. /W22_get_yes","Không rảnh, đang bận. /W22_get_no")
		end
	elseif (UTask_world22 == 5) then
		if (HaveItem(233) == 0) then		-- 道具丢了
			AddEventItem(233)
			if (GetSex() == 0) then
				Talk(1,"","Ca ca, huynh đừng quên mang cơm đi nha. ")
			else
				Talk(1,"","Tỷ tỷ, tỷ đừng quên mang cơm đi nha. ")
			end
		else
			if (GetSex() == 0) then
				Talk(1,"","Ca ca có thể nhanh một tí được không, cơm đã nguội lạnh cả rồi. ")
			else
				Talk(1,"","Tỷ tỷ có thể nhanh một tí được không, cơm đã nguội lạnh cả rồi. ")
			end
		end
	else				-- 非任务对话
		Talk(1,"","Mẹ ta đã đi theo gã đàn ông khác, ta được ông ta nuôi dưỡng, khinh công ông rất giỏi, ông cứ luôn luyện công với người ngoài thôn. ")
	end
end;

function W22_get_yes()
	SetTask(22,5)
	AddEventItem(233)
	AddNote("Nhận nhiệm vụ: Giúp Liễu Diệp Nhi mang cơm ra cho võ sư ở ngoài thôn. ")
	Msg2Player("Nhận nhiệm vụ: Giúp Liễu Diệp Nhi mang cơm ra cho võ sư ở ngoài thôn. ")
end

function W22_get_no()
end
