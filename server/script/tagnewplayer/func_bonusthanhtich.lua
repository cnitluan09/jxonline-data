Include("\\script\\tagnewplayer\\func_check.lua");
Include("\\script\\tagnewplayer\\tbitemHK.lua");
Include("\\script\\tagnewplayer\\tbitemBK2.lua");
Include("\\script\\tagnewplayer\\tbitemBK5.lua");
Include("\\script\\tagnewplayer\\SkillID.lua");

function GetBonusThanhTich_main()	
	local nValuePoint	= GetExtPoint(NWP_EXTPOINT);
	local nBit = GetBit(nValuePoint, NWP_E5_IsCode_BIT);
	if (nBit ~= 1) then
		Talk(1, "", "Xin hãy kiểm tra lại điều kiện tham gia.");
		return
	end
	local tbOpp = {}
	local str = "<#> Đại hiệp xin hãy chọn phần thưởng";
	local str2 = "<#> Không phải đại hiệp đã nhận hết rồi sao ?";
	if (CheckGetItem(NWP_EXTPOINT_CheckGetItem, NWP_E6_BIT_GetItemBonusThanhTich1) == 1) then
		tinsert(tbOpp,"Ta muốn nhận phần thưởng sau khi đã trùng sinh lần 1/Bonus1");
	end
	if (CheckGetItem(NWP_EXTPOINT_CheckGetItem, NWP_E6_BIT_GetItemBonusThanhTich2) == 1) then
		tinsert(tbOpp,"Ta muốn nhận phần thưởng cấp 125 sau khi đã trùng sinh lần 1/Bonus2");
	end
	if (CheckGetItem(NWP_EXTPOINT_CheckGetItem, NWP_E6_BIT_GetItemBonusThanhTich3) == 1 and IsNewAccount() == 1) then
		tinsert(tbOpp,"Ta muốn nhận phần thưởng cấp 130 sau khi đã trùng sinh lần 1/Bonus3");
	end
	if (CheckGetItem(NWP_EXTPOINT_CheckGetItem, NWP_E6_BIT_GetItemBonusThanhTich4) == 1 and IsNewAccount() == 1) then
		tinsert(tbOpp,"Ta muốn nhận phần thưởng cấp 150 sau khi đã trùng sinh lần 1/Bonus4");
	end
	if (CheckGetItem(NWP_EXTPOINT_CheckGetItem, NWP_E6_BIT_GetItemBonusThanhTich5) == 1 and IsNewAccount() == 1) then
		tinsert(tbOpp,"Ta muốn nhận phần thưởng đã gia nhập bang hội /Bonus5");
	end
	if (CheckGetItem(NWP_EXTPOINT_CheckGetItem, NWP_E6_BIT_GetItemBonusThanhTich6) == 1 and IsNewAccount() == 1 ) then
		tinsert(tbOpp,"Ta muốn nhận phần thưởng kĩ năng 90 đạt 20 cấp/Bonus6");
	end
	if (CheckGetItem(NWP_EXTPOINT_CheckGetItem, NWP_E6_BIT_GetItemBonusThanhTich7) == 1 and IsNewAccount() ==1 ) then
		tinsert(tbOpp,"Ta muốn nhận phần thưởng kĩ năng 120 đạt 20 cấp/Bonus7");
	end
	if (CheckGetItem(NWP_EXTPOINT_CheckGetItem, NWP_E6_BIT_GetItemBonusThanhTich8) == 1 and IsNewAccount() == 1) then
			tinsert(tbOpp,"Ta muốn nhận phần thưởng đạt 500 điểm danh vọng/Bonus8");
	end
	tinsert(tbOpp, "<#>Thoát/OnCancel")
	if ( getn( tbOpp ) == 0 ) then
		Say(str2, 0);
		return
	end;
	Say( str, getn( tbOpp ), tbOpp )
end

