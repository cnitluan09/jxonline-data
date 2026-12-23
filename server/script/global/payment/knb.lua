-- Hệ thống KNB tại NPC Tiền Trang

PAYMENT_KNB_RENEWALTIME = 1; -- Số lượng KNB để đổi ra thời hạn chơi
PAYMENT_VALUE_COIN = 100; --Số lượng tiền đồng được đổi ra từ KNB

function PaymentSystemKNB()
	local tbOpt = {"Ngươi tìm ta có việc gì?"};
		tinsert(tbOpt, "Ta muốn rút KNB/WithDrawnKNB")
		tinsert(tbOpt, "Ta muốn kiểm tra KNB/CheckCountKNB")
		tinsert(tbOpt, "Ta muốn đổi KNB ra tiền đồng/ChangeKNBToCoin")
		--tinsert(tbOpt, "Ta muốn đổi KNB ra tiền vạn/ChangeKNBToCash")
		tinsert(tbOpt, "Ta muốn dùng "..PAYMENT_KNB_RENEWALTIME.." KNB đổi 7 ngày chơi/ChangeKNBTo7Day")
		tinsert(tbOpt, "Kết thúc đối thoại./no")
	CreateTaskSay(tbOpt)
end

function WithDrawnKNB()
	if (SYSCFG_GAMEBANK_GOLDSILVER_OPEN ~= 1) then
		Talk(1,"","Thật xin lỗi! Tiền trang hiện đang được sửa chữa, lần sau sau hãy đến.")  
	return end

	if (GetBoxLockState() ~= 0) then
		Say("Trước khi tiến hành rút <color=red>KNB<color>. Yêu cầu người chơi mở mật khẩu rương trước!", 0)
	return end
	
	local nKNB = GetExtPoint(1);
	if (nKNB >= 32768) then
		Talk(1,"", "Phát hiện có sai sót, vui lòng liên hệ GM về sự cố này!")
	return end
	
	if (nKNB <= 0) then
		Talk(1,"","Bạn không có gửi bất kỳ <color=red>KNB<color> nào ở đây cả!")
	return end
	
	AskClientForNumber("WithDrawnKNBEnter", 1, nKNB, "Nhập số lượng:")
end

function WithDrawnKNBEnter(nNum)
	if (CalcFreeItemCellCount() < nNum) then
		Talk(1, "", format("Hành trang của bạn không đủ %d ô trống, vui lòng sắp xếp lại.",nNum))
	return end
	
	PayExtPoint(1, nNum)
	Msg2Player("Hệ thống đang tiến hành rút KNB, vui lòng không thoát game để trách sảy ra tình trạng mất đồ.")
end

function ExtPointChange(nExtPointIndex, nChangeValue)
	nExtPoint = -nChangeValue;
	if (nExtPoint > 0) then
		for i = 1, nExtPoint do
			AddItem(4,343,1,0,0,0)
		end
		AddCardPayment(nExtPoint);
		SaveNow();
		Msg2Player(format("Bạn đã rút %d KNB tại Tiền Trang (Lâm An)", nExtPoint))
		Say(format("Bạn đã rút thành công %d KNB, còn gửi lại %d KNB", nExtPoint, GetExtPoint(nExtPointIndex)),0)
		WriteLog(format("[%s]\tTài khoản: %s Tên người chơi: %s đã rút %d KNB, số lượng còn lại là %d", date("%Y%m%d %H%M%S"),GetAccount(),GetName(),nExtPoint,GetExtPoint(nExtPointIndex)))
	end
end

function CheckCountKNB()
	if (SYSCFG_GAMEBANK_GOLDSILVER_OPEN ~= 1) then
		Talk(1,"","Thật xin lỗi! Tiền trang hiện đang được sửa chữa, lần sau sau hãy đến.")  
	return end
	
	local nCount = GetExtPoint(1);
	if (nCount <= 0) then
		Talk(1,"","Bạn không có gửi KNB nào cho ta cả!")
	return end
	
	Say(format("Bạn đang gửi ở đây <color=red>%d KNB<color>", nCount), 0)
