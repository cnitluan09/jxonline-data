
Include("\\script\\lib\\awardtemplet.lua")
-- [stripped post-SHXT] Include("\\script\\vng_event\\change_request_baoruong\\exp_award.lua")
Include("\\script\\lib\\objbuffer_head.lua")

local  _Message =  function (nItemIndex)
	local handle = OB_Create()
	local msg = format("<color=green>Chúc mừng cao thủ <color=yellow>%s<color=green> đã nhận được <color=yellow><%s><color=green> từ <color=yellow><Bảo Rương Vượt ải><color>" ,GetName(),GetItemName(nItemIndex))
	ObjBuffer:PushObject(handle, msg)
	RemoteExecute("\\script\\event\\msg2allworld.lua", "broadcast", handle)
	OB_Release(handle)
end

tbCOT_Key_Require = {
	["chiakhoanhuy"] = {6, 1, 2744},
	["chiakhoavang"] = {6, 1, 30191},
}
tbCOT_Box_Award = 
{
	["chiakhoanhuy"] = 
	{
		{szName="Điểm kinh nghiệm 1", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(1000000, "Bảo rương vượt ải")
					end,
					nRate = 52,
		},
		{szName="Điểm kinh nghiệm 2", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(2000000, "Bảo rương vượt ải")
					end,
					nRate = 30,
		},
		{szName="Điểm kinh nghiệm 3", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(3000000, "Bảo rương vượt ải")
					end,
					nRate = 10,
		},
		{szName="Điểm kinh nghiệm 4", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(4000000, "Bảo rương vượt ải")
					end,
					nRate = 5,
		},
		{szName="Điểm kinh nghiệm 5", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(5000000, "Bảo rương vượt ải")
					end,
					nRate = 3,
		},		
	},	
	["chiakhoavang"] = 
	{
		{szName="Đồ Phổ Kim Ô Khôi",tbProp={6,1,2982,1,0,0},nCount=1,nRate=2},
		{szName="Đồ Phổ Kim Ô Y",tbProp={6,1,2983,1,0,0},nCount=1,nRate=2},
		{szName="Đồ Phổ Kim Ô Hài",tbProp={6,1,2984,1,0,0},nCount=1,nRate=2},
		{szName="Đồ Phổ Kim Ô Yêu Đái",tbProp={6,1,2985,1,0,0},nCount=1,nRate=2},
		{szName="Đồ Phổ Kim Ô Hộ Uyển",tbProp={6,1,2986,1,0,0},nCount=1,nRate=2},
		{szName="Đồ Phổ Kim Ô Hạng Liên",tbProp={6,1,2987,1,0,0},nCount=1,nRate=2},
		{szName="Đồ Phổ Kim Ô Bội",tbProp={6,1,2988,1,0,0},nCount=1,nRate=2},
		{szName="Đồ Phổ Kim Ô Thượng Giới",tbProp={6,1,2989,1,0,0},nCount=1,nRate=0.5},
		{szName="Đồ Phổ Kim Ô Hạ Giới",tbProp={6,1,2990,1,0,0},nCount=1,nRate=0.5},
		{szName="Đồ Phổ Kim Ô Khí Giới",tbProp={6,1,2991,1,0,0},nCount=1,nRate=0.2},
		{szName="Kim Ô Lệnh",tbProp={6,1,2349,1,0,0},nCount=1,nRate=0.02},		
		{szName="Bảo Rương Kim Ô Khôi",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={2,0,0,0,0,0}, nRate=0.004, CallBack = _Message},
		{szName="Bảo Rương Kim Ô Thượng Giới",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={3,0,0,0,0,0},nRate=0.002, CallBack = _Message},
		{szName="Bảo Rương Kim Ô Hài",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={8,0,0,0,0,0},nRate=0.002, CallBack = _Message},
		{szName="Bảo Rương Kim Ô Yêu Đái",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={5,0,0,0,0,0},nRate=0.002, CallBack = _Message},
		{szName="Bảo Rương Kim Ô Hộ Uyển",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={4,0,0,0,0,0},nRate=0.002, CallBack = _Message},		
		{szName="Thanh Câu Thạch",tbProp={6,1,2710,1,0,0},nCount=1,nRate=0.5},
		{szName="Càn Khôn Song Tuyệt Bội",tbProp={6,1,2219,1,0,0},nCount=1,nRate=0.005,nExpiredTime=43200},
		{szName="Kim Hoa Chi Bảo",tbProp={6,1,3002,1,0,0},nCount=1,nRate=0.2},
		{szName="Tiên Thảo Lộ đặc biệt",tbProp={6,1,1181,1,0,0},nCount=1,nRate=2.666,nExpiredTime=43200},
		{szName="Đồ Phổ Bạch Hổ Khôi",tbProp={6,1,3173,1,0,0},nCount=1,nRate=0.008},
		{szName="Đồ Phổ Bạch Hổ Bội",tbProp={6,1,3179,1,0,0},nCount=1,nRate=0.008},
		{szName="Bạch Hổ Lệnh",tbProp={6,1,2357,1,0,0},nCount=1,nRate=0.001},
		{szName="Điểm kinh nghiệm 1", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(3000000, "Bảo rương vượt ải")
					end,
					nRate = 35,
		},
		{szName="Điểm kinh nghiệm 2", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(5000000, "Bảo rương vượt ải")
					end,
					nRate = 25,
		},
		{szName="Điểm kinh nghiệm 3", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(8000000, "Bảo rương vượt ải")
					end,
					nRate = 10,
		},
		{szName="Điểm kinh nghiệm 4", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(10000000, "Bảo rương vượt ải")
					end,
					nRate = 5,
		},
		{szName="Điểm kinh nghiệm 5", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(15000000, "Bảo rương vượt ải")
					end,
					nRate = 3,
		},
		{szName="Điểm kinh nghiệm 6", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(20000000, "Bảo rương vượt ải")
					end,
					nRate = 2,
		},
		{szName="Điểm kinh nghiệm 7", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(50000000, "Bảo rương vượt ải")
					end,
					nRate = 1,
		},		
		{szName="Tử Mãng Chi Bảo (áo)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=0.02,tbParam={5,0,0,0,0,0}, CallBack = _Message},
		{szName="Tử Mãng Chi Bảo (Ngọc Bội)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=0.02,tbParam={8,0,0,0,0,0}, CallBack = _Message},
		{szName="Tử Mãng Chi Bảo (Nhẫn Dưới)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=0.02,tbParam={9,0,0,0,0,0}, CallBack = _Message},
		{szName="Tử Mãng Chi Bảo (Đai Lưng)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=0.01,tbParam={4,0,0,0,0,0}, CallBack = _Message},
		{szName="Tử Mãng Chi Bảo (Vũ Khí)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=0.01,tbParam={6,0,0,0,0,0}, CallBack = _Message},		
		{szName="Hoàng Kim ấn (Cường hóa)",tbProp={0,3211},nCount=1,nRate=0.15,nQuality = 1,nExpiredTime=10080,},
		{szName="Hoàng Kim ấn (Nhược hóa)",tbProp={0,3221},nCount=1,nRate=0.15,nQuality = 1,nExpiredTime=10080,},
	},
}

nWidth = 1
nHeight = 1
nFreeItemCellLimit = 1

function main(nIndexItem)	
	local tbKey1 = tbCOT_Key_Require["chiakhoanhuy"]
	local tbKey2 = tbCOT_Key_Require["chiakhoavang"]
	local nCount1 = CalcItemCount(3, tbKey1[1], tbKey1[2], tbKey1[3], -1) 
	local nCount2 = CalcItemCount(3, tbKey2[1], tbKey2[2], tbKey2[3], -1) 
	if nCount1 == 0 and nCount2 == 0 then
		Say("Cần phải có Chìa Khóa Vàng hoặc Chìa Khóa Như ý mới có thể mở được Bảo Rương Vượt ải", 1, "Đóng/no")
		return 1
	end

	if CountFreeRoomByWH(nWidth, nHeight, nFreeItemCellLimit) < nFreeItemCellLimit then
		Say(format("Để bảo đảm tài sản của đại hiệp, xin hãy để trống %d %dx%d hành trang", nFreeItemCellLimit, nWidth, nHeight))
		return 1
	end	
	local tbOpt = {}
	if nCount1 ~= 0 then
		tinsert(tbOpt,format("Sử dụng Chìa khóa như ý/#VnCOTBoxNewAward(%d, '%s')", nIndexItem, "chiakhoanhuy"))
	end
	if nCount2 ~= 0 then
		tinsert(tbOpt,format("Sử dụng Chìa khóa vàng/#VnCOTBoxNewAward(%d, '%s')", nIndexItem, "chiakhoavang"))
	end
	if getn(tbOpt) > 0 then
		tinsert(tbOpt, "Đóng/Oncancel")
		Say("Sử dụng chìa khóa để mở rương:", getn(tbOpt), tbOpt)
	end
	return 1
end

function Oncancel()end

function VnCOTBoxNewAward(nItemIdx, strKeyType)
	local tbKey = tbCOT_Key_Require[strKeyType]
	local tbAward = tbCOT_Box_Award[strKeyType]
	if not tbKey or not tbAward then
		return
	end
	if ConsumeItem(3, 1, tbKey[1], tbKey[2], tbKey[3], -1) ~= 1 then
		Say("Cần phải có Chìa Khóa Vàng hoặc Chìa Khóa Như ý mới có thể mở được Bảo Rương Vượt ải", 1, "Đóng/no")
		return
	end
	
	if ConsumeItem(3, 1, 6, 1, 2742, -1) ~= 1 then
		Say("Không tìm thấy Bảo Rương Vượt ải", 1, "Đóng/no")
		return
	end	
	tbAwardTemplet:Give(tbAward, 1, {"chuangguan", "use chuangguanbaoxiang"})
	AddStatData("baoxiangxiaohao_kaichuangguanbaoxiang", 1)	--数据埋点第一期
end