function Bonus1()	
		if (ST_GetTransLifeCount() ~= 1) then
			Talk(1, "", "Phần thưởng chỉ dành cho những người trùng sinh lần 1");
			return
		end
		if (GetFaction() == "") then
			Talk(1, "", "Ngươi chưa gia nhập môn phái, không thể nhận thưởng !");
			return
		end
		
		if CalcFreeItemCellCount() < 60 then
			Talk(1, "", "Hành trang không đủ 60 ô trống.");
			return
		end
		ShowHKMP() -- show ra cac mon do HKMP ma player co the nhan duoc
end
function Bonus2()
		if (ST_GetTransLifeCount() ~= 1) then
			Talk(1, "", "Phần thưởng chỉ dành cho người trùng sinh lần 1");
			return
		end
		if (GetLevel() < 125) then
			Talk(1, "", "Các hạ vẫn chưa đạt điều kiện cấp 125!");
			return
		end
		if CalcFreeItemCellCount() < 60 then
			Talk(1, "", "Hành trang không đủ 60 ô trống.");
			return
		end
		SetBit2GetItem(NWP_EXTPOINT_CheckGetItem, NWP_E6_BIT_GetItemBonusThanhTich2, 1)
		-- add 5 vo lam mat tich
		for i=1,5 do
				local itemindx = AddItem(6,1,26,1,0,0)
				nExpiredTime = OneDayTime * 7
				ITEM_SetExpiredTime(itemindx, nExpiredTime);
				SetItemBindState(itemindx, -2);
				SyncItem(itemindx)
				local strItem = GetItemName(itemindx)
				Msg2Player("Bạn nhận được "..strItem)
				WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."Phần thưởng thành tích nhận được "..strItem)
		end
		--add 5 tay tuy kinh
		for i=1,5 do
				local itemindx = AddItem(6,1,22,1,0,0)
				nExpiredTime = OneDayTime * 7
				ITEM_SetExpiredTime(itemindx, nExpiredTime);
				SetItemBindState(itemindx, -2);
				SyncItem(itemindx)
				local strItem = GetItemName(itemindx)
				Msg2Player("Bạn nhận được "..strItem)
				WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."Phần thưởng thành tích nhận được "..strItem)
		end
		--add item phung nguyet qua dung
		local itemindx = AddItem(6,1,127,1,0,0)
		nExpiredTime = OneDayTime * 7
		ITEM_SetExpiredTime(itemindx, nExpiredTime);
		SetItemBindState(itemindx, -2);
		SyncItem(itemindx)
		local strItem = GetItemName(itemindx)
		Msg2Player("Bạn nhận được "..strItem)
		WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."Phần thưởng thành tích nhận được "..strItem)
		-- add item Cống Nguyệt Phù Dung
		local itemindx = AddItem(6,1,128,1,0,0)
		nExpiredTime = OneDayTime * 7
		ITEM_SetExpiredTime(itemindx, nExpiredTime);
		SetItemBindState(itemindx, -2);
		SyncItem(itemindx)
		local strItem = GetItemName(itemindx)
		Msg2Player("Bạn nhận được "..strItem)
		WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."Phần thưởng thành tích nhận được "..strItem)
end

function Bonus3()
		if (ST_GetTransLifeCount() ~= 1) then
			Talk(1, "", "Phần thưởng chỉ dành cho người trùng sinh lần 1");
			return
		end
		if (GetLevel() < 130) then
			Talk(1, "", "Các hạ vẫn chưa đạt điều kiện cấp 130!");
			return
		end
		if (GetFaction() == "") then
			Talk(1, "", "Ngươi chưa gia nhập môn phái, không thể nhận thưởng !");
			return
		end
		if CalcFreeItemCellCount() < 60 then
			Talk(1, "", "Hành trang không đủ 60 ô trống.");
			return
		end
		ShowBK2()-- show cac mon BK player co the nhan duoc
