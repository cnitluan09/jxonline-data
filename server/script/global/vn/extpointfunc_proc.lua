G_COIN = 20 -- 1 lan rut duoc bao nhieu tien dong, mac dinh 20, by Giangleloi
function OnExtPointChange_Proc(nExtPointIndex, nChangeValue)
	if (ExtFunTab[nExtPointIndex + 1] == nil) then
		return 0;
	end
	ExtFunTab[nExtPointIndex + 1](nChangeValue)
	return 1;
end

function OnPayYuanBao(nChangeValue)
	nValue = -nChangeValue
	if (nValue == 1) then
	
		AddStackItem(G_COIN,4,417,1,1,0,0,0)--Add G_COIN tien dong
		SaveNow();
		WriteGoldLog( GetAccount().."("..GetName()..") MAKE a SILVER with a LOW CARD", 0, 1, 0, 0 );
		local nCurValue = GetExtPoint(1)
		WriteLog(date("%Y%m%d %H%M%S").."\t".." Tài khoản"..GetAccount().."\t"..GetName().."\t".."Đã Rút Tiền Đồng Thành Công"..nCurValue*10)
 		Say("Khách quan đã rút thành công 20 Tiền đồng! Xin kiểm tra lại!", 0)
		Msg2Player("Nhận được 20 Tiền đồng!");
 	elseif( nValue > 1) then
			WriteGoldLog(GetAccount().."("..GetName()..") PAY EXPOINT ERROR ON YUANBAO , MUST PAY(1) BUT PAY("..nValue..")!!!!", 0,0,0,0)
			Msg2Player("Có lỗi xảy ra trong quá trình quy đổi! Xin liên hệ GM để sửa lỗi!")
	else
			WriteGoldLog(GetAccount().."("..GetName()..") PAY EXPOINT ERROR ON YUANBAO PAYVALUE <= 0", 0,0,0,0)
			Say("Xin lỗi, khách quan không không có gửi Tiền đồng ở chỗ bổn trang!", 0)
	end
end

ExtFunTab=
{
	nil,
-- 	OnPayYuanBao,
 	nil,
 	nil,
 	nil,
 	nil,
 	nil,
 	nil
};
