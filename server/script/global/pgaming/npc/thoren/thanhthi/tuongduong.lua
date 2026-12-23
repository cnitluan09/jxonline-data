Include("\\script\\global\\global_tiejiang.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\thoren\\allthoren.lua")

TIEJIANG_DIALOG = "<dec><npc>Tại đây chuyên làm binh khí cho quân đội nên rất bận rộn. Cần loại vũ khí nào thì chọn tự nhiên nhé."

function main(sel)
if TatNPCThoRenAllThanh == 1 and ScriptMuaTBThoRen ~= 1 then
	Talk(1,"","Tính năng này hiện tại đang tạm đóng!")
	return 1
elseif TatNPCThoRenAllThanh == 1 and ScriptMuaTBThoRen == 1 then
	local tbOpt = {
		{"Giao Dịch",scriptthorenall},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua gì?<color>", tbOpt)
else
	UTask_wd = GetTask(5);
	UTask_wd60sub = GetByte(GetTask(17),2)
	if (UTask_wd == 60*256+20) then
		if (UTask_wd60sub == 2) then 
			Talk(2, "", "Nay chiến sự mặt trận khẩn cấp, quan binh quân giới lại không đủ, ông có thể mau chóng rèn một lô binh khí cho chiến trường không?", "Không giấu gì ngươi, lúc này ta ngày đêm làm việc. Nhưng vì số lượng quá lớn, nên số khoáng thạch trong kho đã không đủ dùng!<color=Red>Từ Thiết Khoáng, Lượng Ngân Khoáng và Xích Đồng khoáng<color>đều đã dùng hết. Ngươi có thể đến <color=Red>phía Tây Nam<color> giúp ta tìm khoáng thạch không?")
			SetTask(17, SetByte(GetTask(17),2,5))
			AddNote("Thợ rèn (193,201) cho biết: muốn chế tạo binh khí cần có 3 loại khoáng thạch là: Xích Đồng Khoáng, Từ Thiết Khoáng, Lượng Ngân Khoáng, có thể tìm thấy chúng ở bên ngoài  rừng hướng Tây Nam  của Tương Dương.")
		elseif (UTask_wd60sub == 5) then 
			if ( HaveItem(138) == 1 and HaveItem(118) == 1 and HaveItem(121) == 1) then
				Talk(2, "", "Ta đã tìm được khoáng thạch, hy vọng những khoáng thạch này có thể tạo ra những binh khí tốt nhất, giúp các binh sĩ chống Kim binh", "Mọi người chí cao như núi, nhất định sẽ đuổi được lũ ngoại xâm!")
				DelItem(138)
				DelItem(118)
				DelItem(121)
				SetTask(17, SetByte(GetTask(17),2,8))
				AddNote("Tìm đủ 3 loại khoáng thạch giao cho thợ rèn giải quyết được vấn đề không đủ binh khí chống Kim.")
				Msg2Player("Tìm đủ 3 loại khoáng thạch giao cho thợ rèn giải quyết được vấn đề không đủ binh khí chống Kim.")
			else
				tiejiang_city("Không có khoáng thạch thì ta không có cách nào tạo vũ khí được! Ngươi có thể đến <color=Red>khu rừng phía nam ngoài thành<color> lấy một ít <color=Red> Từ Thiết Thạch, Lượng Ngân Khoáng và Xích Đồng Khoáng<color>?")
			end
		else
			tiejiang_city()
		end		
	else
		tiejiang_city()
	end
end
end;

function yes()
	Sale(10);  			
end;

