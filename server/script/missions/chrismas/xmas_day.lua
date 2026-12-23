-- Created by Danielsun 2006-12-07
-- 圣诞节活动
-- xmas_entry()
Include("\\script\\task\\system\\task_string.lua")
Include("\\script\\lib\\basic.lua")

TB_SnowMan = {
	-- 1.[成功]雪人名 2.[成功]雪人ID 3.[成功]几率 4.[失败]雪人名 5.[失败]雪人ID 6.[失败]几率 7,金钱 8,换取礼品名 9,换取礼品ID
	{"Người tuyết choàng khăn xanh (đặc biệt)",  1319,   60,   "Người tuyết choàng khăn xanh (thường)",    1322,  40,	1000,	"Bánh bí đỏ", 1325},
	{"Người tuyết choàng khăn đỏ (đặc biệt)",  1320,   60,   "Người tuyết choàng khăn đỏ (thường)",    1323,  40,	3000,	"Bánh kem",	1326},
	{"Người tuyết đặc biệt",  					1321,   80,   					 "Người tuyết thường",    1324,  20,	5000,			"Gà lôi", 1327},
}

TB_Material = {
 --1.物品名	2.数量
 [1319] ={
	["6,1,1312"] = {"Hoa Tuyết ",			10	},
	["6,1,1313"] =	{"Cà rốt",		1	},
	["6,1,1314"] =	{"Cành thông",	2	},
	["6,1,1315"] =	{"Nón giáng sinh",		1	},
	["6,1,1316"] =	{"Khăn choàng xanh",	1	},
	},
 [1320] ={
	["6,1,1312"] = {"Hoa Tuyết ",			10	},
	["6,1,1313"] =	{"Cà rốt",		1	},
	["6,1,1314"] =	{"Cành thông",	2	},
	["6,1,1315"] =	{"Nón giáng sinh",		1	},
	["6,1,1317"] =	{"Khăn choàng đỏ",	1	},
	},
 [1321] ={
	["6,1,1312"] = {"Hoa Tuyết ",			10	},
	["6,1,1313"] =	{"Cà rốt",		1	},
	["6,1,1314"] =	{"Cành thông",	2	},
	["6,1,1315"] =	{"Nón giáng sinh",		1	},
	["6,1,1318"] =	{"Cây thông ",		1	},
	},
}

TB_Message = {
	-- 制作描述
	"Làm người tuyết choàng khăn xanh (đặc biệt) cần 10 bông tuyết, 1 cà rốt, 2 cành thông, 1 nón, 1 khăn choàng đỏ và 1000 lượng.",
	"Làm người tuyết choàng khăn đỏ (đặc biệt) cần 10 bông tuyết, 1 cà rốt, 2 cành thông, 1 nón, 1 khăn choàng xanh và 3000 lượng.",
	"Làm người tuyết (đặc biệt) cần 10 bông tuyết, 1 cà rốt, 2 cành thông, 1 nón, 1 cây thông và 5000 lượng.",
}

GiftMsg = {
	-- 换取礼物描述
	"Đổi bánh bí đỏ cần một người tuyết choàng khăn đỏ (đặc biệt)",
	"Đổi bánh kem cần một người tuyết choàng khăn xanh (đặc biệt)",
	"Đổi gà lôi cần một người tuyết đặc biệt",
}

TSKTMP_ITEM_NUMC = 20;

function xmas_entry()
	aryDescribe = {
		"<dec><npc>Đổi quà giáng sinh",
		"Làm người tuyết/want_snowman",
		"Đổi quà/want_gift",
		"Ta có việc, khi khác quay lại/cancel",
		}
	CreateTaskSay(aryDescribe)
end
	
function want_snowman()
	if (isXmasTime() == 0) then
		CreateTaskSay({"<dec><npc>Hoạt động đã kết thúc.", "Ta biết rồi/cancel"});
		return 
	end;
	aryDescribe = {
		"<dec><npc>Có nhiều loại người tuyết, nguyên liệu mỗi loại sẽ khác nhau, ngươi muốn làm loại nào?",
		"Tạo người tuyết choàng khăn xanh (đặc biệt)/#do_snowman(1)",
		"Tạo người tuyết choàng khăn đỏ (đặc biệt)/#do_snowman(2)",
		"Tạo người tuyết đặc biệt/#do_snowman(3)",
		"Ta có việc, khi khác quay lại/cancel",
	}
	CreateTaskSay(aryDescribe)
end

function do_snowman(snown)
	SetTaskTemp(TSKTMP_ITEM_NUMC, snown);
	aryDescribe = TB_Message[snown]
	GiveItemUI("Làm người tuyết",aryDescribe,"do_snow_process","cancel",1)
end

