--function hổ trợ trao thưởng trang bị hoàng kim - Updated by DinhHQ - 20110920
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\lib\\awardtemplet.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\VngTransLog.lua")
Include("\\script\\dailogsys\\dailogsay.lua");


function main()

	local player_Faction = GetLastFactionNumber()

if (player_Faction == 4) then

	local szTitle = "Xin hãy lựa chọn hệ phái phù hợp"
	local tbOpt =
	{
		{"Nga My Chưởng", nmc},	
		{"Nga My Kiếm", nmk},
		{"Kết thúc đối thoại.",OnCancel},
	}
	CreateNewSayEx(szTitle, tbOpt)	

elseif (player_Faction == 5) then	
			
	local szTitle = "Xin hãy lựa chọn hệ phái phù hợp"
	local tbOpt =
	{
		{"Thúy Yên đao", tyd},	
		{"Thúy Yên song đao", tysd},
		{"Kết thúc đối thoại.",OnCancel},
	}

	CreateNewSayEx(szTitle, tbOpt)	

elseif (player_Faction == 2) then
	
	local szTitle = "Xin hãy lựa chọn hệ phái phù hợp"
	local tbOpt =
	{
		{"Đường Môn phi đao", dmpd},	
		{"Đường Môn nỏ tiễn", dmnt},
		{"Đường Môn phi tiêu", dmpt},
		{"Kết thúc đối thoại.",OnCancel},
	}

	CreateNewSayEx(szTitle, tbOpt)	

elseif (player_Faction == 3) then
	
local szTitle = "Xin hãy lựa chọn hệ phái phù hợp"
	local tbOpt =
	{
		{"Ngũ đọc Chưởng", ngudc},	
		{"Ngủ đọc đao", ngudd},
		{"Kết thúc đối thoại.",OnCancel},
	}
	CreateNewSayEx(szTitle, tbOpt)	


elseif (player_Faction == 1) then
	
	local szTitle = "Xin hãy lựa chọn hệ phái phù hợp"
	local tbOpt =
	{
		{"Thiên Vương đao", tvd},	
		{"Thiên Vương Thương", tvt},
		{"Thiên Vương Chùy", tvc},
		{"Kết thúc đối thoại.",OnCancel},
	}

	CreateNewSayEx(szTitle, tbOpt)	

elseif (player_Faction == 0) then
		
	local szTitle = "Xin hãy lựa chọn hệ phái phù hợp"
	local tbOpt =
	{
		{"Thiếu Lâm Quyền", tlq},	
		{"Thiếu Lâm Đao", tld},
		{"Thiếu Lâm Côn", tlc},
		{"Kết thúc đối thoại.",OnCancel},
	}

	CreateNewSayEx(szTitle, tbOpt)	

elseif (player_Faction == 8) then
		local szTitle = "Xin hãy lựa chọn hệ phái phù hợp"
	local tbOpt =
	{
		{"Võ đang kiếm", vodk},	
		{"Võ Đang Chưởng", vodc},
		{"Kết thúc đối thoại.",OnCancel},
	}

	CreateNewSayEx(szTitle, tbOpt)
	
elseif (player_Faction == 9) then
		local szTitle = "Xin hãy lựa chọn hệ phái phù hợp"
	local tbOpt =
	{
		{"Côn Lôn Đao", cold},	
		{"Côn Lồn kiếm", colk},
		{"Kết thúc đối thoại.",OnCancel},
	}

	CreateNewSayEx(szTitle, tbOpt)	

elseif (player_Faction == 7) then
		
	local szTitle = "Xin hãy lựa chọn hệ phái phù hợp"
	local tbOpt =
	{
		{"Thiên Nhẫn đao", tnhd},	
		{"Thiên Nhẫn Kích", tnhk},
		{"Kết thúc đối thoại.",OnCancel},
	}

	CreateNewSayEx(szTitle, tbOpt)	

elseif (player_Faction == 6) then
		
	local szTitle = "Xin hãy lựa chọn hệ phái phù hợp"
	local tbOpt =
	{
		{"Cái Bang Bổng", cbro},	
		{"Cái Bang Rồng", cbo},
		{"Kết thúc đối thoại.",OnCancel},
	}

	CreateNewSayEx(szTitle, tbOpt)	

elseif (player_Faction == 10) then
	
	local szTitle = "Xin hãy lựa chọn hệ phái phù hợp"
	local tbOpt =
	{
		{"Hoa Sơn Kiếm", hosk},	
		{"Hoa Sơn Nội Công", hsnc},
		{"Kết thúc đối thoại.",OnCancel},
	}

	CreateNewSayEx(szTitle, tbOpt)	
else
		Say("Vô danh tiểu tốt hãy tìm 1 môn phái cho mình đi !", 0)
		return 0
	end

end

function nmc()
		local ItemIdx=AddGoldItem(0, 2361);
		--SetItemBindState(ItemIdx, -2);
		return 0
end

function nmk()
		local ItemIdx=AddGoldItem(0, 2351);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function tyd()
		local ItemIdx=AddGoldItem(0, 2371);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function tysd()
		local ItemIdx=AddGoldItem(0, 2381);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function dmpd()
		local ItemIdx=AddGoldItem(0, 2411);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function dmnt()
		local ItemIdx=AddGoldItem(0, 2421);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function dmpt()
		local ItemIdx=AddGoldItem(0, 2431);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function ngudc()
		local ItemIdx=AddGoldItem(0, 2391);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function ngudd()
		local ItemIdx=AddGoldItem(0, 2401);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function tvd()
		local ItemIdx=AddGoldItem(0, 2341);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function tvt()
		local ItemIdx=AddGoldItem(0, 2331);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function tvc()
		local ItemIdx=AddGoldItem(0, 2321);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function tlq()
		local ItemIdx=AddGoldItem(0, 2291);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function tld()
		local ItemIdx=AddGoldItem(0, 2311);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function tlc()
		local ItemIdx=AddGoldItem(0, 2301);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function vodk()
		local ItemIdx=AddGoldItem(0, 2491);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function vodc()
		local ItemIdx=AddGoldItem(0, 2481);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function cold()
		local ItemIdx=AddGoldItem(0, 2501);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function colk()
		local ItemIdx=AddGoldItem(0, 2511);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function tnhd()
		local ItemIdx=AddGoldItem(0, 2471);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function tnhk()
		local ItemIdx=AddGoldItem(0, 2461);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function cbro()
		local ItemIdx=AddGoldItem(0, 2451);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function cbo()
		local ItemIdx=AddGoldItem(0, 2441);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function hosk()
		local ItemIdx=AddGoldItem(0, 4769);
		--SetItemBindState(ItemIdx, -2);
return 0
end

function hsnc()
		local ItemIdx=AddGoldItem(0, 4759);
		--SetItemBindState(ItemIdx, -2);
return 0
end