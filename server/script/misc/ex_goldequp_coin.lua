-- ====================== 文件信息 ======================

-- 剑侠情缘网络版越南版 - 黄金装备牌子兑换黄金装备
-- 文件名　：ex_goldequp_coin.lua
-- 创建者　：子非魚
-- 创建时间：2009-05-21 13:59:02

-- ======================================================

Include("\\script\\lib\\composelistclass.lua")
IncludeLib("LEAGUE")

local tbGoldEquip_Coin = {
	[1] = {
		nFreeItemCellLimit = 12,
		tbMaterial = {{szName = "Kế Nghiệp Kim Bài", tbProp = {6,1,2075,1,0,0}, nCount = 100}},
		tbProduct = {szName = "Kế Nghiệp Huyền Vũ Hoàng Kim Khải", nQuality = 1, tbProp = {0,22}},
	},
	[2] = {
		nFreeItemCellLimit = 12,
		tbMaterial = {{szName = "Mộng Long Kim Bài", tbProp = {6,1,2076,1,0,0}, nCount = 100}},
		tbProduct = {szName = "Mộng Long Huyền Ti Phát đái", nQuality = 1, tbProp = {0,3}},
	},
	[3] = {
		nFreeItemCellLimit = 12,
		tbMaterial = {{szName = "Minh ảo Kim Bài", tbProp = {6,1,2077,1,0,0}, nCount = 100}},
		tbProduct = {szName = "Minh ảo U Độc ám Y", nQuality = 1, tbProp = {0,62}},
	},
	[4] = {
		nFreeItemCellLimit = 12,
		tbMaterial = {{szName = "Địa Phách Kim Bài", tbProp = {6,1,2078,1,0,0}, nCount = 100}},
		tbProduct = {szName = "Địa Phách Ngũ hành Liên Hoàn Quán", nQuality = 1, tbProp = {0,86}},
	},
	[5] = {
		nFreeItemCellLimit = 12,
		tbMaterial = {{szName = "Vô Trần Kim Bài", tbProp = {6,1,2079,1,0,0}, nCount = 100}},
		tbProduct = {szName = "Vô Trần Ngọc Nữ Tố Tâm quán", nQuality = 1, tbProp = {0,41}},
	},
	[6] = {
		nFreeItemCellLimit = 12,
		tbMaterial = {{szName = "Bích Hải Kim Bài", tbProp = {6,1,2080,1,0,0}, nCount = 100}},
		tbProduct = {szName = "Bích Hải Hồng Linh Kim Ti đái", nQuality = 1, tbProp = {0,53}},
	},
	[7] = {
		nFreeItemCellLimit = 12,
		tbMaterial = {{szName = "Vụ ảo Kim Bài", tbProp = {6,1,2081,1,0,0}, nCount = 100}},
		tbProduct = {szName = "Vụ ảo Tung Phong Tuyết ảnh ngoa", nQuality = 1, tbProp = {0,140}},
	},
	[8] = {
		nFreeItemCellLimit = 12,
		tbMaterial = {{szName = "Ma Thị Kim Bài", tbProp = {6,1,2082,1,0,0}, nCount = 100}},
		tbProduct = {szName = "Ma Thị Huyết Ngọc Thất Sát Bội", nQuality = 1, tbProp = {0,114}},
	},
	[9] = {
		nFreeItemCellLimit = 12,
		tbMaterial = {{szName = "Tăng mão kim bài", tbProp = {6,1,2203,1,0,0}, nCount = 100}},
		tbProduct =
		{
			szName = "Mộng Long Chính Hồng Tăng Mão",
			[1]	= {szName = "Mộng Long Chính Hồng Tăng Mão", nQuality = 1, tbProp = {0,1}},
			[2] = 
			{
				pFun = function (self, nCount, szLogTilte)
					szAllNews = format("Chúc mừng cao thủ %s đã nhận được <color=yellow>Mộng Long Chính Hồng Tăng Mão<color>", GetName());
					AddGlobalNews(szAllNews);
					LG_ApplyDoScript(1, "", "", "\\script\\event\\msg2allworld.lua", "battle_msg2allworld", szAllNews , "", "")
				end
			}
		},
			
	},
	[10] = {
		nFreeItemCellLimit = 12,
		tbMaterial = {{szName = "U lung kim bài", tbProp = {6,1,2204,1,0,0}, nCount = 100}},
		tbProduct =
		{
			szName = "U Lung Xích Yết Mật trang",
			[1]	= {szName = "U Lung Xích Yết Mật trang", nQuality = 1, tbProp = {0,57}},
			[2] = 
			{
				pFun = function (self, nCount, szLogTilte)
					szAllNews = format("Chúc mừng cao thủ %s đã nhận được <color=yellow>U Lung Xích Yết Mật Trang<color>", GetName());
					AddGlobalNews(szAllNews);
					LG_ApplyDoScript(1, "", "", "\\script\\event\\msg2allworld.lua", "battle_msg2allworld", szAllNews , "", "")
				end
			},
		},
	},
	[11] = {
		nFreeItemCellLimit = 12,
		tbMaterial = {{szName = "Ma sát kim bài", tbProp = {6,1,2205,1,0,0}, nCount = 100}},
		tbProduct =
		{
			szName = "Ma Sát Cử Hỏa Liêu Thiên Hoàn",
			[1]	= {szName = "Ma Sát Cử Hỏa Liêu Thiên Hoàn", nQuality = 1, tbProp = {0,104}},
			[2] = 
			{
				pFun = function (self, nCount, szLogTilte)
					szAllNews = format("Chúc mừng cao thủ %s đã nhận được <color=yellow>Ma Sát Cử Hỏa Liêu Thiên Uyển<color>", GetName());
					AddGlobalNews(szAllNews);
					LG_ApplyDoScript(1, "", "", "\\script\\event\\msg2allworld.lua", "battle_msg2allworld", szAllNews , "", "")
				end
			},
		}
	},
	[12] = {
		nFreeItemCellLimit = 12,
		tbMaterial = {{szName = "Địch khái kim bài", tbProp = {6,1,2206,1,0,0}, nCount = 100}},
		tbProduct =
		{
			szName = "Địch Khái Triền Mãng yêu đái",
			[1]	= {szName = "Địch Khái Triền Mãng yêu đái", nQuality = 1, tbProp = {0,98}},
			[2] = 
			{
				pFun = function (self, nCount, szLogTilte)
					szAllNews = format("Chúc mừng cao thủ %s đã nhận được <color=yellow>Địch  Khái Triền Mãng Yêu Đái<color>", GetName());
					AddGlobalNews(szAllNews);
					LG_ApplyDoScript(1, "", "", "\\script\\event\\msg2allworld.lua", "battle_msg2allworld", szAllNews , "", "")
				end
			}
		},
	},

}

