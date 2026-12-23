Include("\\script\\lib\\awardtemplet.lua")
-- [stripped post-SHXT] Include("\\script\\vng_event\\change_request_baoruong\\exp_award.lua")
Include("\\script\\lib\\objbuffer_head.lua")

local  _Message =  function (nItemIndex)
	local handle = OB_Create()
	local msg = format("<color=green>Chúc mừng cao thủ <color=yellow>%s<color=green> đã nhận được <color=yellow><%s><color=green> từ <color=yellow><Thiên Trì Bí Bảo><color>" ,GetName(),GetItemName(nItemIndex))
	ObjBuffer:PushObject(handle, msg)
	RemoteExecute("\\script\\event\\msg2allworld.lua", "broadcast", handle)
	OB_Release(handle)
end

tbTCMJ_Key_Require = {
	["chiakhoanhuy"] = {6, 1, 2744},
	["chiakhoavang"] = {6, 1, 30191},
}
tbTCMJ_Box_Award = 
{
	["chiakhoanhuy"] = 
	{
		{szName="Điểm kinh nghiệm 1", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(1000000, "Thiên Trì Bí Bảo")
					end,
					nRate = 52,
		},
		{szName="Điểm kinh nghiệm 2", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(2000000, "Thiên Trì Bí Bảo")
					end,
					nRate = 30,
		},
		{szName="Điểm kinh nghiệm 3", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(3000000, "Thiên Trì Bí Bảo")
					end,
					nRate = 10,
		},
		{szName="Điểm kinh nghiệm 4", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(4000000, "Thiên Trì Bí Bảo")
					end,
					nRate = 5,
		},
		{szName="Điểm kinh nghiệm 5", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(5000000, "Thiên Trì Bí Bảo")
					end,
					nRate = 3,
		},		
	},	
	["chiakhoavang"] = 
	{
		{szName="Đồ Phổ Bạch Hổ Y",tbProp={6,1,3174,1,0,0},nCount=1,nRate=0.008},
		{szName="Đồ Phổ Bạch Hổ Hộ Uyển",tbProp={6,1,3177,1,0,0},nCount=1,nRate=0.008},
		{szName="Bạch Hổ Lệnh",tbProp={6,1,2357,1,0,0},nCount=1,nRate=0.005},
		{szName="Kim Hoa Chi Bảo",tbProp={6,1,3002,1,0,0},nCount=1,nRate=0.3},
		{szName="Phỉ Thúy Chi Bảo",tbProp={6,1,3003,1,0,0},nCount=1,nRate=0.2},
		{szName="Phong Vân Chi Bảo",tbProp={6,1,3004,1,0,0},nCount=1,nRate=0.1},
		{szName="Bảo Rương Kim Ô Khôi",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={2,0,0,0,0,0}, CallBack = _Message, nRate=0.01},
		{szName="Bảo Rương Kim Ô Y",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={6,0,0,0,0,0},CallBack = _Message, nRate=0.01},
		{szName="Bảo Rương Kim Ô Hài",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={8,0,0,0,0,0},CallBack = _Message, nRate=0.01},
		{szName="Bảo Rương Kim Ô Yêu Đái",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={5,0,0,0,0,0},CallBack = _Message, nRate=0.01},
		{szName="Bảo Rương Kim Ô Hộ Uyển",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={4,0,0,0,0,0},CallBack = _Message, nRate=0.01},
		{szName="Bảo Rương Kim Ô Hạng Liên",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={1,0,0,0,0,0},CallBack = _Message, nRate=0.01},
		{szName="Bảo Rương Kim Ô Bội",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={9,0,0,0,0,0}, CallBack = _Message, nRate=0.01},
		{szName="Mật tịch kĩ năng 150 (Cấp 19)",tbProp={6,1,30170,1,0,0},nCount=1,nRate=0.02},
		{szName="Mật tịch kĩ năng 150 (Cấp 20)",tbProp={6,1,30171,1,0,0},nCount=1,nRate=0.02},
		{szName="Mặt nạ - Anh hùng chiến trường",tbProp={0,11,482,1,0,0},nCount=1,nRate=0.1,nExpiredTime=10080,nUsageTime=60},
		{szName="Hồi thiên tái tạo lễ bao",tbProp={6,1,2527,1,0,0},nCount=1,nRate=1.05,nExpiredTime=43200},
		{szName="Chìa Khóa Như ý",tbProp={6,1,2744,1,0,0},nCount=1,nRate=4,nExpiredTime=20160},
		{szName="Càn Khôn Song Tuyệt Bội",tbProp={6,1,2219,1,0,0},nCount=1,nRate=0.05,nExpiredTime=43200},
		{szName="Vũ Đã Hà",tbProp={0,3880},nCount=1,nRate=0.5,nQuality = 1,nExpiredTime=1440,},
		{szName="Thanh Bình Lạc",tbProp={0,3881},nCount=1,nRate=0.5,nQuality = 1,nExpiredTime=1440,},
		{szName="Hồi Xuân",tbProp={0,3882},nCount=1,nRate=0.5,nQuality = 1,nExpiredTime=1440,},
		{szName="Khô Mộc",tbProp={0,3883},nCount=1,nRate=0.5,nQuality = 1,nExpiredTime=1440,},
		{szName="Lưu Vân ",tbProp={0,3884},nCount=1,nRate=0.5,nQuality = 1,nExpiredTime=1440,},
		{szName="Nê Trạch",tbProp={0,3885},nCount=1,nRate=0.5,nQuality = 1,nExpiredTime=1440,},
		{szName="Lôi Hỏa Kiếp",tbProp={0,3886},nCount=1,nRate=0.5,nQuality = 1,nExpiredTime=1440,},
		{szName="Mê Túy Thiên Hương",tbProp={0,3887},nCount=1,nRate=0.5,nQuality = 1,nExpiredTime=1440,},
		{szName="Điệp Vũ Hoa Phi",tbProp={0,3888},nCount=1,nRate=0.5,nQuality = 1,nExpiredTime=1440,},		
		{szName="Điểm kinh nghiệm 1", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(6000000, "Thiên Trì Bí Bảo")
					end,
					nRate = 80.069,
		},
		{szName="Điểm kinh nghiệm 2", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(12000000, "Thiên Trì Bí Bảo")
					end,
					nRate = 6,
		},
		{szName="Điểm kinh nghiệm 3", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(20000000, "Thiên Trì Bí Bảo")
					end,
					nRate = 3,
		},
		{szName="Điểm kinh nghiệm 4", 
					pFun = function (tbItem, nItemCount, szLogTitle)
						%tbvng_ChestExpAward:ExpAward(50000000, "Thiên Trì Bí Bảo")
					end,
					nRate = 0.5,
		},	
	},
}