end
function Bonus4()
		if (ST_GetTransLifeCount() ~= 1) then
			Talk(1, "", "Phần thưởng chỉ dành cho người trùng sinh lần 1");
			return
		end
		if (GetLevel() < 150) then
			Talk(1, "", "Các hạ vẫn chưa đạt điều kiện cấp 150!");
			return
		end
		if (GetFaction() == "") then
			Talk(1, "", "Ngươi chưa gia nhập môn phái, không thể nhận thưởng !");
			return
		end
		if CalcFreeItemCellCount() < 60 then
			Talk(1, "", "Hành trang không đủ 60 ô trống.");
			return
		end
		ShowBK5()
end
function ShowBK2()
		local strFaction = GetFaction()
		if (tbItemHK[strFaction] == nil) then
			Talk(1, "", "Các hạ vẫn chưa gia nhập môn phái!");
			return
		end
		local tbOpp = {}
		local str = "<#> Trong phần thưởng này ta cho phép đại hiệp chọn 1 trong những trang bị Bạch Kim, Các trang bị này đã được cường hóa  +2";
		for i=1, getn(tbItemBK2[strFaction]) do
			local strItemName = tbItemBK2[strFaction][i].szName
			local nID =  tbItemBK2[strFaction][i].nID
			tinsert(tbOpp,"Ta muốn nhận".. strItemName.." /#GetBonusBK2(" .. nID .. ")");
		end
		tinsert(tbOpp, "<#>Thoát/OnCancel")
		if ( getn( tbOpp ) == 0 ) then
			Say(str, 0);
			return
		end;
		Say( str, getn( tbOpp ), tbOpp )
end
function ShowBK5()
		local strFaction = GetFaction()
		if (tbItemHK[strFaction] == nil) then
			Talk(1, "", "Các hạ vẫn chưa gia nhập môn phái!");
			return
		end
		local tbOpp = {}
		local str = "<#> Trong phần thưởng này ta cho phép đại hiệp chọn 1 trong những trang bị Bạch Kim, Các trang bị này đã được cường hóa  +5";
		for i=1, getn(tbItemBK5[strFaction]) do
			local strItemName = tbItemBK5[strFaction][i].szName
			local nID =  tbItemBK5[strFaction][i].nID
			tinsert(tbOpp,"Ta muốn nhận".. strItemName.." /#GetBonusBK5(" .. nID .. ")");
		end
		tinsert(tbOpp, "<#>Thoát/OnCancel")
		if ( getn( tbOpp ) == 0 ) then
			Say(str, 0);
			return
		end;
		Say( str, getn( tbOpp ), tbOpp )
end
function GetBonusBK5(nID)
		SetBit2GetItem(NWP_EXTPOINT_CheckGetItem, NWP_E6_BIT_GetItemBonusThanhTich4, 1)
		--nhan trang bi BK
		local nItemIdx = AddPlatinaItem(0,nID);
		for i = 1,5 do
			UpgradePlatinaItem(nItemIdx)
		end
		SetItemBindState(nItemIdx, -2);
		SyncItem(nItemIdx)
		local strItemName = GetItemName(nItemIdx)
		Msg2Player("Bạn nhận được "..strItemName)
		WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."Phần thưởng thành tích BK5 nhận được "..strItemName)
end

function GetBonusBK2(nID)
		SetBit2GetItem(NWP_EXTPOINT_CheckGetItem, NWP_E6_BIT_GetItemBonusThanhTich3, 1)
		--nhan trang bi BK
		local nItemIdx = AddPlatinaItem(0,nID);
		for i = 1,2 do
			UpgradePlatinaItem(nItemIdx)
		end
		SetItemBindState(nItemIdx, -2);
		SyncItem(nItemIdx)
		local strItemName = GetItemName(nItemIdx)
		Msg2Player("Bạn nhận được "..strItemName)
		WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."Phần thưởng thành tích BK2 nhận được "..strItemName)
