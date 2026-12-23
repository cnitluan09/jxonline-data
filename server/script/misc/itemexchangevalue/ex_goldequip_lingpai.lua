-- ====================== 文件信息 ======================

-- 剑侠情缘网络版越南收费版 - 兑换新装备令牌（紫蟒等）
-- 文件名　：ex_goldequip_lingpai.lua
-- 创建者　：子非魚
-- 创建时间：2010-06-22 11:02:54

-- ======================================================


IncludeLib("ITEM")
Include("\\script\\misc\\itemexchangevalue\\ex_goldequip_head.lua")	-- 兑换新装备令牌（紫蟒等）
Include( "\\script\\task\\system\\task_string.lua" );
Include("\\script\\lib\\log.lua");

function exchange_lingpai2goldequip()
	local aryDescribe =
	{
		"<dec><npc>Ngươi muốn đổi loại trang bị nào?",
		format("Bộ trang bị Thanh Câu/#take_xp_equip_1(1,%d)", 905),
		format("Bộ trang bị Vân Lộc/#take_xp_equip_1(2,%d)", 1135),
		format("Bộ trang bị Thương Lang/#take_xp_equip_1(3,%d)", 1365),
		format("Bộ trang bị Huyền Viên/#take_xp_equip_1(4, %d)", 1595),
		format("Bộ trang bị Tử Mãng/#take_xp_equip_1(5, %d)", 1825),
		format("Bộ trang bị Kim Ô/#take_xp_equip_1(6, %d)", 2055),
		format("Bộ trang bị Bạch Hổ/#take_xp_equip_1(7, %d)", 2285),
		format("Bộ trang bị Xích Lân/#take_xp_equip_1(8, %d)", 2515),
		format("Bộ trang bị Minh Phượng/#take_xp_equip_1(9, %d)", 2745),
		format("Bộ trang bị Đằng Long/#take_xp_equip_1(10, %d)", 2775),
		format("Bộ trang bị Tinh Sương/#take_xp_equip_1(11, %d)", 5379),
		format("Bộ trang bị Nguyệt Khuyết/#take_xp_equip_1(12, %d)", 5670),
		"Lát nữa quay lại /no",
	};
	
	CreateTaskSay(aryDescribe);
end

function take_xp_equip_1(n_g, n_d)
	
	if (CalcItemCount(3, tbLingpai[n_g].tbProp[1],tbLingpai[n_g].tbProp[2],tbLingpai[n_g].tbProp[3],-1) <= 0) then
		Talk(1, "", "Hình như đại hiệp quên mang lệnh bài à?")
		return
	end
	
	CreateTaskSay({"<dec><npc>Đại hiệp muốn đổi trang bị của hệ phái nào bên dưới:", 
						format("Quyền Thiếu Lâm/#take_xp_equip_2(%d,%d, 1)", n_g, n_d),
						format("Côn Thiếu Lâm/#take_xp_equip_2(%d,%d, 2)", n_g, n_d),
						format("Thiếu Lâm đao/#take_xp_equip_2(%d,%d, 3)", n_g, n_d),
						format("Chùy Thiên Vương/#take_xp_equip_2(%d,%d, 4)", n_g, n_d),
						format("Thương Thiên Vương/#take_xp_equip_2(%d,%d, 5)", n_g, n_d),
						format("Đao Thiên Vương/#take_xp_equip_2(%d,%d, 6)", n_g, n_d),
						format("Nga Mi kiếm/#take_xp_equip_2(%d,%d, 7)", n_g, n_d),
						format("Nga Mi chưởng/#take_xp_equip_2(%d,%d, 8)", n_g, n_d),
						format("Thúy Yên đao/#take_xp_equip_2(%d,%d, 9)", n_g, n_d),
						format("Thiếu Yên nội/#take_xp_equip_2(%d,%d, 10)", n_g, n_d),
						format("Ngũ Độc chưởng/#take_xp_equip_2(%d,%d, 11)", n_g, n_d),
						format("Ngũ Độc đao/#take_xp_equip_2(%d,%d, 12)", n_g, n_d),
						format("Trang kế /#take_xp_equip_11(%d,%d)", n_g, n_d),
						"Lát nữa quay lại /no"});
end