function do_snow_process(nItemCount)
	local nItemNumC = GetTaskTemp(TSKTMP_ITEM_NUMC);
	local nItemPart = TB_SnowMan[nItemNumC][2]
	
	local tb_enhanceitem_count = {};
	for szkey, tb_item in TB_Material[nItemPart] do
		tb_enhanceitem_count[szkey] = {};
		tb_enhanceitem_count[szkey][1] = 0;
	end
	
	--检测物品匹配
	for i = 1, nItemCount do
		local nCurItemIdx = GetGiveItemUnit(i);
		local nCurItemName = GetItemName(nCurItemIdx);
		local nCurItemQuality = GetItemQuality(nCurItemIdx);
		local tbCurItemProp = pack(GetItemProp(nCurItemIdx));
		
		local szItemKey = tbCurItemProp[1]..","..tbCurItemProp[2]..","..tbCurItemProp[3];
		
		if(GetCash() < TB_SnowMan[nItemNumC][7]) then
			aryDescribe = {
				"<dec><npc>Làm người tuyết cần phải có"..TB_SnowMan[nItemNumC][7].."tiền , tiền trên người ngươi không đủ",
				"Biết rồi/cancel"
				}
			CreateTaskSay(aryDescribe)
			return
		end
		
		if (TB_Material[nItemPart][szItemKey] == nil) then
				CreateTaskSay(	{	"<dec><npc>"..TB_Message[nItemNumC]..", cái này"..GetItemName(nCurItemIdx)..", ta không cần cái này, ngươi hãy nhận lại đi",
												"Để ta làm lại!/#do_snowman("..nItemNumC..")",
												"Ta sẽ quay lại sau./cancel"	}	);
				return
		end
		tb_enhanceitem_count[szItemKey][1] = tb_enhanceitem_count[szItemKey][1] + GetItemStackCount(nCurItemIdx);
		tb_enhanceitem_count[szItemKey][2] = nCurItemName;
		if(tb_enhanceitem_count[szItemKey][1] > TB_Material[nItemPart][szItemKey][2] ) then
				CreateTaskSay(	{	"<dec><npc>"..TB_Message[nItemNumC]..", nhưng ta không cần nhiều đến thế <color=yellow>"..nCurItemName.."<color>Vui lòng bỏ những món không cần thiết ra ngoài.",
													"Để ta làm lại!/#do_snowman("..nItemNumC..")",
													"Ta sẽ quay lại sau./cancel"	}	);
				return
		end
	end
	
	for szkey, tb_item in TB_Material[nItemPart] do
			if (tb_enhanceitem_count[szkey][1] ~= TB_Material[nItemPart][szkey][2]) then
				CreateTaskSay( { "<dec><npc> Ngươi quên bỏ nguyên liệu vào rồi <color=yellow>"..tb_enhanceitem_count[szkey][2].."<color> không đủ. Không đủ nguyên liệu, ta không làm được.",
			"Để ta làm lại!/#do_snowman("..nItemNumC..")",
			"Ta sẽ quay lại sau./cancel"	}	);
				return
			end
	end
		
	--删材料
	for i=1, nItemCount do
		local nIdx = GetGiveItemUnit(i)
		if (RemoveItemByIndex(nIdx) ~= 1) then
			WriteLog("[Tạo người tuyết]"..GetLocalDate("%Y-%m-%d %H:%M:%S").."\t"..GetAccount().."\t"..GetName().."\t Xóa vật phẩm thất bại\t"..GetItemName(GetGiveItemUnit(i)));
			return
		end
	end
	Pay(TB_SnowMan[nItemNumC][7])
	
	 --给物品
	 local str = "";
	 PItem = random() * 100;
	if(PItem < TB_SnowMan[nItemNumC][3]) then
	 
		str = "Chế tạo thành công <color=yellow>"..TB_SnowMan[nItemNumC][1].."<color>!"
		AddItem(6,1,TB_SnowMan[nItemNumC][2],1,0,0)
	else
		str = "Chế tạo thành công <color=yellow>"..TB_SnowMan[nItemNumC][4].."<color>!"
		AddItem(6,1,TB_SnowMan[nItemNumC][5],1,0,0)
	end
	Msg2Player(str)
	WriteLog("[Tạo người tuyết]"..GetLocalDate("%Y-%m-%d %H:%M:%S").."\t"..GetAccount().."\t"..GetName().."\t"..str);
end

function want_gift()
	if (isXmasTime() == 0) then
		CreateTaskSay({"<dec><npc>Hoạt động đã kết thúc.", "Ta biết rồi/cancel"});
		return 
	end;
	aryDescribe = {"<dec><npc>Đổi các món quà tương ứng sau:\n Người tuyết thắt khăn xanh---Bánh bí đỏ\n Người tuyết thắt khăn đỏ---Bánh kem\n Người tuyết đặc biệt---Gà lôi \n Lựa chọn đổi quà.",
								 "Bánh bí đỏ/#do_gift(1)",
								 "Bánh kem/#do_gift(2)",
								 "Gà lôi/#do_gift(3)",
								 "Tạm thời không đổi/cancel",
		}
		CreateTaskSay(aryDescribe)
end

function do_gift(ngift)
		local Gcount = CalcEquiproomItemCount(6,1,TB_SnowMan[ngift][2],1)
		if(Gcount == 0) then
			Talk(1,"","Trên người ngươi không có"..TB_SnowMan[ngift][1]..". Không thể đổi quà"..TB_SnowMan[ngift][8]..".")
		else  
			ConsumeEquiproomItem(1,6,1,TB_SnowMan[ngift][2],1)
			AddItem(6,1,TB_SnowMan[ngift][9],1,0,0)
			Msg = "Bạn đã đổi thành công"..TB_SnowMan[ngift][8]
			Msg2Player(Msg)
			WriteLog("[Tạo người tuyết]"..GetLocalDate("%Y-%m-%d %H:%M:%S").."\t"..GetAccount().."\t"..GetName().."\t exchange "..GetItemName(GetGiveItemUnit(i)).." for "..TB_SnowMan[ngift][8]);
		end
end


function pack(...)
	return arg
end

function cancel()
	SetTaskTemp(TSKTMP_ITEM_NUMC, 0);
end