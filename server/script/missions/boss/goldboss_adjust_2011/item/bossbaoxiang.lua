-- 文件名　：bossbaoxiang.lua
-- 创建者　：wangjingjun
-- 内容　　：道具boss宝箱使用脚本
-- 创建时间：2011-08-29 11:44:06

Include("\\script\\lib\\awardtemplet.lua")

local tbAward = 
{
	[1]={szName="Đồ Phổ Tử Mãng Khôi",tbProp={6,1,2714,1,0,0},nRate = 1.1,},
	[2]={szName="Đồ Phổ Tử Mãng Y",tbProp={6,1,2715,1,0,0},nRate = 1.1,},
	[3]={szName="Đồ Phổ Tử Mãng Yêu Đái",tbProp={6,1,2717,1,0,0},nRate = 1.1,},
	[4]={szName="Đồ Phổ Tử Mãng Hộ Uyển",tbProp={6,1,2718,1,0,0},nRate = 1.1,},
	[5]={szName="Đồ Phổ Tử Mãng Hạng Liên",tbProp={6,1,2719,1,0,0},nRate = 0.5,},
	[6]={szName="Đồ Phổ Tử Mãng Bội",tbProp={6,1,2720,1,0,0},nRate = 0.5,},
	[7]={szName="Đồ Phổ Tử Mãng Hài",tbProp={6,1,2716,1,0,0},nRate = 0.7,},
	[8]={szName="Đồ Phổ Tử Mãng Thượng Giới Chỉ",tbProp={6,1,2721,1,0,0},nRate = 0.3,},
	[9]={szName="Đồ Phổ Tử Mãng Hạ Giới Chỉ",tbProp={6,1,2722,1,0,0},nRate = 0.3,},
	[10]={szName="Đồ Phổ Tử Mãng Khí Giới",tbProp={6,1,2723,1,0,0},nRate = 0.1,},
	[11]={szName="Tử Mãng Lệnh",tbProp={6,1,2350,1,0,0},nRate = 0.05,},
	[12]={szName="Chìa Khóa Như ý",tbProp={6,1,2744,1,0,0},nRate = 1,},
	[13]={nExp_tl=1,nRate = 39.29,nCount = 1500000,},
	[14]={nExp_tl=1,nRate = 32.14,nCount = 3000000,},
	[15]={nExp_tl=1,nRate = 16,nCount = 5000000,},
	[16]={nExp_tl=1,nRate = 2,nCount = 8000000,},
	[17]={nExp_tl=1,nRate = 1,nCount = 12000000,},
	[18]={nExp_tl=1,nRate = 0.2,nCount = 15000000,},
	[19]={nExp_tl=1,nRate = 0.1,nCount = 20000000,},
	[20]={szName="Tiên Thảo Lộ đặc biệt",tbProp={6,1,1181,1,0,0},nRate = 1,},
	[21]={szName="Hoàng Kim ấn (Cường hóa)",tbProp={0,3208,},nQuality=1,nRate = 0.2,nExpiredTime = 30 * 24 * 60,},
	[22]={szName="Bạch Câu Hoàn đặc biệt",tbProp={6,1,1157,1,0,0},nRate = 0.02,},
	[23]={szName="Hoàng Kim ấn (Cường hóa)",tbProp={0,3218,},nQuality=1,nRate = 0.2,nExpiredTime = 30 * 24 * 60,},
}

function main(nIndexItem)
	nWidth = 1
	nHeight = 1
	nFreeItemCellLimit = 1
	-- 判定如意钥匙是否存在
	local nCount = CalcItemCount(3, 6, 1, 2744, -1) 
	if nCount == 0 then
		Say("Cần có chìa khóa Như ý mới có thể mở Bảo Rương Boss!", 1, "Đóng/no")
		return 1
	end
	
	local Genre, DetailType, Particular=GetItemProp(nIndexItem)
	if CountFreeRoomByWH(nWidth, nHeight, nFreeItemCellLimit) < nFreeItemCellLimit then
		Say(format("Để bảo đảm tài sản của đại hiệp, xin hãy để trống %d %dx%d hành trang", nFreeItemCellLimit, nWidth, nHeight))
		return 1
	end
	
	ConsumeItem(3, 1, 6, 1, 2744, -1)	-- 消耗如意钥匙
	tbAwardTemplet:Give(%tbAward, 1, {"GoldBoss", "use_bossBox"})
	
	return 0
end