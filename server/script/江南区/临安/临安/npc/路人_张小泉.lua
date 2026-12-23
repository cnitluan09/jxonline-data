--江南区\临安\临安\npc\路人_张小泉.lua 
--by xiaoyang (2004\4\20)

Include("\\script\\global\\repute_head.lua")

function main()
	Uworld121 = GetTask(121)
	Uworld38 = GetByte(GetTask(38),1)
	if (Uworld121 < 10) and (GetLevel() >= 90) and (GetReputeLevel(GetRepute()) >= 5) and (Uworld38 == 127) and (GetFaction() ~= "tianwang") then
		Talk(3,"Uworld121_get","Xin chào vị bằng hữu!","Tại hạ ngưỡng mộ tài nghệ làm kéo của Trương gia đã lâu, hôm nay tương kiến, quả là tiếng đồn không sai","Không biết các hạ có thể giúp cho một việc không?","Sẵn sàng!")
	elseif (Uworld121 == 10) and (HaveItem(373) == 0) then
		Talk(1,"","Ta cũng rất phục các hạ! Kéo chưa lấy đã vội đi! Gặp thần tiên cũng chưa chắc đã vội như vậy!")
		AddEventItem(373)
		Msg2Player("Tiếp nhận lấy kéo của Trương Tiểu Tuyền ")
	else
		if (random(0,1) == 0) then
			Talk(1,"","Nhà ta 3 đời đều rèn kéo, vốn cũng có chút tiếng tăm ở vùng này. Cha ta muốn ta kế thừa tổ nghiệp, sau này sẽ mở thêm một xưởng rèn kéo, nhưng ta không đồng ý ")
		else
			Talk(1,"","Những người trong họ tộc đều không hiểu chút gì về chí hướng của ta. Ta muốn đi khảo thí tìm chút công danh,Sau này có thể làm được quan to. Ta không muốn suốt đời này đều bị người ta coi khinh chỉ là một anh thợ rèn kéo")
		end
	end
end

function Uworld121_get()
	if (GetCamp() == 0) and (GetTask(75) < 255) then		-- 白名未学野球拳的，不允许接任务
		Talk(1,"","Không được! Xem cái bộ dạng không cản được gió của ngươi thì chắc không làm được chuyện này")
	else
		Say("ở đây có một cây kéo đã được tinh luyện. Mong nhờ các hạ chuyển giúp đến cho Sứ giả Hà Mộ Tuyết đại nhân ở Thúy Yên môn",2,"Sớm đã nghe Danh tiếng của Hà TiênTử. Lần này thật làm cơ hội ngàn vàng để được tương kiến /Uworld121_getjd","Nhưng ta vì cái gì mà phải đi xa như vậy? Huống hồ ta và các hạ lại chưa từng quen biết! Xin lỗi! Ta thật không thể giúp được! /Uworld121_no") --ẩẻẻủặụả¯
	end
end

function Uworld121_getjd()
	AddEventItem(373)
	Msg2Player("Nhận lấy kéo của Trương Tiểu Tuyền ")
	AddNote("Nhận lấy kéo sau đó đi thẳng về hướng Thúy Yên môn ")
	SetTask(121,10) --设置任务变量为10
end

function Uworld121_no()
end
