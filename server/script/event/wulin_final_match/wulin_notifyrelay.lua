Include("\\script\\event\\wulin_final_match\\ticketinfo.lua")
IncludeLib("LEAGUE")
function wl_OnCreateLeague(nLeagueType,szLeagueName, szMemberName, bSucceed)
	print("Call wl_OnCreateLeague("..tostring(nLeagueType)..","..tostring(szLeagueName)..","..tostring(szMemberName)..","..tostring(bSucceed)..").")
	
	if(nLeagueType > 25) then
		print("League type error on build wulin final league.")
		return 0
	end
	
	if(bSucceed > 0) then
		local pappid = SearchPlayer(szMemberName)
		if (pappid > 0) then
				PlayerIndex = pappid
				Say("Chúc mừng! Thành lập "..TAB_TICKETINFO[nLeagueType - 10][1].." đã thành công",0)
				--SetTask(TK_WL_TICKET_FACTION1 + nLeagueType - 10 - 1, 1)
		end
		AddLocalNews("Chúc mừng đã hoàn tất đặt tên chiến đội "..TAB_TICKETINFO[nLeagueType-10][1].." có thể gia "..szLeagueName.." ")
		return 0
	end
	print("wl_oncreateleague")
end

function wl_OnAddMember(nLeagueType,szLeagueName, szMemberName, bSucceed)
	print("wl_onaddmember")
	print("nleague"..nLeagueType)
	if(bSucceed > 0) then
		local pappid = SearchPlayer(szMemberName)
		if (pappid > 0) then
				PlayerIndex = pappid
				local lid = LG_GetLeagueObj(nLeagueType, szLeagueName)
				if (not FALSE(lid)) then
					leaguename, time, count = LG_GetLeagueInfo(lid)
					if (count == 1) then
						Say("Chúc mừng ngươi đã kiến lập thành công"..tostring(TAB_TICKETINFO[nLeagueType - 10][1]).." trở thành <color=red>"..szLeagueName.."<color>!" , 0)
						wl_delleaguecard( nLeagueType-10 )
					else
						Say("Chúc mừng đã đặt tên chiến đội thnàh công"..tostring(TAB_TICKETINFO[nLeagueType - 10][1]).." trở thành <color=red>"..szLeagueName.."<color>!" , 0)
					end
				end
				--SetTask(TK_WL_TICKET_FACTION1 + nLeagueType - 10 - 1, 1)
			AddLocalNews("Chúc mừng người chơi"..GetName().."đã gia nhập chiến đội, trở thành"..szLeagueName.." ")
		end
	end
end

function wl_delleaguecard( matchtype )
	local cardid = 406 + matchtype
	local count = CalcEquiproomItemCount( 6, 1, cardid, 1 )
	if ( count > 0 ) then
		DelCommonItem(6, 1, cardid)
	end
end