-- 扬州 路人NPC 柳大爷（丐帮入门任务）
-- byÊºDan_Deng(2003-07-28)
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
	Uworld30 = GetByte(GetTask(30),2)
	if (Uworld30 == 10) and (HaveItem(72) == 0) then		--入门任务中并且没有该物品
		Say("Phải khen thế nào đây?",4,"Tài phúc /prise_1","Con cháu. /prise_2","công danh /prise_3","Rời khỏi/prise_exit")
	else					--在普通对话中给一点点任务提示。
		i = random(0,2)
		if (i == 0) then
			Talk(1,""," Sống trên đời, cần phải có lòng từ tâm!")
		elseif (i == 1) then
			Talk(1,"","Ha!Ha! Không sai! Không sai! Ta bình sinh mặc dù kham khổ,nhưng bây giờ thì khổ tận cam lai,con cháu lại rất hiếu thuận. Ta đã có thể tự hào với tổ tông của mình rồi!")
		else
			Talk(1,"","Cả đời ta chỉ đeo đuổi một giấc mộng này thôi! Ha! Ha! Xem ra ta là người hạnh phúc nhất trên đời")
		end
	end
end

function prise_1()
	Talk(2,"","Lão gia này, vừa nhìn đã biết người giàu có, gia tài vạn quan!","Không sai không sai! Tuy ta ăn mặc không thiếu, nhưng gia cảnh chỉ bình thường, điều vui nhất là con cháu rất hiếu thuận")
end

function prise_2()
	Talk(4,"","Lão gia, vừa nhìn ta đã biết ông là người giàu có, nhất định là dòng dõi danh gia","Ha!Ha! Không sai! Không sai! Ta bình sinh mặc dù kham khổ, nhưng bây giờ thì khổ tận cam lai,con cháu lại rất hiếu thuận. Ta đã có thể tự hào với tổ tông của mình rồi!","Lão gia! có thể cho ta 1 sợi râu của ông không?","Thằng nhỏ này thật là kỳ quái! Muốn xin một sợi râu của ta để làm gì? Nhưng mà dù sao thì ngươi cũng có duyên với ta đó! Được! Ta tặng ngươi một sợi râu!")
	AddEventItem(72)
	Msg2Player("Có sợi râu từ chỗ lão già. ")
	AddNote("Bạn có một sợi râu ")
end

function prise_3()
	Talk(2,"","Vị lão gia này vừa nhìn đã biết học thức uyên thâm! Thời trai trẻ đã học quá cao trung rồi!","Ta vốn không màng chữ nghĩa, trước giờ chưa để mắt đến công danh, người khen quá làm ta ngại!")
end

function prise_exit()
end
