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
	if nCount >= 1 then
		--Fix lỗi không mất chìa khóa như ý khi bỏ trong rương - Modified by DinhHQ -20110812
    		if ConsumeItem(3, 1, 6, 1, 4261, -1) ~= 1 then
    			Msg2Player("Cần có một Chìa Khóa Hoàng Kim mới mở được Bảo Rương")
			return 1
    		end
    	--ConsumeEquiproomItem(1, 6, 2812, 1, -1);--扣除信使宝箱
    	local tbAward = 
    	{
		{szName="Mộng Long Chính Hồng Tăng Mão",tbProp={0,1},	nQuality = 1,nRate=1.25},
		{szName="Mộng Long Huyền Ti Phát đái",tbProp={0,3},	nQuality = 1,nRate=1.25},
		{szName="Mộng Long Đạt Ma Tăng hài",tbProp={0,5},	nQuality = 1,nRate=1.25},				
		{szName="Phục Ma Huyền Hoàng Cà Sa",tbProp={0,7},	nQuality = 1,nRate=1.25},
		{szName="Phục Ma Phổ Độ Tăng hài",tbProp={0,10},	nQuality = 1,nRate=1.25},
		{szName="Phục Ma Ô Kim Nhuyễn Điều",tbProp={0,8},	nQuality = 1,nRate=1.25},	
		{szName="Tứ Không Tử Kim Cà Sa",tbProp={0,12},	nQuality = 1,nRate=1.25},
		{szName="Tứ Không Nhuyễn Bì Hộ Uyển",tbProp={0,14},	nQuality = 1,nRate=1.25},	
		{szName="Tứ Không Hộ pháp Yêu đái",tbProp={0,13},	nQuality = 1,nRate=1.25},			
		{szName="Hám Thiên Vũ Thần Tương Kim Giáp",tbProp={0,17},	nQuality = 1,nRate=1.25},
		{szName="Hám Thiên Uy Vũ Thúc yêu đái",tbProp={0,18},	nQuality = 1,nRate=1.25},
		{szName="Hám Thiên Thừa Long Chiến Ngoa",tbProp={0,20},	nQuality = 1,nRate=1.25},
		{szName="Kế Nghiệp Huyền Vũ Hoàng Kim Khải",tbProp={0,22},	nQuality = 1,nRate=1.25},
		{szName="Kế Nghiệp Bạch Hổ Vô Song khấu",tbProp={0,23},	nQuality = 1,nRate=1.25},
		{szName="Kế Nghiệp Chu Tước Lăng Vân Ngoa",tbProp={0,25},	nQuality = 1,nRate=1.25},		
		{szName="Ngự Long Chiến Thần Phi Quải giáp",tbProp={0,27},	nQuality = 1,nRate=1.25},
		{szName="Ngự Long Thiên Môn Thúc Yêu hoàn",tbProp={0,28},	nQuality = 1,nRate=1.25},
		{szName="Ngự Long Tấn Phong Hộ yển",tbProp={0,29},	nQuality = 1,nRate=1.25},		
		{szName="Vô Gian Phất Vân Ti đái",tbProp={0,33},	nQuality = 1,nRate=1.25},
		{szName="Vô Gian Cầm Vận Hộ Uyển",tbProp={0,34},	nQuality = 1,nRate=1.25},
		{szName="Vô Gian Thanh Phong Truy Y",tbProp={0,32},	nQuality = 1,nRate=1.25},		
		{szName="Vô Ma Ma Ni quán",tbProp={0,36},	nQuality = 1,nRate=1.25},
		{szName="Vô Ma Tử Khâm Cà Sa",tbProp={0,37},	nQuality = 1,nRate=1.25},
		{szName="Vô Ma Hồng Truy Nhuyễn Tháp hài",tbProp={0,40},	nQuality = 1,nRate=1.25},		
		{szName="Vô Trần Thanh Tâm Hướng Thiện Châu",tbProp={0,42},	nQuality = 1,nRate=1.25},
		{szName="Tê Hoàng Tuệ Tâm Khinh Sa Y	",tbProp={0,47},	nQuality = 1,nRate=1.25},
		{szName="Tê Hoàng Phong Tuyết Bạch Vân Thúc Đái",tbProp={0,48},	nQuality = 1,nRate=1.25},
		{szName="Tê Hoàng Băng Tung Cẩm uyển",tbProp={0,49},	nQuality = 1,nRate=1.25},		
		{szName="Bích Hải Hoàn Châu Vũ Liên	",tbProp={0,52},	nQuality = 1,nRate=1.25},
		{szName="Bích Hải Hồng Linh Kim Ti đái	",tbProp={0,53},	nQuality = 1,nRate=1.25},
		{szName="Bích Hải Hồng Lăng Ba",tbProp={0,53},	nQuality = 1,nRate=1.25},		
		{szName="U Lung Xích Yết Mật trang",tbProp={0,57},	nQuality = 1,nRate=1.25},
		{szName="U Lung Thanh Ngô Triền yêu",tbProp={0,58},	nQuality = 1,nRate=1.25},
		{szName="U Lung Ngân Thềm Hộ Uyển",tbProp={0,59},	nQuality = 1,nRate=1.25},		
		{szName="U Lung Mặc Thù Nhuyễn Lý",tbProp={0,60},	nQuality = 1,nRate=1.25},		
		{szName="Minh ảo U Độc ám Y",tbProp={0,62},	nQuality = 1,nRate=1.25},
		{szName="Minh ảo Hủ Cốt Hộ uyển",tbProp={0,64},	nQuality = 1,nRate=1.25},
		{szName="Minh ảo Song Hoàn Xà Hài",tbProp={0,65},	nQuality = 1,nRate=1.25},		
		{szName="Chú Phược Diệt Lôi Cảnh Phù",tbProp={0,67},	nQuality = 1,nRate=1.25},
		{szName="Băng Hàn Huyền Y Thúc Giáp",tbProp={0,72},	nQuality = 1,nRate=1.25},
		{szName="Băng Hàn Tâm Tiễn Yêu Khấu",tbProp={0,73},	nQuality = 1,nRate=1.25},
		{szName="Băng Hàn Nguyệt ảnh Ngoa",tbProp={0,75},	nQuality = 1,nRate=1.25},		
		{szName="Thiên Quang Định Tâm Ngưng Thần Phù",tbProp={0,77},	nQuality = 1,nRate=1.25},
		{szName="Thiên Quang Sâm La Thúc Đái",tbProp={0,78},	nQuality = 1,nRate=1.25},
		{szName="Thiên Quang Song Bạo Hàn Thiết Trạc",tbProp={0,79},	nQuality = 1,nRate=1.25},		
		{szName="Sâm Hoang KimTiền Liên Hoàn Giáp",tbProp={0,82},	nQuality = 1,nRate=1.25},
		{szName="Sâm Hoang Hồn Giảo Yêu Thúc",tbProp={0,83},	nQuality = 1,nRate=1.25},
		{szName="Sâm Hoang Tinh Vẫn Phi Lý",tbProp={0,85},	nQuality = 1,nRate=1.25},		
		{szName="Địa Phách Ngũ hành Liên Hoàn Quán",tbProp={0,86},	nQuality = 1,nRate=1.25},
		{szName="Địa Phách Hắc Diệm Xung Thiên Liên",tbProp={0,87},	nQuality = 1,nRate=1.25},		
		{szName="Đồng Cừu Phi Long Đầu hoàn",tbProp={0,91},	nQuality = 1,nRate=1.25},
		{szName="Đồng Cừu Giáng Long Cái Y",tbProp={0,92},	nQuality = 1,nRate=1.25},
		{szName="Đồng Cừu Tiềm Long Yêu Đái",tbProp={0,93},	nQuality = 1,nRate=1.25},
		{szName="Địch Khái Cửu Đại Cái Y",tbProp={0,97},	nQuality = 1,nRate=1.25},
		{szName="Địch Khái Triền Mãng yêu đái",tbProp={0,98},	nQuality = 1,nRate=1.25},
		{szName="Địch Khái Cẩu Tích Bì Hộ uyển",tbProp={0,99},	nQuality = 1,nRate=1.25},
		{szName="Ma Sát Tàn Dương ảnh Huyết Giáp",tbProp={0,102},	nQuality = 1,nRate=1.25},
		{szName="Ma Sát Xích Ký Tỏa Yêu Khấu",tbProp={0,103},	nQuality = 1,nRate=1.25},
		{szName="Ma Sát Cử Hỏa Liêu Thiên uyển",tbProp={0,104},	nQuality = 1,nRate=1.25},		
		{szName="Ma Hoàng án Xuất Hổ Hạng Khuyên",tbProp={0,107},	nQuality = 1,nRate=1.25},
		{szName="Ma Hoàng Khê Cốc Thúc yêu đái",tbProp={0,108},	nQuality = 1,nRate=1.25},
		{szName="Ma Hoàng Đăng Đạp Ngoa",tbProp={0,110},	nQuality = 1,nRate=1.25},		
		{szName="Ma Thị Lệ Ma Phệ Tâm Liên",tbProp={0,112},	nQuality = 1,nRate=1.25},
		{szName="Ma Thị Huyết Ngọc Thất Sát Bội",tbProp={0,114},	nQuality = 1,nRate=1},
		{szName="Ma Thị sơn  Hải Phi Hồng Lý",tbProp={0,115},	nQuality = 1,nRate=1.25},		
		{szName="Lăng Nhạc Thái Cực Kiếm",tbProp={0,116},	nQuality = 1,nRate=1.25},
		{szName="Lăng Nhạc Vô Ngã đạo bào",tbProp={0,117},	nQuality = 1,nRate=1.25},
		{szName="Lăng Nhạc Nộ Lôi Giới",tbProp={0,118},	nQuality = 1,nRate=1.25},		
		{szName="Cập Phong Tam Thanh Phù",tbProp={0,122},	nQuality = 1,nRate=1.25},
		{szName="Cập Phong Huyền Ti Tam Đoạn cẩm",tbProp={0,123},	nQuality = 1,nRate=1.25},
		{szName="Cập Phong Thúy Ngọc Huyền Hoàng Bội",tbProp={0,124},	nQuality = 1,nRate=1.25},		
		{szName="Sương Tinh Ngạo Sương đạo bào",tbProp={0,127},	nQuality = 1,nRate=1.25},
		{szName="Sương Tinh Thanh Phong Lũ đái",tbProp={0,128},	nQuality = 1,nRate=1.25},
		{szName="Sương Tinh Thiên Tinh Băng Tinh thủ",tbProp={0,129},	nQuality = 1,nRate=1.25},		
		{szName="Lôi Khung Thiên Địa Hộ phù",tbProp={0,132},	nQuality = 1,nRate=1.25},
		{szName="Lôi Khung Phong Lôi Thanh Cẩm đái",tbProp={0,133},	nQuality = 1,nRate=1.25},
		{szName="Lôi Khung Linh Ngọc Uẩn Lôi",tbProp={0,134},	nQuality = 1,nRate=1.25},		
		{szName="Vụ ảo Bắc Minh Đạo quán",tbProp={0,136},	nQuality = 1,nRate=1.25},
		{szName="Vụ ảo Thanh ảnh Huyền Ngọc Bội",tbProp={0,139},	nQuality = 1,nRate=1.25},
		{szName="Vụ ảo Tung Phong Tuyết ảnh ngoa",tbProp={0,140},	nQuality = 1,nRate=1.25},		
		{szName="3.000.000 Exp", 
			pFun = function (tbItem, nItemCount, szLogTitle)
				%tbvng_ChestExpAward:ExpAward(200000000, "Bảo Rương Hoàng Kim")
			end,
			nRate = 0.25,
		},		
    	}
    	
    	tbAwardTemplet:GiveAwardByList(tbAward, format("USE %s", "Bảo Rương Hoàng Kim"))
    	return
	else
		Msg2Player("Cần có một Chìa Khóa Hoàng Kim mới mở được Bảo Rương")
		return 1
	end
end
