Include("\\script\\lib\\log.lua")
_Message = function (nItemIdx)
	local strItemName = GetItemName(nItemIdx)
	local strMessage = format("<color=green>Chúc mừng <color=yellow>%s<color=green> đã nhận được vật phẩm <color=yellow>%s<color=green>", GetName(), strItemName)
	local handle = OB_Create();
	ObjBuffer:PushObject(handle, strMessage)
	RemoteExecute("\\script\\event\\msg2allworld.lua", "broadcast", handle)
	OB_Release(handle)
end

function pContributionAward(nCount)
	local _ , nTongID = GetTongName()
	if (nTongID > 0) then
		AddContribution(nCount)
		Msg2Player("Bạn nhận được "..nCount.." điểm cống hiến bang hội")
		%tbLog:PlayerActionLog(%EVENT_LOG_TITLE, "SuDungVatPham", nCount.." điểm cống hiến bang hội")
	end
end

tbAward_Ext = {
	["award2000"] = {
		--{szName="Bảo Rương Kim Ô Vũ Khí",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={7,0,0,0,0,0}, CallBack = _Message}
		  {szName = "Kim Ô Khí Giới - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={7,0,0,0,0,0}, CallBack = _Message},
	},
	["awardspecial"] = { 
			{szName="Càn Khôn Song Tuyệt Bội",tbProp={6,1,2219,1,0,0},nCount=1,nRate=0.5,nExpiredTime=43200, CallBack = _Message},
			{szName="Kim Ô Lệnh",tbProp={6,1,2349,1,0,0},nCount=1,nRate=1, CallBack = _Message},
			{szName="Tử Mãng Chi Bảo (Nón)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=2,tbParam={1,0,0,0,0,0}},
			{szName="Tử Mãng Chi Bảo (Đai Lưng)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=2,tbParam={4,0,0,0,0,0}},
			{szName="Tử Mãng Chi Bảo (Bao Tay)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=2,tbParam={3,0,0,0,0,0}},
			{szName="Tử Mãng Chi Bảo (Ngọc Bội)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=2,tbParam={8,0,0,0,0,0}},
			{szName="Tử Mãng Chi Bảo (áo)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=2,tbParam={5,0,0,0,0,0}},
			{szName="Tử Mãng Chi Bảo (Giầy)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=2,tbParam={7,0,0,0,0,0}},
			{szName="Tử Mãng Chi Bảo (Hạng Liên)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=2,tbParam={0,0,0,0,0,0}},
			{szName="Tử Mãng Chi Bảo (Nhẫn Trên)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=1,tbParam={2,0,0,0,0,0}},
			{szName="Tử Mãng Chi Bảo (Nhẫn Dưới)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=1,tbParam={9,0,0,0,0,0}},
			{szName="Tử Mãng Chi Bảo (Vũ Khí)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=1,tbParam={6,0,0,0,0,0}},
			{szName="Đồ Phổ Kim Ô Khôi",tbProp={6,1,2982,1,0,0},nCount=1,nRate=2},
			{szName="Đồ Phổ Kim Ô Y",tbProp={6,1,2983,1,0,0},nCount=1,nRate=2},
			{szName="Đồ Phổ Kim Ô Hài",tbProp={6,1,2984,1,0,0},nCount=1,nRate=2},
			{szName="Đồ Phổ Kim Ô Yêu Đái",tbProp={6,1,2985,1,0,0},nCount=1,nRate=2},
			{szName="Đồ Phổ Kim Ô Hộ Uyển",tbProp={6,1,2986,1,0,0},nCount=1,nRate=2},
			{szName="Đồ Phổ Kim Ô Hạng Liên",tbProp={6,1,2987,1,0,0},nCount=1,nRate=2},
			{szName="Đồ Phổ Kim Ô Bội",tbProp={6,1,2988,1,0,0},nCount=1,nRate=2},
			{szName="Đồ Phổ Kim Ô Thượng Giới",tbProp={6,1,2989,1,0,0},nCount=1,nRate=1},
			{szName="Đồ Phổ Kim Ô Hạ Giới",tbProp={6,1,2990,1,0,0},nCount=1,nRate=1},
			{szName="Đồ Phổ Kim Ô Khí Giới",tbProp={6,1,2991,1,0,0},nCount=1,nRate=1},
			{szName = "Điểm Kinh Nghiệm", nExp=20000000,nRate=40.5},
			{szName = "Điểm Kinh Nghiệm", nExp=50000000,nRate=10},
			{szName = "Điểm Kinh Nghiệm", nExp=100000000,nRate=5},
			{szName="Bảo Rương Kim Ô Khôi",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={2,0,0,0,0,0}, nRate=0.2, CallBack = _Message},
			{szName="Bảo Rương Kim Ô Y",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={6,0,0,0,0,0},nRate=0.2, CallBack = _Message},
			{szName="Bảo Rương Kim Ô Hài",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={8,0,0,0,0,0},nRate=0.2, CallBack = _Message},
			{szName="Bảo Rương Kim Ô Yêu Đái",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={5,0,0,0,0,0},nRate=0.2, CallBack = _Message},
			{szName="Bảo Rương Kim Ô Hộ Uyển",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={4,0,0,0,0,0},nRate=0.2, CallBack = _Message},
			{szName="Bảo Rương Kim Ô Hạng Liên",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={1,0,0,0,0,0},nRate=0.2, CallBack = _Message},
			{szName="Bảo Rương Kim Ô Bội",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={9,0,0,0,0,0}, nRate=0.2, CallBack = _Message},
			{szName="Bảo Rương Kim Ô Thượng Giới",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={3,0,0,0,0,0},nRate=0.1, CallBack = _Message},
			{szName="Bảo Rương Kim Ô Hạ Giới",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={10,0,0,0,0,0},nRate=0.1, CallBack = _Message},
			{szName="Bảo Rương Kim Ô Vũ Khí",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={7,0,0,0,0,0},nRate=0.1, CallBack = _Message},
			{szName="Kim Hoa Chi Bảo",tbProp={6,1,3002,1,0,0},nCount=1,nRate=3.3},
			{szName="Phỉ Thúy Chi Bảo",tbProp={6,1,3003,1,0,0},nCount=1,nRate=2, CallBack = _Message},
			{szName="Phong Vân Chi Bảo",tbProp={6,1,3004,1,0,0},nCount=1,nRate=1, CallBack = _Message},
			{szName="Mặt nạ Vương Giả",tbProp={0,11,561,1,0,0},nCount=1,nRate=1,nExpiredTime=43200, CallBack = _Message},	
		},
	["awardnomal"] ={ --Server cũ và siêu quang
		{szName="Kim Ô Lệnh",tbProp={6,1,2349,1,0,0},nCount=1,nRate=0.1, CallBack = _Message},
		{szName="Đồ Phổ Kim Ô Khôi",tbProp={6,1,2982,1,0,0},nCount=1,nRate=0.3},
		{szName="Đồ Phổ Kim Ô Y",tbProp={6,1,2983,1,0,0},nCount=1,nRate=0.3},
		{szName="Đồ Phổ Kim Ô Hài",tbProp={6,1,2984,1,0,0},nCount=1,nRate=0.3},
		{szName="Đồ Phổ Kim Ô Yêu Đái",tbProp={6,1,2985,1,0,0},nCount=1,nRate=0.3},
		{szName="Đồ Phổ Kim Ô Hộ Uyển",tbProp={6,1,2986,1,0,0},nCount=1,nRate=0.2},
		{szName="Đồ Phổ Kim Ô Hạng Liên",tbProp={6,1,2987,1,0,0},nCount=1,nRate=0.3},
		{szName="Đồ Phổ Kim Ô Bội",tbProp={6,1,2988,1,0,0},nCount=1,nRate=0.3},
		{szName="Đồ Phổ Kim Ô Thượng Giới",tbProp={6,1,2989,1,0,0},nCount=1,nRate=0.2},
		{szName="Đồ Phổ Kim Ô Hạ Giới",tbProp={6,1,2990,1,0,0},nCount=1,nRate=0.2},
		{szName="Đồ Phổ Kim Ô Khí Giới",tbProp={6,1,2991,1,0,0},nCount=1,nRate=0.2},
		{szName="Kim Hoa Chi Bảo",tbProp={6,1,3002,1,0,0},nCount=1,nRate=0.5},
		{szName="Phỉ Thúy Chi Bảo",tbProp={6,1,3003,1,0,0},nCount=1,nRate=0.2,CallBack = _Message},
		{szName="Phong Vân Chi Bảo",tbProp={6,1,3004,1,0,0},nCount=1,nRate=0.1,CallBack = _Message},
		{szName="Bảo Rương Kim Ô Khôi",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={2,0,0,0,0,0}, nRate=0.004, CallBack = _Message},
		{szName="Bảo Rương Kim Ô Y",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={6,0,0,0,0,0},nRate=0.004, CallBack = _Message},
		{szName="Bảo Rương Kim Ô Hài",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={8,0,0,0,0,0},nRate=0.004, CallBack = _Message},
		{szName="Bảo Rương Kim Ô Yêu Đái",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={5,0,0,0,0,0},nRate=0.004, CallBack = _Message},
		{szName="Bảo Rương Kim Ô Hộ Uyển",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={4,0,0,0,0,0},nRate=0.004, CallBack = _Message},
		{szName="Bảo Rương Kim Ô Hạng Liên",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={1,0,0,0,0,0},nRate=0.004, CallBack = _Message},
		{szName="Bảo Rương Kim Ô Bội",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={9,0,0,0,0,0}, nRate=0.004, CallBack = _Message},
		{szName="Bảo Rương Kim Ô Thượng Giới",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={3,0,0,0,0,0},nRate=0.002, CallBack = _Message},
		{szName="Bảo Rương Kim Ô Hạ Giới",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={10,0,0,0,0,0},nRate=0.002, CallBack = _Message},
		{szName="Bảo Rương Kim Ô Vũ Khí",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={7,0,0,0,0,0},nRate=0.001, CallBack = _Message},
		{szName="20000 Điểm Cống Hiến Bang Hội",nCount=1,nRate=4.5, pFun = function() %pContributionAward(20000) end},
		{szName="50000 Điểm Cống Hiến Bang Hội",nCount=1,nRate=2.5, pFun = function() %pContributionAward(50000) end},
		{szName="100000 Điểm Cống Hiến Bang Hội",nCount=1,nRate=1, pFun = function() %pContributionAward(100000) end},
		{szName="Mật tịch kĩ năng 150 (Cấp 19)",tbProp={6,1,30170,1,0,0},nCount=1,nRate=0.02, CallBack = _Message},
		{szName="Mật tịch kĩ năng 150 (Cấp 20)",tbProp={6,1,30171,1,0,0},nCount=1,nRate=0.02, CallBack = _Message},
		{szName="Mặt nạ Vương Giả",tbProp={0,11,561,1,0,0},nCount=1,nRate=0.05,nExpiredTime=43200, CallBack = _Message},
		{szName="Anh Hùng Thiếp",tbProp={6,1,1604,1,0,0},nCount=1,nRate=1,nExpiredTime=43200},
		{szName="Hồi thiên tái tạo lễ bao",tbProp={6,1,2527,1,0,0},nCount=1,nRate=1,nExpiredTime=43200},
		{szName="Sát Thủ Giản lễ hộp",tbProp={6,1,2339,1,0,0},nCount=1,nRate=1},
		{szName="Viêm Đế Lệnh",tbProp={6,1,1617,1,0,0},nCount=1,nRate=1,nExpiredTime=43200},
		{szName="Chìa khóa vàng",tbProp={6,1,30191,1,0,0},nCount=1,nRate=1,nExpiredTime=20160},
		{szName="Chìa Khóa Như ý",tbProp={6,1,2744,1,0,0},nCount=1,nRate=2,nExpiredTime=20160},
		{szName="Càn Khôn Song Tuyệt Bội",tbProp={6,1,2219,1,0,0},nCount=1,nRate=0.1,nExpiredTime=43200, CallBack = _Message},
		{szName="Ngũ Hành Kỳ Thạch",tbProp={6,1,2125,1,0,0},nCount=1,nRate=20},
		{szName="Kích Công Trợ Lực Hoàn",tbProp={6,1,2952,1,0,0},nCount=1,nRate=0.1,nExpiredTime=43200},
		{szName="Âm Dương Hoạt Huyết Đơn",tbProp={6,1,2953,1,0,0},nCount=1,nRate=0.1,nExpiredTime=43200},
		{szName="Bách Niên Trân Lộ",tbProp={6,1,2266,1,0,0},nCount=1,nRate=0.1},
		{szName="Thiên Niên Trân Lộ",tbProp={6,1,2267,1,0,0},nCount=1,nRate=0.1},
		{szName="Vạn Niên Trân Lộ",tbProp={6,1,2268,1,0,0},nCount=1,nRate=0.1},
		{szName="Hồi thành phù (nhỏ) ",tbProp={6,1,1082,1,0,0},nCount=1,nRate=0.1,nExpiredTime=20160},
		{szName="Hồi thành phù (lớn) ",tbProp={6,1,1083,1,0,0},nCount=1,nRate=0.1,nExpiredTime=20160},
		{szName="Long Huyết Hoàn",tbProp={6,1,2117,1,0,0},nCount=1,nRate=1,nExpiredTime=20160},
		{szName="Tống Kim Chiêu Binh Lễ Bao",tbProp={6,1,30084,1,0,0},nCount=1,nRate=1,nExpiredTime=20160},
		{szName = "Điểm Kinh Nghiệm", nExp=5000000,nRate=49.527},
		{szName = "Điểm Kinh Nghiệm", nExp=10000000,nRate=6},
		{szName = "Điểm Kinh Nghiệm", nExp=15000000,nRate=2.5},
		{szName = "Điểm Kinh Nghiệm", nExp=20000000,nRate=0.5},
		{szName = "Điểm Kinh Nghiệm", nExp=50000000,nRate=0.05},
	},
}	