Include("\\script\\missions\\hsbattle\\hshead.lua");

function CheckCondition()
	if ( GetLevel() >= 60 ) then
		if (Pay(MS_SIGN_MONEY) == 1) then
			return 1;
		end;
 	end;
 	Say("Bạn chưa đủ đẳng cấp hoặc không mang đủ tiền, không thể lên Hoa Sơn tuyệt đỉnh", 0);
 	return 0;
end;