end

function ChangeKNBTo7Day()
	if (SYSCFG_GAMEBANK_GOLDSILVER_OPEN ~= 1) then
		Talk(1,"","Thật xin lỗi! Tiền trang hiện đang được sửa chữa, lần sau sau hãy đến.")  
	return end

	if (GetBoxLockState() ~= 0) then
		Say("Trước khi tiến hành rút <color=red>KNB<color>. Yêu cầu người chơi mở mật khẩu rương trước!", 0)
	return end
	
	if (CalcEquiproomItemCount(4,343,1,-1) < 1) then
		Talk(1,"","Ngươi không mang theo <color=red>KNB<color>, làm sao mà đổi đây?")
	return end
	
	Say("Ngươi chắc chắn muốn gia hạn chứ?",2,
	"Đúng rồi!/ChangeKNBToDayConfirm",
	"Không đổi./no")
end

function ChangeKNBToDayConfirm()
	if (CalcEquiproomItemCount(4,343,1,-1) <= PAYMENT_KNB_RENEWALTIME) then
		Talk(1,"", format("Bạn không có đủ <color=red>%d Tiền Đồng<color>", PAYMENT_KNB_RENEWALTIME))
	return end
	
	if (CalcEquiproomItemCount(4,343,1,-1) > 0) then
		if (ConsumeEquiproomItem(1,4,343,1,-1) ~= 1) then
			Msg2Player("Quy đổi thành giờ chơi thất bại!");
		return end
		UseSilver(1,1,1);
		SaveNow();
		Say(format("Bạn đã dùng <color=red>%d KNB<color> đổi lấy 7 ngày chơi thành công! Vui lòng kiểm tra lại!", PAYMENT_KNB_RENEWALTIME), 0)
	end
end

function ChangeKNBToCash()
	local tbSay = {"Ngươi muốn đổi bao nhiêu?"};
		tinsert(tbSay, "Dùng 1 KNB đổi ra 1000 vạn lượng/KNB100_Cash1000")
		tinsert(tbSay, "Kết thúc đối thoại./no")
	CreateTaskSay(tbSay)
end

function KNB100_Cash1000()
	if (CalcEquiproomItemCount(4,343,1,-1) < 1) then
		Talk(1,"","Bạn không đủ <color=red>1 KNB<color> để đổi lấy <color=red>1000 vạn lượng<color>. Cố gắng tích góp đến khi nào đủ rồi quay lại đâynhé!")
	return end
	
	ConsumeEquiproomItem(1,4,343,1,-1)
	Earn(1000*10000);
	Msg2Player("Bạn đã dùng <color=yellow>1 KNB<color> đổi lấy <color=yellow>1000 vạn lượng<color> tại Tiền Trang.")
end

function ChangeKNBToCoin()
	local nKNB = CalcEquiproomItemCount(4,343,1,-1);
	if (nKNB <= 0) then
		Talk(1,"","Bạn không đủ mang theo tiền, không thể tiến hành.")
	return end
	
	AskClientForNumber("ChangeKNBToCoinConfirm", 1, nKNB, "Nhập số lượng KNB đổi:")
end

function ChangeKNBToCoinConfirm(n_count)
	local n_coincount = CalcEquiproomItemCount(4,343,1,-1);
	if (n_coincount < n_count) then
		Talk(1, "", format("Quy đổi thất bại! Bạn không đủ <color=red>%d KNB<color> để đổi thành <color=red>%d tiền đồng<color>", n_count, n_count*PAYMENT_VALUE_COIN))
	return end
	ConsumeEquiproomItem(n_count,4,343,1,-1);
	for i = 1, n_count*PAYMENT_VALUE_COIN do
		AddItem(4,417,1,0,0,0);
	end
	Msg2Player(format("Bạn đã đổi <color=yellow>%d KNB<color> lấy <color=yellow>%d tiền đồng<color>", n_count, n_count*PAYMENT_VALUE_COIN))
end