function take_xp_equip_11(n_g, n_d)
	CreateTaskSay({"<dec><npc>Đại hiệp muốn đổi trang bị của hệ phái nào bên dưới:", 
						format("Đường Môn phi đao/#take_xp_equip_2(%d,%d, 13)", n_g, n_d),
						format("Đường Môn nỏ/#take_xp_equip_2(%d,%d, 14)", n_g, n_d),
						format("Đường Môn tiểu/#take_xp_equip_2(%d,%d, 15)", n_g, n_d),
						format("Cái Bang chưởng/#take_xp_equip_2(%d,%d, 16)", n_g, n_d),
						format("Cái Bang côn/#take_xp_equip_2(%d,%d, 17)", n_g, n_d),
						format("Thiên Nhẫn chiến/#take_xp_equip_2(%d,%d, 18)", n_g, n_d),
						format("Thiên Nhẫn ma/#take_xp_equip_2(%d,%d, 19)", n_g, n_d),
						format("Võ Đang khí/#take_xp_equip_2(%d,%d, 20)", n_g, n_d),
						format("Võ Đang kiếm/#take_xp_equip_2(%d,%d, 21)", n_g, n_d),
						format("Đao Côn Lôn/#take_xp_equip_2(%d,%d, 22)", n_g, n_d),
						format("Kiếm Côn Lôn/#take_xp_equip_2(%d,%d, 23)", n_g, n_d),
						format("Hoa Sơn Khí/#take_xp_equip_2(%d,%d, 24)", n_g, n_d),
						format("Hoa Sơn Kiếm/#take_xp_equip_2(%d,%d, 25)", n_g, n_d),
						format("Trang trước/#take_xp_equip_1(%d,%d)", n_g, n_d),
						"Lát nữa quay lại /no"});
end


function take_xp_equip_2(n_g, n_d, n_p)
	local n_count = 10;
	
	--if (n_g == 1) then		
	--	n_count = 1;
	--end
	
	local n_s =(n_p - 1)*n_count + 1;
	
	local aryDescribe = {
		"<dec><npc>Đại hiệp muốn đổi trang bị của hệ phái nào bên dưới:",
	};
	for i = n_s, n_s+n_count-1 do
		tinsert(aryDescribe, tbGoldEquip_Lingpai[n_g][i][1]..format("/#take_xp_equip_3(%d, %d, %d, %d)", n_g, n_d, n_p,i));
	end
	
	tinsert(aryDescribe, "Lát nữa quay lại /no");
	CreateTaskSay(aryDescribe);
end

function take_xp_equip_3(n_g, n_d, n_p, n_x)
	if (CountFreeRoomByWH(2,4,1) < 1) then
		Talk(1, "", "Hành trang không đủ ô trống! Xin hãy sắp xếp rồi quay lại nhé.");
		return
	end
	
	local nLingpaiIdx = GetNextItemIndexInRoom(0, tbLingpai[n_g].tbProp[1],tbLingpai[n_g].tbProp[2],tbLingpai[n_g].tbProp[3],-1, 3);
	local n_bindstate = GetItemBindState(nLingpaiIdx);
	local n_expiredtime = ITEM_GetExpiredTime(nLingpaiIdx);
	
	if (ConsumeItem(3,1, tbLingpai[n_g].tbProp[1],tbLingpai[n_g].tbProp[2],tbLingpai[n_g].tbProp[3],-1) ~= 1) then
		Talk(1, "", "Hình như đại hiệp quên mang lệnh bài à?")
		return
	end
	
	local nItemIdx = AddGoldItem(0, tbGoldEquip_Lingpai[n_g][n_x][2]);
	
--	越南版本没有此需求
--	if (n_expiredtime ~= 0 ) then
--		ITEM_SetExpiredTime(nItemIdx,86400)
--		SyncItem(nItemIdx)
--	end
	
	if (n_bindstate ~= 0) then
		
		if (n_bindstate == -2) then
			n_new_bindtime = take_xp_equip_calc_binditem(tbLingpai_BindTime[n_g].nBindState);
		else
			n_new_bindtime = n_bindstate;
		end
		
		SetItemBindState(nItemIdx, n_new_bindtime);
	end
	
	Msg2Player("Nhận được <color=yellow>"..GetItemName(nItemIdx));
	
	local szLog = format("%s\t%s\t%u",tbLingpai[n_g].szName, GetItemName(nItemIdx), ITEM_GetItemRandSeed(nItemIdx))
	
	_WritePlayerLog("Token Exchange Equip", szLog)
end

TIME_2000_1_1 = 946656000;		-- 2000年1月1日 相对于 1970年1月1日的秒数

function take_xp_equip_calc_binditem(nLingpaiBindTime)
	if (nLingpaiBindTime == -2) then
		return -2;
	end
	local n_new_bindtime = nLingpaiBindTime - 7*24 + floor((GetCurServerTime() - TIME_2000_1_1) / 3600);
	return n_new_bindtime;
end

