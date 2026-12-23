
--==================================================-- City War --====================================================--

Include("\\script\\missions\\citywar_global\\infocenter.lua");
Include("\\script\\missions\\citywar_global\\citywar_function.lua");

TB_CITYWAR_ARRANGE = {{3,4, "Phượng Tường"},{1,2, "Thành Đô"},{2,3, "Đại Lý"},{5,6, "Biện Kinh"},{4,5, "Tương Dương"},{0,1, "Dương Châu"},{6,0, "Lâm An"},}		
Ctc3tru_LG_CN_TB_CITYWAR_ARRANGE = {{3,4,"凤翔"},{1,2,"成都"},{2,3,"大理"},{5,6,"汴京"},{4,5,"襄阳"},{0,1,"扬州 "},{6,0,"临安"},}

function Ctc3tru_GetNameCityWithnnCan_LG_CN(ncan)
	return Ctc3tru_LG_CN_TB_CITYWAR_ARRANGE[ncan][3];
end	

function Ctc3tru_GetNameCityWarWithnCan1to7(ncan)
	return TB_CITYWAR_ARRANGE[ncan][3];
end

function GetRandomChallenger(szCityName)
	local nlid = LG_GetLeagueObj(LEAGUETYPE_CITYWAR_SIGN, szCityName);
	local nmem = LG_GetMemberCount(nlid);
	local szMem = "";
	local tbMem = {};
	if (nmem == 0) then
		return nil;
	end;
	if (nmem == 1) then
		szMem = LG_GetMemberInfo(nlid, 0);
		if (not FALSE(szMem)) then
			return szMem;
		else
			return nil;
		end;
	end;
	for i = 0, nmem - 1 do
		szMem = LG_GetMemberInfo(nlid, i);
		ncount = LG_GetMemberTask(LEAGUETYPE_CITYWAR_SIGN, szCityName, szMem, LGTSK_QINGTONGDING_COUNT);
			if (getn(tbMem) == 0) then
				tbMem[1] = {szMem, ncount};
			else
				if (ncount == tbMem[1][2]) then
					tbMem[getn(tbMem) + 1] = {szMem, ncount};
				elseif (ncount > tbMem[1][2]) then
					tbMem = {};
					tbMem[getn(tbMem) + 1] = {szMem, ncount};
				end;
			end;
	end;
	return tbMem[random(getn(tbMem))][1];
end;

function Ctc3tru_WhichWarBegin()
	for i = 1,7 do
		if (HaveBeginWar(i) ~= 0) then
			return i;
		end;
	end;
	return 0;
end;		

function Ctc3tru_GetSignUpStateWithnCityId()
	local nCityId = getSigningUpCity(1);
	local statectw = getSignUpState(nCityId);
	local zstatectw = statectw;
	if(zstatectw==1) then
		checkstatectw = "<color=yellow>Cho phép báo danh  <pic=135><color>";
	elseif (zstatectw == 0) then
		checkstatectw = "<color=yellow>Kết thúc báo danh  <pic=137><color>";
	end
	return "getSignUpState(<color=green>"..nCityId.."<color>): <color=green>"..getSignUpState(nCityId).."<color> - "..checkstatectw.."";
end

function Ctc3tru_CityNameDaywnCityId()
	local daywctw = tonumber(date("%w"))
	local nCityId = getSigningUpCity(1);
	return "Thành: <color=green>"..TB_CITYWAR_ARRANGE[nCityId][3].."<color> - DayW: <color=green>"..daywctw.."<color> - nCityId: <color=green>"..nCityId.."<color>";
end

function Ctc3tru_NameAndValueFirstvsDoubleTong()
	local tbVotes = citywar_tbLadder:GetInfo();
	if getn(tbVotes) == 0 then
		NameFirstTong = "<color=red>Không có bang nào<color>";
		NameDoubleTong = "<color=red>Không có bang nào<color>";
		ValueFirstTong = "<color=red>__<color>";
		ValueDoubleTong = "<color=red>__<color>";
	end
	if getn(tbVotes) ==1 then
		NameFirstTong = "<color=green>"..tbVotes[1].szName.."<color>";
		ValueFirstTong = "<color=green>"..tbVotes[1].nValue.."<color>";
		NameDoubleTong = "<color=red>Không có bang thứ 2<color>";
		ValueDoubleTong = "<color=red>__<color>";
	end
	if getn(tbVotes) >= 2 then
		NameFirstTong = "<color=green>"..tbVotes[1].szName.."<color>";
		ValueFirstTong = "<color=green>"..tbVotes[1].nValue.."<color>";
		NameDoubleTong = "<color=green>"..tbVotes[2].szName.."<color>";
		ValueDoubleTong = "<color=green>"..tbVotes[2].nValue.."<color>";
	end
	return "Bang hạng 1: "..NameFirstTong.." - Số lượng: "..ValueFirstTong.." KCL<enter>Bang hạng 2: "..NameDoubleTong.." - Số lượng: "..ValueDoubleTong.." KCL";
end

function Ctc3tru_GetRandomChallenger()
	local ncan = getSigningUpCity(1);
	local CityName = Ctc3tru_GetNameCityWithnnCan_LG_CN(ncan);
	local RandomChallenger = GetRandomChallenger(CityName);
	if (FALSE(RandomChallenger)) then
		RandomChallenger = "<color=red>Chưa xác định được<color>";
	else
		RandomChallenger = "<color=pink>"..RandomChallenger.."<color> <pic=135>";
	end
	return "GetRandomChallenger: "..RandomChallenger.."";
end
	
function Ctc3tru_GetNameTong1vs2CityWarNowDay()
	local CityWarCityID = Ctc3tru_WhichWarBegin();
	if (CityWarCityID ~= 0) then
		local NameCityWar = Ctc3tru_GetNameCityWarWithnCan1to7(CityWarCityID);
		local Ctc3tru_NameCityWarTong1, Ctc3tru_NameCityWarTong2 = GetCityWarBothSides(CityWarCityID);
		return "Bang công thành <color=yellow>"..NameCityWar.."<color>: <color=green>"..Ctc3tru_NameCityWarTong1.."<color><enter>Bang thủ thành <color=yellow>"..NameCityWar.."<color>: <color=green>"..Ctc3tru_NameCityWarTong2.."<color>";
	elseif (CityWarCityID == 0) then
		return "Bang công thành <color=red>chưa xác định<color>: <color=red>chưa xác định<color><enter>Bang thủ thành <color=red>chưa xác định<color>: <color=red>chưa xác định<color>";
	end
end	

function ViewNameCityOwner()
	local NameCityOwner = "";
	for i = 1, 7 do
		local NameCityOwner = GetCityOwner(i);
		if NameCityOwner == "" then
			NameCityOwner ="<color=yellow>Chưa có Thái Thú<color>"
		end
		Msg2Player(""..TB_CITYWAR_ARRANGE[i][3].." - <color=green>"..NameCityOwner.."<color>")
	end
end

--===============================================-- END City War --=================================================--

--================================================-- Ctc3tru:Func --=================================================--

function Ctc3tru_GetSexName(Value)
	if Value == 0 then
		return "vị thiếu hiệp"
	else
		return "vị thiếu hiệp"
	end
end

function FALSE(nValue)
	if (nValue == nil or nValue == 0 or nValue == "") then
		return 1
	else
		return nil
	end
end

--================================================-End- Ctc3tru:Func --=================================================--