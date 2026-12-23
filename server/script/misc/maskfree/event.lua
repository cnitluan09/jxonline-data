Include("\\script\\lib\\basic.lua")

MASKFREE_SWITH = 1;		--1:Open   
											--nil:Close

TB_MASKFREE_1 = {
	{"Mặt nạ - Lạc Quang", 369},
	{"Mặt nạ - Ngân Nha", 370},
	{"Mặt nạ - Sương Đao", 371},
	{"Mặt nạ - Lãnh Đao", 372},
	{"Mặt nạ - Hàn Thương", 373},
	{"Mặt nạ - Bôn Lôi", 374},
	{"Mặt nạ - Độc Bộ ", 375},
	{"Mặt nạ - Giáng Chùy", 376},
	{"Mặt nạ - Xích Chưởng", 377},
	{"Mặt nạ - Lang Bổng", 378},
	--{"",},
}
TB_MASKFREE_2 = {
	{"Mặt nạ - Trương Tông Chính", 379},
	{"Mặt nạ - Liễu Thanh Thanh", 380},
	{"Mặt nạ - Phiến Khách", 381},
}

TB_MASKFREE_3 = {
	{"Mặt nạ - Huyền Giác Đại Sư ", 382},
	{"Mặt nạ - Long Ngũ ", 383},
}

TB_MASKFREEINFO_BYBIT = {
	--BIT		MASKTYPE					TABLE-MASK
	[1] = {"Mặt nạ loại 5000 VND ", TB_MASKFREE_1},
	[2] = {"Mặt nạ loại 20000 VND ", TB_MASKFREE_2},
	[3] = {"Mặt nạ loại 60000 VND", TB_MASKFREE_3},
--	[4] = {},
--	[5] = {},
--	[6] = {},
--	[7] = {},
--	[8] = {},
--	[9] = {},
--	[10] = {},
--	[11] = {},
--	[12] = {},
--	[13] = {},
--	[14] = {},
--	[15] = {},
--	[16] = {},
}

--print(getn(TB_MASKFREEINFO_BYBIT[1][2]))


function takeMaskFree()
	local aryMaskFree = {};
	local nExtValue = GetExtPoint(6);
	
	if (nExtValue <= 0) then
		Say("Quý khách chưa đủ điều kiện nhận quà tặng Mặt nạ! ", 0);
		return
	end;
	
	for nbit, maskinfo in TB_MASKFREEINFO_BYBIT do
		if (get_extpoint_bit(6, nbit) == 1 and getn(TB_MASKFREEINFO_BYBIT[nbit]) ~= 0) then
			tinsert(aryMaskFree, TB_MASKFREEINFO_BYBIT[nbit][1].."/#sure2takeMaskFree("..nbit..")")
		end;
	end;
	
	tinsert(aryMaskFree, "Lát nữa quay lại /no")
	
	Say("Quý khách muốn nhận loại mặt nạ nào? ", getn(aryMaskFree), aryMaskFree);
end;

function sure2takeMaskFree(nbit)
	local tbMask = TB_MASKFREEINFO_BYBIT[nbit][2];
	local nItem = random(getn(tbMask));
	
	if (pay_extpoint_bit(6, nbit) == 1 and nItem > 0) then
		local szname, np = unpack(tbMask[nItem]);
		AddItem(0, 11, np, 1, 1, 1);
		Say("Đây là mặt nạ "..szname..". Cảm ơn quý khách đã ủng hộ!", 0);
		WriteLog("[MASKFREE]"..date().." Name:"..GetName().." Account:"..GetAccount().." take a mask : "..szname.." by bit:"..nbit);
	else
		print("ERROR!! PAY EXTPOINT6 FAIL! THE BIT:"..nbit)
	end;
end;

function get_extpoint_bit(nextp, nbit)
	local nvalue = GetExtPoint(nextp);
	return GetBit(nvalue, nbit)
end;

function pay_extpoint_bit(nextp, nbit)
	local npoint = 2^(nbit-1); -- nBit从1开始计数
	return PayExtPoint(nextp, npoint);
end;
