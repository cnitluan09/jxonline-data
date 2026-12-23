Include("\\script\\lib\\basic.lua")

COIN_EXTPOINT = 3

function takeCoin()
	Say("Trong thời gian từ 25-09-2009 đến 24h 01-11-2009 sẽ diễn ra hoạt động khuyến mãi mừng Trung Thu Lễ Hội. Quý khách nạp thẻ sẽ ngẫu nhiên được tặng Tiền đồng vào tài khoản.",2,"Cho ta nhận tiền đồng/wantCoin","Ta biết rồi/OnCancel")
end;

function wantCoin()
	local nExtValue = GetExtPoint(COIN_EXTPOINT)
	
	if (nExtValue <= 0) then
		Say("Xin mời Quý khách nạp thẻ để có cơ hội nhận Tiền đồng!",0)
		return
	end
	
	Say("Hiện tại Quý khách có tổng cộng <color=yellow>"..nExtValue.."<color> tiền đồng trong tài khoản. Xác nhận lấy ra hết chứ?",2,"Đúng rồi, ta muốn lấy/sureCoin","Hiện tại ta chưa cần/OnCancel")
end;

function sureCoin()
	local nExtValue = GetExtPoint(COIN_EXTPOINT)
	
	if (nExtValue <=0 ) then
		Say("Có lỗi xảy ra khi rút tiền đồng. Xin liên hệ bộ phận kỹ thuật",0)
		return
	end
	
	local nMod = mod(nExtValue, 100)
	local nReal = nExtValue / 100
	if (nMod ~= 0) then nReal = nReal + 1 end
	
	if (CalcFreeItemCellCount() < nReal) then
		Say("Ông chủ Tiền Trang: Hành trang không đủ chỗ trống, hãy sắp xếp lại hành trang.",0)
		return
	end
	
	local nFinish = 0
	local nCoin = nExtValue
	
	while (nFinish == 0) do
		if (nCoin <= 100) then
			PayExtPoint(COIN_EXTPOINT, nCoin)
			AddStackItem(nCoin,4,417,1,1,0,0,0)
			nFinish = 1
		else
			PayExtPoint(COIN_EXTPOINT, 100)
			AddStackItem(100,4,417,1,1,0,0,0)
			nCoin = nCoin - 100
		end
	end

	Say("Tiền đồng của Quý khách đây, xin hãy nhận lấy. Chúc Quý khách vui vẻ.",0)
	Msg2Player("Bạn nhận được "..nExtValue.." tiền đồng")
	WriteLog(format("[VNGPROMOTION]\tDate:%s\tAccount:%s\tName:%s\ttake:%s coin",GetLocalDate("%y-%m-%d %H:%M:%S"),GetAccount(),GetName(),nExtValue))
end;

function OnCancel()
end;
