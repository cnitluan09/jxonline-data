-- 路人_沈驹 南岳镇 卖特殊马(80级马)的NPC脚本
-- By Dan_Deng(2003-11-10)

Include("\\script\\tong\\tong_header.lua");
Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\activitysys\\answer.lua")
Include("\\script\\activitysys\\npcfunlib.lua")

function main()
	--do return end
	UWorld97 = GetTask(97)
	str, result = GetTong()	
--	if (UWorld97 >= 10) then		-- 已经买过
--		Talk(1,"","沈驹：你一定要好好对待马儿，每天要给它洗澡，豆饼里面要掺上精面......")
	if (UWorld97 < 100) and (result == 1) and (GetTongFigure() == TONG_MASTER) then			-- 是帮主，没有享受过优惠买马
		SetTaskTemp(17,1000)
	else								-- 普通买马
		SetTaskTemp(17,1500)
--		Talk(1,"","沈驹：千里马常有，而伯乐不常有。徒呼！奈何！")
	end
	
	local nNpcIndex = GetLastDiagNpc();
	local szNpcName = GetNpcName(nNpcIndex);
	if NpcName2Replace then szNpcName = NpcName2Replace(szNpcName); end
	local tbDailog = DailogClass:new(szNpcName);
	tbDailog.szTitleMsg = "<#><npc>Tại hạ nuôi ngựa rất nhiều năm, chỉ cần xem qua là biết tốt hay không!"
	
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog, nNpcIndex);
	tbDailog:AddOptEntry("Lúc nãy ngươi gọi ta?", horse_get);

	tbDailog:Show();
end

function horse_get()
	Talk(4,"sele_color","Vị anh hùng này xin dừng bước đã. ","Huynh đài, có chuyện gì cần chỉ giáo? ","Tại hạ là Thẫm Câu, hiện có một con ngựa quý, có thể phi được ngàn dặm. Vị anh hùng đây phong thái bất phàm, nhất định là 1 cao thủ. Ngựa quý của tại hạ không bao giờ chịu khuất phục kẻ thất phu. ","Để ta xem thử ngựa quý của huynh,,, ")
end

function sele_color()
	Say("Anh hùng hãy xem! ",6,"Đây không phải là Ô Vân Đạp Tuyết sao! /buy_black","Đây không phải là Xích Thố Bảo Mã sao! /buy_red","Đây không phải là Tuyệt ảnh sao! /buy_cyan","Đây không phải là Đích Lô sao! /buy_yellow","Đây chẳng phải là Chiếu Dạ Ngọc Sư Tử sao! /buy_white","Đây là ngựa gì vậy? Tại hạ hiểu biết còn kém /buy_none")
end

function buy_black()
	the_buy(1)
end

function buy_red()
	the_buy(2)
end

function buy_cyan()
	the_buy(3)
end

function buy_yellow()
	the_buy(4)
end

function buy_white()
	the_buy(5)
end

function buy_none()
	Talk(1,"","Nhất bang chi chủ, là một nhân vật bậc thầy làm sao không biết đây rốt cuộc là ngựa gì chứ? Thứ lỗi, xem ra tại hạ đã nhìn lầm người!")
end

function the_buy(i)
	SetTaskTemp(49,i)
	x = GetTaskTemp(17)
	if (x == 1000) then
		Say("Không sai! Người quả thật là anh hùng. Tại hạ vốn chẳng muốn bán con ngựa này đâu, nhưng vì đang cần gấp 1000 lượng bạc, vã lại nhìn thấy anh hùng cũng thật sự thích nó nên nén lòng mà bán nó cho anh hùng, mong rằng anh hùng hãy thương yêu nuôi dưỡng nó ",2,"không sao đâu, ta nhất định sẽ đối xử tốt với nó mà /buy_yes","Nhất thời làm sao tìm ra được số tiền này /buy_no")
	else
		Say("Không sai! Người quả thật là anh hùng. Tại hạ vốn chẳng muốn bán con ngựa này đâu, nhưng vì đang cần gấp 1500 lượng bạc, vã lại nhìn thấy anh hùng cũng thật sự thích nó nên nén lòng mà bán nó cho anh hùng, mong rằng anh hùng hãy thương yêu nuôi dưỡng nó ",2,"không sao đâu, ta nhất định sẽ đối xử tốt với nó mà /buy_yes","Nhất thời làm sao tìm ra được số tiền này /buy_no")
	end
end

function buy_yes()
	x = GetTaskTemp(17)
	if (GetCash() >= x * 10000) then
		i = GetTaskTemp(49)
		if (x == 1000) then			-- 是优惠价买的，为变量赋值，并且记住买的是什么颜色马
			SetTask(97,100+i)
		end
		Pay(x * 10000)
		AddItem(0,10,5,i,0,0,0)
		Talk(1,"","Ngựa ơi ngựa! Từ đây về sau ngươi hãy đi theo vị anh hùng này nhé, nhất định phải ngoan ngoãn đó!")
	else
		Talk(1,"","Ta hiện giờ trong người không mang theo đủ ngân lượng, huynh tạm thời cầm đỡ số tiền này vậy!")
	end
end

function buy_no()
	Talk(1,"","Không lẽ số tiền này lại làm khó anh hùng sao")
end
