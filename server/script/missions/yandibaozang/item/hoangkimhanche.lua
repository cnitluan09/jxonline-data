Include("\\script\\lib\\awardtemplet.lua")
-- [stripped post-SHXT] Include("\\script\\vng_event\\change_request_baoruong\\exp_award.lua")

function GetDesc(nItem)
	return ""
end

function main(nItem)
	if (CalcFreeItemCellCount() < 1) then
		Talk(1, "", "<#>Xin hãy sắp xếp lại hành trang ít nhất còn trống 1 ô rồi hãy mở Bảo Rương")
		return 1
	end
	local nCount = CalcItemCount(3, 6, 1, 4261, -1)
	if nCount >= 5 then
		--Fix lỗi không mất chìa khóa như ý khi bỏ trong rương - Modified by DinhHQ -20110812
    		if ConsumeItem(3, 5, 6, 1, 4261, -1) ~= 1 then
    			Msg2Player("Cần có 5 Chìa Khóa Hoàng Kim mới mở được Bảo Rương")
			return 1
    		end
    	--ConsumeEquiproomItem(1, 6, 2812, 1, -1);--扣除信使宝箱
    	local tbAward = 
    	{
		{szName="[Hạn chế thời gian] Mộng Long Tử Kim Bát Nhã Giới",tbProp={0,769},	nQuality = 1,nRate=5},
		{szName="[Hạn chế thời gian] Phục Ma Vô Lượng Kim Cang Uyển",tbProp={0,771},	nQuality = 1,nRate=5},
		{szName="[Hạn chế thời gian] Tứ Không Đạt Ma Tăng Hài",tbProp={0,776},	nQuality = 1,nRate=5},				
		{szName="[Hạn chế thời gian] Ngự Long Tấn Phong Phát Cơ",tbProp={0,793},	nQuality = 1,nRate=5},
		{szName="[Hạn chế thời gian] Vô Gian Thanh Phong Nhuyễn Kịch",tbProp={0,796},	nQuality = 1,nRate=0.2},
		{szName="[Hạn chế thời gian] Vô Yểm Thu Thủy Lưu Quang Đái",tbProp={0,801},	nQuality = 1,nRate=5},	
		{szName="[Hạn chế thời gian] Vô Trần Tịnh ảnh Lưu Tô",tbProp={0,808},	nQuality = 1,nRate=5},
		{szName="[Hạn chế thời gian] Thê Hoàng Huệ Tâm Trường Sinh Khấu",tbProp={0,811},	nQuality = 1,nRate=5},	
		{szName="[Hạn chế thời gian] Bích Hải Hoàn Châu Tuyên Thanh Cân",tbProp={0,816},	nQuality = 1,nRate=5},			
		{szName="[Hạn chế thời gian] Minh Hoan Song Hoàn Xà Khấu",tbProp={0,829},	nQuality = 1,nRate=5},
		{szName="[Hạn chế thời gian] Chú Phọc Trùng Cốt Ngọc Bội",tbProp={0,834},	nQuality = 1,nRate=5},
		{szName="[Hạn chế thời gian] Thiên Quang Địa Hành Thiên Lý  Ngoa",tbProp={0,843},	nQuality = 1,nRate=5},
		{szName="[Hạn chế thời gian] Địa Phách Phong Hàn Thúc Yêu",tbProp={0,854},	nQuality = 1,nRate=5},
		{szName="[Hạn chế thời gian] Đồng Cừu Ngự Long Ngọc Bội",tbProp={0,855},	nQuality = 1,nRate=5},
		{szName="[Hạn chế thời gian] Ma Sát Cử Hỏa Liêu Thiên Hoàn",tbProp={0,868},	nQuality = 1,nRate=5},		
		{szName="[Hạn chế thời gian] Ma Hoàng Dung Kim Đoạn Nhật Giới",tbProp={0,874},	nQuality = 1,nRate=5},
		{szName="[Hạn chế thời gian] Lăng Nhạc Vô Ngã Thúc Đái",tbProp={0,876},	nQuality = 1,nRate=5},
		{szName="[Hạn chế thời gian] Cập Phong Thúy Ngọc Huyền Hoàng Uyển",tbProp={0,881},	nQuality = 1,nRate=5},		
		{szName="[Hạn chế thời gian] Lôi Khung Linh Ngọc ẩn Lôi Uyển",tbProp={0,888},	nQuality = 1,nRate=5},
		{szName="[Hạn chế thời gian] Vụ Hoan Thái Uyên Chân Vũ Liên",tbProp={0,891},	nQuality = 1,nRate=5},	
		{szName="[Hạn chế thời gian] Vụ Hoan Thái Uyên Chân Vũ Liên",tbProp={0,891},	nQuality = 1,nRate=5},			
    	}
    	
    	tbAwardTemplet:GiveAwardByList(tbAward, format("USE %s", "Bảo Rương Hoàng Kim"))
    	return
	else
		Msg2Player("Cần có 5 Chìa Khóa Hoàng Kim mới mở được Bảo Rương")
		return 1
	end
end
