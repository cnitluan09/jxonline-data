-- Hệ thống tiền đồng tại NPC Tiền Trang

PAYMENT_COIN_RENEWALTIME = 20; -- Số lượng tiền đồng để đổi ra thời hạn chơi
PAYMENT_COIN_TO_1KNB = 100;

function PaymentSystemCoin()
	local tbOpt = {"Ngươi tìm ta có việc gì?"};
		tinsert(tbOpt, "Ta muốn rút Tiền Đồng/WithDrawnCoin")
		tinsert(tbOpt, "Ta muốn kiểm tra Tiền Đồng/CheckCountCoin")
		tinsert(tbOpt, "Ta muốn đổi tiền đồng ra KNB/ChangeCoinToKNB")
		tinsert(tbOpt, "Ta muốn đổi tiền đồng ra tiền vạn/ChangeCoinToCash")
		tinsert(tbOpt, "Ta muốn dùng "..PAYMENT_COIN_RENEWALTIME.." Tiền Đồng đổi 7 ngày chơi/ChangeCoinTo7Day")
		tinsert(tbOpt, "Kết thúc đối thoại./no")
	CreateTaskSay(tbOpt)
end

function WithDrawnCoin()
	if (SYSCFG_GAMEBANK_GOLDSILVER_OPEN ~= 1) then
		Talk(1,"","Thật xin lỗi! Tiền trang hiện đang được sửa chữa, lần sau sau hãy đến.")  
	return end

	if (GetBoxLockState() ~= 0) then
		Say("Trước khi tiến hành rút <color=red>Tiền đồng<color>. Yêu cầu người chơi mở mật khẩu rương trước!", 0)
	return end
	
	local nCoin = GetExtPoint(1);
	if (nCoin >= 100000) then
		Talk(1,"", "Phát hiện có sai sót, vui lòng liên hệ GM về sự cố này!")
	return end
	
	if (nCoin <= 0) then
		Talk(1,"","Bạn không có gửi bất kỳ <color=red>Tiền đồng<color> nào ở đây cả!")
	return end
	
	AskClientForNumber("WithDrawnCoinEnter", 1, nCoin, "Nhập số lượng:")
end

function WithDrawnCoinEnter(nNum)
	local n_count = GetRoomCoinCount(nNum)
	if (CalcFreeItemCellCount() < 5) then
		Talk(1, "", format("Hành trang của bạn không đủ %d ô trống, vui lòng sắp xếp lại.",n_count))
	return end
	
	PayExtPoint(1, nNum)
	Msg2Player("Hệ thống đang tiến hành rút tiền đồng, vui lòng không thoát game để trách sảy ra tình trạng mất đồ.")
end

function ExtPointChange(nExtPointIndex, nChangeValue)
	nExtPoint = -nChangeValue;
	if (nExtPoint > 0) then
		for i = 1, nExtPoint do
			AddItem(4,417,1,0,0,0)
		end
		AddCardPayment(nExtPoint);
		SaveNow();
		Msg2Player(format("Bạn nhận được %d Tiền Đồng tại Tiền Trang (Lâm An)", nExtPoint))
		Say(format("Bạn đã rút thành công %d Tiền Đồng, còn gửi lại %d Tiền Đồng", nExtPoint, GetExtPoint(nExtPointIndex)),0)
		WriteLog(format("[%s]\tTài khoản: %s Tên người chơi: %s đã rút %d Tiền Đồng, số lượng còn lại là %d", date("%Y%m%d %H%M%S"),GetAccount(),GetName(),nExtPoint,GetExtPoint(nExtPointIndex)))
	end
end

function GetRoomCoinCount(n_count)
	local n_maxstack = 100;
	local n_roomcount = 0;
	local n_coin = 0;
	for i = 1, n_count do
		n_coin = n_coin + 1;
		if (n_coin >= n_maxstack) then
			n_roomcount = n_roomcount + 1;
			n_coin = 0;
		end
	end
return n_roomcount end

function CheckCountCoin()
	if (SYSCFG_GAMEBANK_GOLDSILVER_OPEN ~= 1) then
		Talk(1,"","Thật xin lỗi! Tiền trang hiện đang được sửa chữa, lần sau sau hãy đến.")  
	return end
	
	local nCount = GetExtPoint(1);
	if (nCount <= 0) then
		Talk(1,"","Bạn không có gửi Tiền Đồng nào cho ta cả!")
	return end
	
	Say(format("Bạn đang gửi ở đây <color=red>%d Tiền Đồng<color>", nCount), 0)