local tbGoldEquip_Coin_2 = {
		[1] = {
		nFreeItemCellLimit = 12,
		tbMaterial = {{szName = "Hám Thiên Kim Bài", tbProp = {6,1,2237,1,0,0}, nCount = 100}},
		tbProduct =
		{
			szName = "Hám Thiên Hổ đầu Khẩn Thúc Uyển",
			[1]	= {szName = "Hám Thiên Hổ đầu Khẩn Thúc Uyển", nQuality = 1, tbProp = {0,19}},
			[2] = 
			{
				pFun = function (self, nCount, szLogTilte)
					szAllNews = format("Chúc mừng cao thủ %s đã nhận được <color=yellow>Hám Thiên Hổ Đầu Khẩn Thúc Uyển<color>", GetName());
					AddGlobalNews(szAllNews);
					LG_ApplyDoScript(1, "", "", "\\script\\event\\msg2allworld.lua", "battle_msg2allworld", szAllNews , "", "")
				end
			}
		},
	},
	[2] = {
		nFreeItemCellLimit = 12,
		tbMaterial = {{szName = "Thiên Quang Kim Bài", tbProp = {6,1,2238,1,0,0}, nCount = 100}},
		tbProduct =
		{
			szName = "Thiên Quang Thúc Thiên Phược Địa Hoàn",
			[1]	= {szName = "Thiên Quang Thúc Thiên Phược Địa Hoàn", nQuality = 1, tbProp = {0,80}},
			[2] = 
			{
				pFun = function (self, nCount, szLogTilte)
					szAllNews = format("Chúc mừng cao thủ %s đã nhận được <color=yellow>Thiên Quang Thúc Thiên Phược Địa Hoàn<color>", GetName());
					AddGlobalNews(szAllNews);
					LG_ApplyDoScript(1, "", "", "\\script\\event\\msg2allworld.lua", "battle_msg2allworld", szAllNews , "", "")
				end
			}
		},
	},
	[3] = {
		nFreeItemCellLimit = 12,
		tbMaterial = {{szName = "Bích Hải Kim Bài", tbProp = {6,1,2239,1,0,0}, nCount = 100}},
		tbProduct =
		{
			szName = "Bích Hải Hồng Lăng Ba",
			[1]	= {szName = "Bích Hải Hồng Lăng Ba", nQuality = 1, tbProp = {0,54}},
			[2] = 
			{
				pFun = function (self, nCount, szLogTilte)
					szAllNews = format("Chúc mừng cao thủ %s đã nhận được <color=yellow>Bích Hải Hồng Lăng Ba<color>", GetName());
					AddGlobalNews(szAllNews);
					LG_ApplyDoScript(1, "", "", "\\script\\event\\msg2allworld.lua", "battle_msg2allworld", szAllNews , "", "")
				end
			}
		},
	},
	[4] = {
		nFreeItemCellLimit = 12,
		tbMaterial = {{szName = "Vô Ma Kim Bài", tbProp = {6,1,2240,1,0,0}, nCount = 100}},
		tbProduct =
		{
			szName = "Vô Ma Băng Tinh Chỉ Hoàn",
			[1]	= {szName = "Vô Ma Băng Tinh Chỉ Hoàn", nQuality = 1, tbProp = {0,38}},
			[2] = 
			{
				pFun = function (self, nCount, szLogTilte)
					szAllNews = format("Chúc mừng cao thủ %s đã nhận được <color=yellow>Vô Ma Băng Tinh Chỉ Hoàn<color>", GetName());
					AddGlobalNews(szAllNews);
					LG_ApplyDoScript(1, "", "", "\\script\\event\\msg2allworld.lua", "battle_msg2allworld", szAllNews , "", "")
				end
			}
		},
	},
	[5] = {
		nFreeItemCellLimit = 12,
		tbMaterial = {{szName = "Lăng Nhạc Kim Bài", tbProp = {6,1,2241,1,0,0}, nCount = 100}},
		tbProduct =
		{
			szName = "Lăng Nhạc Thiên Địa Huyền Hoàng giới",
			[1]	= {szName = "Lăng Nhạc Thiên Địa Huyền Hoàng giới", nQuality = 1, tbProp = {0,120}},
			[2] = 
			{
				pFun = function (self, nCount, szLogTilte)
					szAllNews = format("Chúc mừng cao thủ %s đã nhận được <color=yellow>Lăng Nhạc Thiên Địa Huyền Hoàng Giới<color>", GetName());
					AddGlobalNews(szAllNews);
					LG_ApplyDoScript(1, "", "", "\\script\\event\\msg2allworld.lua", "battle_msg2allworld", szAllNews , "", "")
				end
			}
		},
	},
	[6] = {
		nFreeItemCellLimit = 12,
		tbMaterial = {{szName = "Sương Tinh Kim Bài", tbProp = {6,1,2242,1,0,0}, nCount = 100}},
		tbProduct =
		{
			szName = "Sương Tinh Phong Bạo chỉ hoàn",
			[1]	= {szName = "Sương Tinh Phong Bạo chỉ hoàn", nQuality = 1, tbProp = {0,130}},
			[2] = 
			{
				pFun = function (self, nCount, szLogTilte)
					szAllNews = format("Chúc mừng cao thủ %s đã nhận được <color=yellow>Sương Tinh Phong Bạo Chỉ Hoàn<color>", GetName());
					AddGlobalNews(szAllNews);
					LG_ApplyDoScript(1, "", "", "\\script\\event\\msg2allworld.lua", "battle_msg2allworld", szAllNews , "", "")
				end
			}
		},
	},
}
function ex_goldequp_coin()
	if not tbComposeGoldEquipCoin then
		tbComposeGoldEquipCoin = tbComposeListClass:new("tbComposeGoldEquipCoin", %tbGoldEquip_Coin);
	end
	
	local szTitle = "<dec><npc>".."Các hạ muốn đổi loại lệnh bài nào?";
		
	local tbSay = tbComposeGoldEquipCoin:MakeOptByProductName("Đổi");
	tinsert(tbSay, 1, szTitle);
	tinsert(tbSay, "Kết thúc đối thoại/OnCancel");
	
	CreateTaskSay(tbSay)
end

function ex_goldequp_coin_2()
	if not tbComposeGoldEquipCoin_b then
		tbComposeGoldEquipCoin_b = tbComposeListClass:new("tbComposeGoldEquipCoin_b", %tbGoldEquip_Coin_2);
	end
	
	local szTitle = "<dec><npc>".."Các hạ muốn đổi loại lệnh bài nào?";
		
	local tbSay = tbComposeGoldEquipCoin_b:MakeOptByProductName("Đổi");
	tinsert(tbSay, 1, szTitle);
	tinsert(tbSay, "Kết thúc đối thoại/OnCancel");
	
	CreateTaskSay(tbSay)
end