end
function ShowHKMP()
	local strFaction = GetFaction()
	if (tbItemHK[strFaction] == nil) then
		Talk(1, "", "Các hạ vẫn chưa gia nhập môn phái!");
		return
	end
	local tbOpp = {}
	local str = "<#> Trong phần thưởng này ta cho phép đại hiệp chọn 1 trong những trang bị Hoàng Kim Môn Phái và những phần thưởng có giá trị khác";
	for i=1, getn(tbItemHK[strFaction]) do
		local strItemName = tbItemHK[strFaction][i].szName
		local nID =  tbItemHK[strFaction][i].nID
		tinsert(tbOpp,"Ta muốn nhận".. strItemName.." /#GetBonusHK(" .. nID .. ")");
	end
	tinsert(tbOpp, "<#>Thoát/OnCancel")
	if ( getn( tbOpp ) == 0 ) then
		Say(str, 0);
		return
	end;
	Say( str, getn( tbOpp ), tbOpp )
end

function GetBonusHK(nID)
	SetBit2GetItem(NWP_EXTPOINT_CheckGetItem, NWP_E6_BIT_GetItemBonusThanhTich1, 1)
	--nhan trang bi HK
	nIndex = AddGoldItem(0, nID)
	SetItemBindState(nIndex, -2);
	SyncItem(nIndex)
	local strItemName = GetItemName(nIndex)
	Msg2Player("Bạn nhận được "..strItemName)
	WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."Phần thưởng thành tích HKMP nhận được "..strItemName)
	--thang cap 90 sau khi đa trung sinh
	if (GetLevel() < 90) then
		LevelUp(90)
		Msg2Player("Bạn nhận được thăng cấp 90 sau trùng sinh lần 1")
		WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."Phần thưởng thành tích nhận được thăng cấp 90 sau trùng sinh lần 1")
	end
	
	-- add 5 vo lam mat tich
	for i=1,5 do
			local itemindx = AddItem(6,1,26,1,0,0)
			nExpiredTime = OneDayTime * 7
			ITEM_SetExpiredTime(itemindx, nExpiredTime);
			SetItemBindState(itemindx, -2);
			SyncItem(itemindx)
			local strItemName = GetItemName(itemindx)
			Msg2Player("Bạn nhận được "..strItemName)
			WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."Phần thưởng thành tích nhận được "..strItemName)
	end
	--add 5 tay tuy kinh
	for i=1,5 do
			local itemindx = AddItem(6,1,22,1,0,0)
			nExpiredTime = OneDayTime * 7
			ITEM_SetExpiredTime(itemindx, nExpiredTime);
			SetItemBindState(itemindx, -2);
			SyncItem(itemindx)
			local strItemName = GetItemName(itemindx)
			Msg2Player("Bạn nhận được "..strItemName)
			WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."Phần thưởng thành tích nhận được "..strItemName)
	end
	--Add mat na quy anh
	local itemindx = AddItem(0,11,455,1,0,0)
	nExpiredTime = OneDayTime * 7
	ITEM_SetExpiredTime(itemindx, nExpiredTime);
	SetItemBindState(itemindx, -2);
	SyncItem(itemindx)
	local strItemName = GetItemName(itemindx)
	Msg2Player("Bạn nhận được "..strItemName)
	WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."Phần thưởng thành tích nhận được "..strItemName)
	-- add ngua bon tieu cap 10
	local numindx = AddItem(0,10,6,10,0,0)
	SetItemBindState(numindx, -2);
	SyncItem(numindx)
	local strItemName = GetItemName(numindx)
	Msg2Player("Bạn nhận được "..strItemName)
	WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."Phần thưởng thành tích nhận được "..strItemName)
end

function Bonus5()
		local szTongName , nTongID = GetTongName()
		if (nTongID < 1) then
			Talk(1, "", "Ngươi chưa gia nhập bang hội !");
			return
		end
		if CalcFreeItemCellCount() < 60 then
			Talk(1, "", "Hành trang không đủ 60 ô trống.");
			return
		end
		SetBit2GetItem(NWP_EXTPOINT_CheckGetItem, NWP_E6_BIT_GetItemBonusThanhTich5, 1)
		--ADD hoi thanh phu nho
			local ndx = AddItem(6,1,1082,1,0,0)
			nExpiredTime = OneDayTime * 14
			ITEM_SetExpiredTime(ndx, nExpiredTime);
			SetItemBindState(ndx, -2)
			SyncItem(ndx);
			local strItem = GetItemName(ndx)
			Msg2Player("Bạn nhận được "..strItem)
			WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."Phần thưởng thành tích nhận được "..strItem)