end

function ChangeCoinTo7Day()
	if (SYSCFG_GAMEBANK_GOLDSILVER_OPEN ~= 1) then
		Talk(1,"","Thật xin lỗi! Tiền trang hiện đang được sửa chữa, lần sau sau hãy đến.")  
	return end

	if (GetBoxLockState() ~= 0) then
		Say("Trước khi tiến hành rút <color=red>Tiền đồng<color>. Yêu cầu người chơi mở mật khẩu rương trước!", 0)
	return end
	
	if (CalcEquiproomItemCount(4,417,1,-1) <= 0) then
		Talk(1,"","Ngươi không mang theo <color=red>Tiền Đồng<color>, làm sao mà đổi đây?")
	return end
	
	Say("Ngươi chắc chắn muốn gia hạn chứ?",2,
	"Đúng rồi!/ChangeCoinToDayConfirm",
	"Không đổi./no")
end

function ChangeCoinToDayConfirm()
	if (CalcEquiproomItemCount(4,417,1,-1) <= PAYMENT_COIN_RENEWALTIME) then
		Talk(1,"", format("Bạn không có đủ <color=red>%d Tiền Đồng<color>", PAYMENT_COIN_RENEWALTIME))
	return end
	
	if (CalcEquiproomItemCount(4,417,1,-1) > 0) then
		if (ConsumeEquiproomItem(1,4,417,1,-1) ~= 1) then
			Msg2Player("Quy đổi thành giờ chơi thất bại!");
		return end
		UseSilver(1,1,1);
		SaveNow();
		Say(format("Bạn đã dùng <color=red>%d Tiền Đồng<color> đổi lấy 7 ngày chơi thành công! Vui lòng kiểm tra lại!", PAYMENT_COIN_RENEWALTIME), 0)
	end
end

function ChangeCoinToCash()
	local tbSay = {"Ngươi muốn đổi bao nhiêu?"};
		tinsert(tbSay, "Dùng 100 tiền đồng đổi ra 1000 vạn lượng/Coin100_Cash1000")
		tinsert(tbSay, "Kết thúc đối thoại./no")
	CreateTaskSay(tbSay)
end

function Coin100_Cash1000()
	if (CalcEquiproomItemCount(4,417,1,-1) < 100) then
		Talk(1,"","Bạn không đủ <color=red>100 tiền đồng<color> để đổi lấy <color=red>1000 vạn lượng<color>. Cố gắng tích góp đến khi nào đủ rồi quay lại đâynhé!")
	return end
	
	ConsumeEquiproomItem(100,4,417,1,-1)
	Earn(1000*10000);
	Msg2Player("Bạn đã dùng <color=yellow>100 tiền đồng<color> đổi lấy <color=yellow>1000 vạn lượng<color> tại Tiền Trang.")
end

function ChangeCoinToKNB()
	local nCoint = CalcEquiproomItemCount(4,417,1,-1);
	if (nCoint <= 0) then
		Talk(1,"","Bạn không đủ mang theo tiền, không thể tiến hành.")
	return end
	
	AskClientForNumber("ChangeCoinToKNBConfirm", 1, nCoint, "Nhập số lượng đổi KNB:")
end

function ChangeCoinToKNBConfirm(n_count)
	local n_coincount = CalcEquiproomItemCount(4,417,1,-1);
	local n_curcount = PAYMENT_COIN_TO_1KNB*n_count;
	if (n_coincount < n_curcount) then
		Talk(1, "", format("Quy đổi thất bại! Bạn không đủ <color=red>%d tiền đồng<color> để đổi thành <color=red>%d KNB<color>", n_curcount, n_count))
	return end
	ConsumeEquiproomItem(n_curcount,4,417,1,-1);
	for i = 1, n_count do
		AddItem(4,343,1,0,0,0);
	end
	Msg2Player(format("Bạn đã đổi <color=yellow>%d tiền đồng<color> lấy <color=yellow>%d KNB<color>", n_curcount, n_count))
end