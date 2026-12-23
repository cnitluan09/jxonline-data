Include( "\\script\\item\\checkmapid.lua" )
IncludeLib("SETTING")
SJ_TRAPITEM_COUNT = 50
function EatMedicine(nItemIdx)
	local _,_,detail = GetItemProp(nItemIdx)
	local n_param = tonumber(GetItemParam(nItemIdx,1)) + 1
	local s_name = GetItemName(nItemIdx)
	local n_curtime = GetGameTime();		--秒
	local n_lasttime = GetTaskTemp(113);
	
	if (ST_IsRideHorse() == 1) then
		Msg2Player("Cưỡi ngựa không thể sử dụng vật phẩm này!")
		return -1
	end;
	
	if (n_curtime <= n_lasttime) then
		Msg2Player("1 giây sau mới có thể tiếp tục sử dụng!")
		return -1
	end;
	
	if(detail == 393) then --穿心令
		if ( GetLevel() >= 40 and GetLevel() <= 79) then
			CastSkill( 343,7);	
			Msg2Player("Bạn đã sử dụng 1 Xuyên Tâm Lệnh");
		elseif ( GetLevel() >= 80 and GetLevel() <= 119) then
			CastSkill( 343,9);	
			Msg2Player("Bạn đã sử dụng 1 Xuyên Tâm Lệnh");
		else
			CastSkill( 343,14);	
			Msg2Player("Bạn đã sử dụng 1 Xuyên Tâm Lệnh");
		end
	end
	
	if(detail == 394) then --毒刺令
		if ( GetLevel() >= 40 and GetLevel() <= 79) then
			CastSkill( 303,5);	
			Msg2Player("Bạn đã sử dụng 1 Độc Thứ Lệnh");
		elseif ( GetLevel() >= 80 and GetLevel() <= 119) then
			CastSkill( 303,8);	
			Msg2Player("Bạn đã sử dụng 1 Độc Thứ Lệnh");
		else
			CastSkill( 303,12);	
			Msg2Player("Bạn đã sử dụng 1 Độc Thứ Lệnh");
		end
	end	

	if(detail == 395) then --寒冰令
		if ( GetLevel() >= 40 and GetLevel() <= 79) then
			CastSkill(345 ,7);	
			Msg2Player("Bạn đã sử dụng 1 Hàn Băng Lệnh");
		elseif ( GetLevel() >= 80 and GetLevel() <= 119) then
			CastSkill(345 ,9);	
			Msg2Player("Bạn đã sử dụng 1 Hàn Băng Lệnh");
		else
			CastSkill( 345,14);	
			Msg2Player("Bạn đã sử dụng 1 Hàn Băng Lệnh");
		end
	end
	
	if(detail == 396) then --地火令
		if ( GetLevel() >= 40 and GetLevel() <= 79) then
			CastSkill( 347,7);	
			Msg2Player("Bạn đã sử dụng 1 Địa Hỏa Lệnh");
		elseif ( GetLevel() >= 80 and GetLevel() <= 119) then
			CastSkill( 347,9);	
			Msg2Player("Bạn đã sử dụng 1 Địa Hỏa Lệnh");
		else
			CastSkill( 347,14);	
			Msg2Player("Bạn đã sử dụng 1 Địa Hỏa Lệnh");
		end
	end
	
	if(detail == 397) then --雷击令
		if ( GetLevel() >= 40 and GetLevel() <= 79) then
			CastSkill( 349,7);	
			Msg2Player("Bạn đã sử dụng 1 Lôi Kích Lệnh");
		elseif ( GetLevel() >= 80 and GetLevel() <= 119) then
			CastSkill( 349,9);	
			Msg2Player("Bạn đã sử dụng 1 Lôi Kích Lệnh");
		else
			CastSkill( 349,14);	
			Msg2Player("Bạn đã sử dụng 1 Lôi Kích Lệnh");
		end
	end		
	
	SetTaskTemp(113, GetGameTime());	--记下最后次使用的时间
	
	if ((n_param) >= SJ_TRAPITEM_COUNT) then
		RemoveItemByIndex(nItemIdx)
		Msg2Player("<#> "..s_name.."<#> đã sử dụng"..SJ_TRAPITEM_COUNT.."<#> lần, không thể dùng được nữa!")
	else
		SetSpecItemParam(nItemIdx,1,n_param)
		SyncItem(nItemIdx)
		Msg2Player("<#> "..s_name.."<#> còn có thể sử dụng"..(SJ_TRAPITEM_COUNT - n_param).."<#> lần")
	end
	return -1
end

function GetDesc( nItemIdx )
	local szDesc = ""
	local n_param = tonumber(GetItemParam( nItemIdx, 1 ))
	szDesc = szDesc..format("\nCó thể sử dụng<color=yellow>%d<color>lần", (SJ_TRAPITEM_COUNT - n_param));
	return szDesc;
end

