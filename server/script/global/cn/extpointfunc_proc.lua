COIN=100

function OnExtPointChange_Proc(nExtPointIndex, nChangeValue)
	if (ExtFunTab[nExtPointIndex + 1] == nil) then
		--print("Error!!!!!!!!, No ExtPoint Fun On"..nExtPointIndex)
		--WriteGoldLog("Importacne Error!!!!!!!!, No ExtPoint CallFun On"..nExtPointIndex..", "..GetAccount().." "..GetName().." nExtPointIndex"..nExtPointIndex.." nChangeValue"..nChangeValue, 0, 0, 0, 0)
		return 0;
	end
	ExtFunTab[nExtPointIndex + 1](nChangeValue)
	return 1;
end

function OnPayYuanBao(nChangeValue)
	nValue = -nChangeValue
	if (nValue == 10) then
	--拿银元宝
		 AddStackItem(COIN,4,417,1,1,0,0,0)--add tien dong
		AddItem(4,1326,1,0,0,0)
		SaveNow(); -- 立即存盘
		WriteGoldLog( GetAccount().."("..GetName()..") MAKE a SILVER with a LOW CARD", 0, 1, 0, 0 );
		local nCurValue = GetExtPoint(1)
		WriteLog(date("%Y%m%d %H%M%S").."\t".."Rút Tiền Đồng"..GetAccount().."\t"..GetName().."\t".."Rút "..COIN.." Tiền Đồng còn lại "..nCurValue*20)
 		Say("Ông chủ tiền trang: Đây là "..COIN.." Tiền Đồng của khách quan! Xin nhận lấy!", 0)
		Msg2Player( "Bạn nhận được <color=green>"..COIN.."<color> Tiền Đồng ! và <color=yellow>1 Ngọc Linh Châu<color>");
 	elseif( nValue > 10) then
			WriteGoldLog(GetAccount().."("..GetName()..") PAY EXPOINT ERROR ON YUANBAO , MUST PAY(1) BUT PAY("..nValue..")!!!!", 0,0,0,0)
			Msg2Player("Thao tác Tiền Đồng  bị lỗi, xin liên hệ GM để giải quyết!")
	else
			WriteGoldLog(GetAccount().."("..GetName()..") PAY EXPOINT ERROR ON YUANBAO PAYVALUE <= 0", 0,0,0,0)
			Say("Xin lỗi! Khách quan không có gởi Tiền Đồng  tại bổn tiệm. ", 0)
	end
end

ExtFunTab=
{
	nil,
 	OnPayYuanBao,
 	nil,
 	nil,
 	nil,
 	nil,
 	nil,
 	nil
};