nWidth = 1
nHeight = 1
nFreeItemCellLimit = 1

function main(nIndexItem)	
	local tbKey1 = tbTCMJ_Key_Require["chiakhoanhuy"]
	local tbKey2 = tbTCMJ_Key_Require["chiakhoavang"]
	local nCount1 = CalcItemCount(3, tbKey1[1], tbKey1[2], tbKey1[3], -1) 
	local nCount2 = CalcItemCount(3, tbKey2[1], tbKey2[2], tbKey2[3], -1) 
	if nCount1 == 0 and nCount2 == 0 then
		Say("Cần phải có Chìa Khóa Vàng hoặc Chìa Khóa Như ý mới có thể mở được Thiên Trì Bí Bảo", 1, "Đóng/no")
		return 1
	end

	if CountFreeRoomByWH(nWidth, nHeight, nFreeItemCellLimit) < nFreeItemCellLimit then
		Say(format("Để bảo đảm tài sản của đại hiệp, xin hãy để trống %d %dx%d hành trang", nFreeItemCellLimit, nWidth, nHeight))
		return 1
	end	
	local tbOpt = {}
	if nCount1 ~= 0 then
		tinsert(tbOpt,format("Sử dụng Chìa khóa như ý/#VnTCMJBoxNewAward(%d, '%s')", nIndexItem, "chiakhoanhuy"))
	end
	if nCount2 ~= 0 then
		tinsert(tbOpt,format("Sử dụng Chìa khóa vàng/#VnTCMJBoxNewAward(%d, '%s')", nIndexItem, "chiakhoavang"))
	end
	if getn(tbOpt) > 0 then
		tinsert(tbOpt, "Đóng/Oncancel")
		Say("Sử dụng chìa khóa để mở rương:", getn(tbOpt), tbOpt)
	end
	return 1
end

function Oncancel()end

function VnTCMJBoxNewAward(nItemIdx, strKeyType)
	local tbKey = tbTCMJ_Key_Require[strKeyType]
	local tbAward = tbTCMJ_Box_Award[strKeyType]
	if not tbKey or not tbAward then
		return
	end
	if ConsumeItem(3, 1, tbKey[1], tbKey[2], tbKey[3], -1) ~= 1 then
		Say("Cần phải có Chìa Khóa Vàng hoặc Chìa Khóa Như ý mới có thể mở được Thiên Trì Bí Bảo", 1, "Đóng/no")
		return
	end
	
	if ConsumeItem(3, 1, 6, 1, 30193, -1) ~= 1 then
		Say("Không tìm thấy Thiên Trì Bí Bảo", 1, "Đóng/no")
		return
	end	
	tbAwardTemplet:Give(tbAward, 1, {"ThienTriMatCanh", "SuDungThienTriBiBao"})	
end