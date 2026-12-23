Include("\\script\\global\\timerhead.lua")
Include("\\script\\task\\newtask\\education\\jiaoyutasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\hieuthuoc\\allhieuthuoc.lua")

function main()
if TatNPCHieuThuocAllThanh == 1 and ScriptMuaThuoc ~= 1 then
	Talk(1,"","Tính năng này hiện tại đang tạm đóng!")
	return 1
elseif TatNPCHieuThuocAllThanh == 1 and ScriptMuaThuoc == 1 then
	local tbOpt = {
		{"Giao Dịch",scripthieuthuocall},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua thuốc gì?<color>", tbOpt)
else
	UTask_world38 = GetTask(66)
	if (UTask_world38 == 1) then	
  		Say("Ông nội Tiểu Lan là khách quen, ông ta cần thuốc Xạ Hương Hổ Cốt Cao, 750 lượng 1 lọ, nếu có 2 loại nguyên liệu Xạ Hương và Hổ cốt, ta sẽ bốc thuốc miễn phí cho.", 4, "Mua trực tiếp/buy", "Tìm nguyên liệu/source", "Mua loại thuốc khác/yes","Để ta suy nghĩ lại!/no")
	elseif (UTask_world38==2) then
		if (HaveItem(185) == 1) and (HaveItem(142) == 1) then
			if (GetTimerId() > 0) then		
				Talk(1,"","Ngươi đang mang nhiệm vụ cấp bách như thế, mà còn chạy lung tung à?")
				return
			end
			SetTimer(0.5 * CTime * FramePerSec, 6)								
			Talk(2, "", "Ông chủ! Ta đã tìm được Hổ cốt và Xạ hương.", "Hai loại dược liệu này đều có, nữa giờ sau ngươi quay lại lấy!")
			SetTask(66,3)
			DelItem(185)
			DelItem(142)
			AddNote("Sau khi tìm đủ nguyên liệu phải đợi nửa tiếng sau mới chế được thuốc.")
			Msg2Player("Sau khi tìm đủ nguyên liệu phải đợi nửa tiếng sau mới chế được thuốc.")
		else
  			Say("Nếu ngươi có thể tìm được 2 nguyên liệu Xạ hương và Hổ cốt, ta sẽ bốc thuốc miễn phí cho ngươi.", 3, "mua trực tiếp Xạ Hương Hổ Cốt Cao!/buy","Giao dịch/yes", "Không giao dịch/no")
		end
	elseif (UTask_world38 == 3) then				
		i = GetRestSec(6)
		if (i > 0) then
			Say("<#> Thời gian chưa đủ, thuốc chưa làm xong được, ngươi phải chờ đợi thêm."..i.."<#> giây.", 3, "Ta không muốn đợi nữa, để mua trực tiếp cho rồi!/buy","Ta muốn giao dịch/yes", "Vậy thôi đi/no")
		else
			StopTimer()						
			W66_getitem()
		end
	elseif (UTask_world38 == 4) then		
		W66_getitem()
	else
		Say("Ngươi đã ăn 5 cốc tạp lương, không phát hỏa nhức đầu mới lạ! Chỗ ta tuy nhỏ nhưng tuyệt đối không thiếu thứ gì! Ngươi có muốn mua ít thuốc không?", 3, "Giao dịch/yes","Ta đến nhận nhiệm vụ Sơ nhập/yboss", "Không giao dịch/no")
	end
end
end;

function buy()
  	if (GetCash() < 750) then
  		Talk(1,"","Không có tiền thì không thể mua thuốc.")
  	else
  		Pay(750)
  		AddEventItem(186)
  		Msg2Player("Có được Xạ Hương Hổ Cốt Cao.")
  		SetTask(66,5)
  		AddNote("Mua được Xạ Hương Hổ Cốt Cao.")
  		Msg2Player("Mua được Xạ Hương Hổ Cốt Cao.")
		if (GetTimerId() == 6) then			
			StopTimer()
		end
  	end
end

function source()
SetTask(66,2)
AddNote("Cần hai loại nguyên liệu là Xạ Hương và Hổ Cốt để chế thuốc.")
end

function W66_getitem()
	AddEventItem(186)
	Msg2Player("Nhận được Xạ Hương Hổ Cốt Cao.")
	SetTask(66,5)
	AddNote("Nhận được Xạ Hương Hổ Cốt Cao.")
end

function yes()
Sale(91);   		
end;

function no()
end;
