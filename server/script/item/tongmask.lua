if MODEL_GAMESERVER == 1 then
	IncludeLib("TONG")
	Include("\\script\\tong\\tong_header.lua")
end

function  main(nItem)
	local _Name, nTongID = GetTongName()
	if(nTongID == 0) then
		Msg2Player("Không ở trong bang hội, không thể sử dụng đạo cụ này.");
		return 1
	end
	local figure = TONGM_GetFigure(nTongID, GetName())
	if (figure == TONG_MASTER or figure == TONG_ELDER)then
		Say("<#>Mặt nạ bang hội có thể giúp cho toàn thể thành viên cải trang giống nhau trong vòng 3 giờ, có muốn sử dụng không?", 2, "Tổ đội ta sẽ cải trang giống nhau./#yes("..nItem..")", "Tạm thời không/no");
		return 1
	else
		Msg2Player("Chỉ có bang chủ hoặc trưởng lão mới có thể sử dụng đạo cụ này.");
		return 1
	end
end

function yes(nItem)
	local a,b = GetTongName();
	if(b == 0) then
		Msg2Player("Không ở trong bang hội, không thể sử dụng đạo cụ này.");
		return 1
	end
	local figure = TONGM_GetFigure(b, GetName())
	if (figure ~= TONG_MASTER and figure ~= TONG_ELDER)then
		Msg2Player("Chỉ có bang chủ hoặc trưởng lão mới có thể sử dụng đạo cụ này.");
		return 1
	end	
	local name = GetName();
	local nfeature  = GetItemParam(nItem, 1);
	if RemoveItemByIndex(nItem) ~= 1 then
		return
	end
	TONG_ChangeAllMemberFeature(b,nfeature,194400)
	Msg2Tong(b, name.."Sử dụng mặt nạ bang hội, thành viên trên mạng cải trang giống nhau, kéo dài trong 3 giờ.");
end

function GetDesc(nItem)
	local nNpcSettingIdx = GetItemParam(nItem, 1)
	local nAction = random(0, 13)
	local szSpr = GetMaskActionSpr(nNpcSettingIdx, nAction)
	if (not szSpr)then 
		return ""
	end
	return "<spr="..szSpr..">"
end

function no()
end