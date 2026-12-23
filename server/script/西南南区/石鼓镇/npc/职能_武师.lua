--石鼓镇 武师 新手任务送饭、练轻功
-- By: Dan_Deng(2003-09-04)
-- Update: Dan_Deng(2003-11-04)改为模板方式，全服统一调用一个函数以利于维护、扩展

Include("\\script\\global\\itemhead.lua")
Include("\\script\\global\\各派接引弟子\\轻功_武师模板.lua")

function main(sel)
	UTask_world22 = GetTask(22)		-- 送饭任务
	if (UTask_world22 == 5) and (HaveItem(233) == 1) then			-- 送饭任务完成
		Talk(4,"W22_prise","Liễu Diệp Nhi nhờ ngươi đem cơm cho ta? Nó nhỏ tuổi thế mà phải lo nhiều việc, ta không phải là ông nội tốt. Nhớ năm xưa lúc nó 3 tuổi.....sau đó.....lại còn.....","Ông ăn cơm đi!","Cám ơn! Ta còn nhiều chuyện ngươi muốn nghe không?",".....Không cần!")
	else
		learn()
	end
end;

function W22_prise()
	Talk(1,"","Thế.....cám ơn ngươi! Hãy giữ lấy vũ khí phòng thân.")
	DelItem(233)
	SetTask(22,10)
	AddNote("Đưa cơm cho võ sư, nhiệm vụ hoàn thành ")
	Msg2Player("Đưa cơm cho võ sư, nhiệm vụ hoàn thành ")
	p1,p2,p3,p4,p5,p6 = RndItemProp(6,7)
	i = random(0,8)
	if(i <= 5) then
		AddItem(0, 0, i, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
	else
		i = i - 6
		AddItem(0, 0, i, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
	end
	Msg2Player("Nhận được một món binh khí ")
	AddRepute(3)
	Msg2Player("Danh vọng của bạn tăng thêm 3 điểm ")
end;
