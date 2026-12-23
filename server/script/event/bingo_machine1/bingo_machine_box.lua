Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\objbuffer_head.lua")
Include("\\script\\lib\\log.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
local  _Message =  function (nItemIndex, strBoxName)
	local handle = OB_Create()
	local msg = format("<color=green>Chúc mừng cao thủ <color=yellow>%s<color=green> đã nhận được <color=yellow><%s><color=green> từ <color=yellow><%s><color>" ,GetName(),GetItemName(nItemIndex), strBoxName)
	ObjBuffer:PushObject(handle, msg)
	RemoteExecute("\\script\\event\\msg2allworld.lua", "broadcast", handle)
	OB_Release(handle)
end
local  BingoBoxAddExp =  function (nAmount, strBoxName)
	AddOwnExp(nAmount)
	Msg2Player("Đạt được kinh nghiệm không thể cộng dồn "..nAmount)
	tbLog:PlayerAwardLog("BachBaoRuong", "SuDungTinhMyBaoRuong", "Điểm Kinh Nghiệm", "", nAmount)
	local handle = OB_Create()
	local msg = format("<color=green>Chúc mừng cao thủ <color=yellow>%s<color=green> đã nhận được <color=yellow><%s><color=green> từ <color=yellow><%s><color>" ,GetName(),nAmount.." điểm kinh nghiệm", strBoxName)
	ObjBuffer:PushObject(handle, msg)
	RemoteExecute("\\script\\event\\msg2allworld.lua", "broadcast", handle)
	OB_Release(handle)
end
tbBingoBoxAward = {
	[3053] = {		--Quý trọng bảo rương	
		{szName = "Kim Ô Phát Quán (Max Option) - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={13,0,0,0,0,0}, nRate = 3, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName = "Kim Ô Kim Khải (Max Option - Tự chọn hệ phái)", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={17,0,0,0,0,0}, nRate = 3, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName = "Kim Ô Hài (Max Option) - Tự chọn hệ phái)", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={19,0,0,0,0,0}, nRate = 3, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName = "Kim Ô Yêu Đái (Max Option) - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={16,0,0,0,0,0}, nRate = 3, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName = "Kim Ô Hộ Uyển (Max Option) - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={15,0,0,0,0,0}, nRate = 3, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName = "Kim Ô Hạng Liên (Max Option) - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={12,0,0,0,0,0}, nRate = 3, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName = "Kim Ô Ngọc Bội (Max Option) - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={20,0,0,0,0,0}, nRate = 3, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName = "Kim Ô Thượng Giới Chỉ (Max Option) - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={14,0,0,0,0,0}, nRate = 2, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName = "Kim Ô Hạ Giới Chỉ (Max Option) - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={21,0,0,0,0,0}, nRate = 2, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName = "Kim Ô Khí Giới (Max Option) - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={18,0,0,0,0,0}, nRate = 1, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},	
		{szName="Kim Ô Lệnh",tbProp={6,1,2349,1,0,0},nCount=1, nRate = 12, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Khôi",tbProp={6,1,3173,1,0,0},nCount=1,nRate=1, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Y",tbProp={6,1,3174,1,0,0},nCount=1,nRate=1, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Hài",tbProp={6,1,3175,1,0,0},nCount=1,nRate=1, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Yêu Đái",tbProp={6,1,3176,1,0,0},nCount=1,nRate=1, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Hộ Uyển",tbProp={6,1,3177,1,0,0},nCount=1,nRate=1, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Hạng Liên",tbProp={6,1,3178,1,0,0},nCount=1,nRate=1, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Bội",tbProp={6,1,3179,1,0,0},nCount=1,nRate=1, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Thượng Giới",tbProp={6,1,3180,1,0,0},nCount=1,nRate=1, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Bạch Hổ Đồ Phổ Hạ Giới",tbProp={6,1,3181,1,0,0},nCount=1,nRate=1, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Vũ Khí",tbProp={6,1,3182,1,0,0},nCount=1,nRate=0.5, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Bạch Hổ Lệnh",tbProp={6,1,2357,1,0,0},nCount=1,nRate=0.5, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName = "Điểm Kinh Nghiệm", nRate=10, pFun = function() %BingoBoxAddExp(200e6, "Quý Trọng Bảo Rương") end},
		{szName = "Điểm Kinh Nghiệm", nRate=6, pFun = function() %BingoBoxAddExp(500e6, "Quý Trọng Bảo Rương") end},
		{szName="Long Đảm",tbProp={0,3499},nCount=1,nRate=2,nQuality = 1,nExpiredTime=10080,CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Lưu Huỳnh",tbProp={0,3500},nCount=1,nRate=3,nQuality = 1,nExpiredTime=10080,CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Cuồng Lan",tbProp={0,3501},nCount=1,nRate=2,nQuality = 1,nExpiredTime=10080,CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Thúy Ngọc Băng Huyền",tbProp={0,3502},nCount=1,nRate=3,nQuality = 1,nExpiredTime=10080,CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Ngưng Tuyết Hàn Sương",tbProp={0,3504},nCount=1,nRate=3,nQuality = 1,nExpiredTime=10080,CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Gia Hạn Phù",tbProp={6,1,30225,1,0,0},nCount=1,nRate=1,CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Phong Vân Thạch",tbProp={6,1,30224,1,0,0},nCount=1,nRate=8,CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Hoàng Kim ấn (Cường hóa)",tbProp={0,3211},nCount=1,nRate=7,nQuality = 1,nExpiredTime=129600, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Hoàng Kim ấn (Nhược hóa)",tbProp={0,3221},nCount=1,nRate=7,nQuality = 1,nExpiredTime=129600, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
	},
	[3054] = {--Tinh Mỹ Bảo Rương
		{szName="Bảo Rương Kim Ô Khôi",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={2,0,0,0,0,0}, nRate=3, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bảo Rương Kim Ô Y",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={6,0,0,0,0,0},nRate=3, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bảo Rương Kim Ô Hài",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={8,0,0,0,0,0},nRate=3, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bảo Rương Kim Ô Yêu Đái",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={5,0,0,0,0,0},nRate=3, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bảo Rương Kim Ô Hộ Uyển",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={4,0,0,0,0,0},nRate=3, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bảo Rương Kim Ô Hạng Liên",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={1,0,0,0,0,0},nRate=3, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bảo Rương Kim Ô Bội",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={9,0,0,0,0,0}, nRate=3, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bảo Rương Kim Ô Thượng Giới",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={3,0,0,0,0,0},nRate=2, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bảo Rương Kim Ô Hạ Giới",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={10,0,0,0,0,0},nRate=2, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bảo Rương Kim Ô Vũ Khí",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={7,0,0,0,0,0},nRate=1, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},	
		{szName="Kim Ô Lệnh",tbProp={6,1,2349,1,0,0},nCount=1, nRate = 15, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Khôi",tbProp={6,1,3173,1,0,0},nCount=1, nRate = 1, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Y",tbProp={6,1,3174,1,0,0},nCount=1, nRate = 1, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Hài",tbProp={6,1,3175,1,0,0},nCount=1, nRate = 1, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Yêu Đái",tbProp={6,1,3176,1,0,0},nCount=1, nRate = 1, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Hộ Uyển",tbProp={6,1,3177,1,0,0},nCount=1, nRate = 1, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Hạng Liên",tbProp={6,1,3178,1,0,0},nCount=1, nRate = 1, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Bội",tbProp={6,1,3179,1,0,0},nCount=1, nRate = 1, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Thượng Giới",tbProp={6,1,3180,1,0,0},nCount=1, nRate = 1, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bạch Hổ Đồ Phổ Hạ Giới",tbProp={6,1,3181,1,0,0},nCount=1, nRate = 1, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Vũ Khí",tbProp={6,1,3182,1,0,0},nCount=1, nRate = 0.5, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bạch Hổ Lệnh",tbProp={6,1,2357,1,0,0},nCount=1,nRate=0.5, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Long Đảm",tbProp={0,3499},nCount=1,nRate=2,nQuality = 1,nExpiredTime=10080,CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Lưu Huỳnh",tbProp={0,3500},nCount=1,nRate=2,nQuality = 1,nExpiredTime=10080,CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Cuồng Lan",tbProp={0,3501},nCount=1,nRate=2,nQuality = 1,nExpiredTime=10080,CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Thúy Ngọc Băng Huyền",tbProp={0,3502},nCount=1,nRate=2,nQuality = 1,nExpiredTime=10080,CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Ngưng Tuyết Hàn Sương",tbProp={0,3504},nCount=1,nRate=2,nQuality = 1,nExpiredTime=10080,CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Gia Hạn Phù",tbProp={6,1,30225,1,0,0},nCount=1,nRate=1,CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Phong Vân Thạch",tbProp={6,1,30224,1,0,0},nCount=1,nRate=8,CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Phiên Vũ ",tbProp={0,10,7,1,0,0},nCount=1,nRate=4,nExpiredTime=259200, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName = "Điểm Kinh Nghiệm", nRate=15, pFun = function() %BingoBoxAddExp(100e6, "Tinh Mỹ Bảo Rương") end},
		{szName = "Điểm Kinh Nghiệm", nRate=9, pFun = function() %BingoBoxAddExp(200e6, "Tinh Mỹ Bảo Rương") end},
		{szName = "Điểm Kinh Nghiệm", nRate=2, pFun = function() %BingoBoxAddExp(500e6, "Tinh Mỹ Bảo Rương") end},		
	},
}
tbBingoBoxAward_2 = {
	[3053] = {		--Quý trọng bảo rương	
		{szName = "Kim Ô Phát Quán (Max Option) - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={13,0,0,0,0,0}, nRate = 3, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName = "Kim Ô Kim Khải (Max Option - Tự chọn hệ phái)", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={17,0,0,0,0,0}, nRate = 3, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName = "Kim Ô Hài (Max Option) - Tự chọn hệ phái)", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={19,0,0,0,0,0}, nRate = 3, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName = "Kim Ô Yêu Đái (Max Option) - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={16,0,0,0,0,0}, nRate = 3, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName = "Kim Ô Hộ Uyển (Max Option) - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={15,0,0,0,0,0}, nRate = 3, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName = "Kim Ô Hạng Liên (Max Option) - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={12,0,0,0,0,0}, nRate = 3, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName = "Kim Ô Ngọc Bội (Max Option) - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={20,0,0,0,0,0}, nRate = 3, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName = "Kim Ô Thượng Giới Chỉ (Max Option) - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={14,0,0,0,0,0}, nRate = 2, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName = "Kim Ô Hạ Giới Chỉ (Max Option) - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={21,0,0,0,0,0}, nRate = 2, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName = "Kim Ô Khí Giới (Max Option) - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={18,0,0,0,0,0}, nRate = 1, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},	
		{szName="Đồ Phổ Bạch Hổ Khôi",tbProp={6,1,3173,1,0,0},nCount=1,nRate=1.8, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Y",tbProp={6,1,3174,1,0,0},nCount=1,nRate=1.8, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Hài",tbProp={6,1,3175,1,0,0},nCount=1,nRate=1.8, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Yêu Đái",tbProp={6,1,3176,1,0,0},nCount=1,nRate=1.8, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Hộ Uyển",tbProp={6,1,3177,1,0,0},nCount=1,nRate=1.8, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Hạng Liên",tbProp={6,1,3178,1,0,0},nCount=1,nRate=1.8, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Bội",tbProp={6,1,3179,1,0,0},nCount=1,nRate=1.8, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Thượng Giới",tbProp={6,1,3180,1,0,0},nCount=1,nRate=1.8, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Bạch Hổ Đồ Phổ Hạ Giới",tbProp={6,1,3181,1,0,0},nCount=1,nRate=1.8, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Vũ Khí",tbProp={6,1,3182,1,0,0},nCount=1,nRate=1.2, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Bạch Hổ Lệnh",tbProp={6,1,2357,1,0,0},nCount=1,nRate=1.2, CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName = "Điểm Kinh Nghiệm", nRate=16, pFun = function() %BingoBoxAddExp(200e6, "Quý Trọng Bảo Rương") end},
		{szName = "Điểm Kinh Nghiệm", nRate=8, pFun = function() %BingoBoxAddExp(500e6, "Quý Trọng Bảo Rương") end},
		{szName="Long Đảm",tbProp={0,3499},nCount=1,nRate=5,nQuality = 1,nExpiredTime=10080,CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},		
		{szName="Cuồng Lan",tbProp={0,3501},nCount=1,nRate=5,nQuality = 1,nExpiredTime=10080,CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Thúy Ngọc Băng Huyền",tbProp={0,3502},nCount=1,nRate=5,nQuality = 1,nExpiredTime=10080,CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Ngưng Tuyết Hàn Sương",tbProp={0,3504},nCount=1,nRate=5,nQuality = 1,nExpiredTime=10080,CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Gia Hạn Phù",tbProp={6,1,30225,1,0,0},nCount=1,nRate=3,CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
		{szName="Phong Vân Thạch",tbProp={6,1,30224,1,0,0},nCount=1,nRate=8.4,CallBack = function(nParam) %_Message(nParam, "Quý Trọng Bảo Rương") end},
	},
	[3054] = {--Tinh Mỹ Bảo Rương
		{szName="Bảo Rương Kim Ô Khôi",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={2,0,0,0,0,0}, nRate=3, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bảo Rương Kim Ô Y",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={6,0,0,0,0,0},nRate=3, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bảo Rương Kim Ô Hài",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={8,0,0,0,0,0},nRate=3, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bảo Rương Kim Ô Yêu Đái",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={5,0,0,0,0,0},nRate=3, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bảo Rương Kim Ô Hộ Uyển",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={4,0,0,0,0,0},nRate=3, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bảo Rương Kim Ô Hạng Liên",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={1,0,0,0,0,0},nRate=3, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bảo Rương Kim Ô Bội",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={9,0,0,0,0,0}, nRate=3, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bảo Rương Kim Ô Thượng Giới",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={3,0,0,0,0,0},nRate=2, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bảo Rương Kim Ô Hạ Giới",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={10,0,0,0,0,0},nRate=2, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bảo Rương Kim Ô Vũ Khí",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={7,0,0,0,0,0},nRate=1, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},			
		{szName="Đồ Phổ Bạch Hổ Khôi",tbProp={6,1,3173,1,0,0},nCount=1, nRate = 1.2, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Y",tbProp={6,1,3174,1,0,0},nCount=1, nRate = 1.2, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Hài",tbProp={6,1,3175,1,0,0},nCount=1, nRate = 1.2, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Yêu Đái",tbProp={6,1,3176,1,0,0},nCount=1, nRate = 1.2, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Hộ Uyển",tbProp={6,1,3177,1,0,0},nCount=1, nRate = 1.2, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Hạng Liên",tbProp={6,1,3178,1,0,0},nCount=1, nRate = 1.2, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Bội",tbProp={6,1,3179,1,0,0},nCount=1, nRate = 1.2, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Thượng Giới",tbProp={6,1,3180,1,0,0},nCount=1, nRate = 1.2, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bạch Hổ Đồ Phổ Hạ Giới",tbProp={6,1,3181,1,0,0},nCount=1, nRate = 1.2, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Đồ Phổ Bạch Hổ Vũ Khí",tbProp={6,1,3182,1,0,0},nCount=1, nRate = 0.8, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Bạch Hổ Lệnh",tbProp={6,1,2357,1,0,0},nCount=1,nRate=0.8, CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Long Đảm",tbProp={0,3499},nCount=1,nRate=4,nQuality = 1,nExpiredTime=10080,CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},		
		{szName="Cuồng Lan",tbProp={0,3501},nCount=1,nRate=4,nQuality = 1,nExpiredTime=10080,CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Thúy Ngọc Băng Huyền",tbProp={0,3502},nCount=1,nRate=4,nQuality = 1,nExpiredTime=10080,CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Ngưng Tuyết Hàn Sương",tbProp={0,3504},nCount=1,nRate=4,nQuality = 1,nExpiredTime=10080,CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Gia Hạn Phù",tbProp={6,1,30225,1,0,0},nCount=1,nRate=3,CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},
		{szName="Phong Vân Thạch",tbProp={6,1,30224,1,0,0},nCount=1,nRate=9,CallBack = function(nParam) %_Message(nParam, "Tinh Mỹ Bảo Rương") end},		
		{szName = "Điểm Kinh Nghiệm", nRate=16.6, pFun = function() %BingoBoxAddExp(100e6, "Tinh Mỹ Bảo Rương") end},
		{szName = "Điểm Kinh Nghiệm", nRate=12, pFun = function() %BingoBoxAddExp(200e6, "Tinh Mỹ Bảo Rương") end},
		{szName = "Điểm Kinh Nghiệm", nRate=5, pFun = function() %BingoBoxAddExp(500e6, "Tinh Mỹ Bảo Rương") end},		
	},
}
local tbBingoBoxLog = {
	[3053] = "SuDungQuyTrongBaoRuong",
	[3054] = "SuDungTinhMyBaoRuong",--Tinh Mỹ Bảo Rương
}
local tbBingoBoxTSKDailyLimit = {
	[3053] = 3078,
	[3054] = 3077,--Tinh Mỹ Bảo Rương
}
local tbBingoBoxFreeBag = {
	[3053] = {nW = 1, nH = 1},
	[3054] = {nW = 2, nH = 3},--Tinh Mỹ Bảo Rương
}
function main(nItemIndex)
	local _, _, nP = GetItemProp(nItemIndex)
	if nP ~= 3053 and nP ~= 3054 then
		return 1
	end
	local nTSKID = %tbBingoBoxTSKDailyLimit[nP]
	if PlayerFunLib:CheckTaskDaily(nTSKID, 10, format("Sử dụng vật phẩm %s đạt giới hạn ngày, không thể sử dụng thêm.", GetItemName(nItemIndex)), "<") ~= 1 then
		return 1
	end
	local tbFreeBag = %tbBingoBoxFreeBag[nP]
	if PlayerFunLib:CheckFreeBagCellWH(tbFreeBag.nW, tbFreeBag.nH, 1, "default") ~= 1 then
		return 1
	end
	PlayerFunLib:AddTaskDaily(nTSKID, 1)	
	if mod(PlayerFunLib:GetTaskDailyCount(nTSKID), 4) == 0 then	
		tbAwardTemplet:Give(tbBingoBoxAward_2[nP], 1, {"BachBaoRuong", %tbBingoBoxLog[nP].."2"})
	else
		tbAwardTemplet:Give(tbBingoBoxAward[nP], 1, {"BachBaoRuong", %tbBingoBoxLog[nP]})
	end
	return 0
end