end

function Bonus8()
		if (GetRepute() < 500) then
			Talk(1, "", "Ngươi chưa đạt 500 điểm danh vọng");
			return
		end
		if CalcFreeItemCellCount() < 60 then
			Talk(1, "", "Hành trang không đủ 60 ô trống.");
			return
		end
		SetBit2GetItem(NWP_EXTPOINT_CheckGetItem, NWP_E6_BIT_GetItemBonusThanhTich8, 1)
		--ADD Bạch Chân Đơn
			local ndx = AddItem(6,1,1676,1,0,0)
			SetSpecItemParam(ndx, 1, 500000000)
			nExpiredTime = OneDayTime * 14
			ITEM_SetExpiredTime(ndx, nExpiredTime);
			SetItemBindState(ndx, -2)
			SyncItem(ndx);
			local strItem = GetItemName(ndx)
			Msg2Player("Bạn nhận được "..strItem)
			WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."Phần thưởng thành tích nhận được "..strItem)

end

function Bonus6()
	local strFaction = GetFaction()
	if (tbItemHK[strFaction] == nil) then
		Talk(1, "", "Các hạ vẫn chưa gia nhập môn phái!");
		return
	end
	if (CheckIsSkill90() ~= 1) then
		Talk(1, "", "Đại hiệp hãy luyện một Skill 90 lên 20 cấp rồi hãy đến nhận thưởng !");
		return
	end
	if CalcFreeItemCellCount() < 60 then
		Talk(1, "", "Hành trang không đủ 60 ô trống.");
		return
	end
	SetBit2GetItem(NWP_EXTPOINT_CheckGetItem, NWP_E6_BIT_GetItemBonusThanhTich6, 1)
	-- add item nhat ky cang khon phu
			local ndx = AddItem(6,1,2126,1,0,0)
			nExpiredTime = OneDayTime * 14
			ITEM_SetExpiredTime(ndx, nExpiredTime);
			SetItemBindState(ndx, -2)
			SyncItem(ndx);
			local strItem = GetItemName(ndx)
			Msg2Player("Bạn nhận được "..strItem)
			WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."Phần thưởng thành tích nhận được "..strItem)
end


function Bonus7()
	local strFaction = GetFaction()
	if (tbItemHK[strFaction] == nil) then
		Talk(1, "", "Các hạ vẫn chưa gia nhập môn phái!");
		return
	end
	if (CheckIsSkill120() ~= 1) then
		Talk(1, "", "Đại hiệp hãy luyện một Skill 120 lên 20 cấp rồi hãy đến nhận thưởng !");
		return
	end
	if CalcFreeItemCellCount() < 60 then
		Talk(1, "", "Hành trang không đủ 60 ô trống.");
		return
	end
	SetBit2GetItem(NWP_EXTPOINT_CheckGetItem, NWP_E6_BIT_GetItemBonusThanhTich7, 1)
	--Mở rương chua do thu 1
	OpenStoreBox(1)
	Msg2Player("Bạn nhận được mở rương chứa đồ thứ nhất")
	WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."Phần thưởng thành tích nhận được mở rương chứa đồ thứ nhất")
end

function CheckIsSkill90()
	local strFaction = GetFaction()
	for i=1, getn(tbSkill90[strFaction]) do
		local nID =  tbSkill90[strFaction][i].nID
		if (GetCurrentMagicLevel(nID, 0) >= 20) then
			return 1
		end
	end
	return 0
end
function CheckIsSkill120()
	local strFaction = GetFaction()
	for i=1, getn(tbSkill120[strFaction]) do
		local nID =  tbSkill120[strFaction][i].nID
		if (GetCurrentMagicLevel(nID, 0) >= 20) then
			return 1
		end
	end
	return 0
end

function OnCancel()
end