function  main(nItem)
	Say("<#>Mặt nạ tổ đội giúp cho tất cả thành viên trong đội trở nên giống nhau trong 2 giờ, muốn sử dụng không?", 2, "Tổ đội ta sẽ cải trang giống nhau./#yes("..nItem..")", "Tạm thời không/no");
	return 1
end

function yes(nItem)
	if(GetTeamSize() <= 0) then
		Msg2Player("Không có trong đội ngũ, không thể sử dụng đạo cụ này");
		return 1
	end
	local teamid = GetTeam();
	local name = GetName()
	local nfeature = GetItemParam(nItem, 1);
	if RemoveItemByIndex(nItem) ~= 1 then
		return
	end	
	ChangeTeamFeature(teamid, nfeature, 129600);
	Msg2Team(name.."Sử dụng mặt nạ đội ngũ, đội viên cải trang giống nhau, kéo dài trong 2 giờ.");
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