--明月老人对话
--月饼换对应礼品
--mingyuelaoren.lua
--2005-09-07


tbCAKE2GIFT = {
		[891] = { "<#> Bánh trung thu nhân đậu ", "<#> 1 Tiên Thảo lộ ",			{ 6, 1, 71, 1, 0, 0, 0 } },
		[893] = { "<#> Bánh Trung Thu Đậu Trứng", "<#> 1 Phúc Duyên lộ (đại) ",		{ 6, 1, 124, 1, 0, 0, 0 } },
		[895] = { "<#> Bánh Trung thu Hạnh nhân", "<#> Thần Bí Đại Hồng Bao",			{ 6, 1, 402, 1, 0, 0, 0 } },
		[896] = { "<#> Bánh trung thu thập cẩm ", "shijin_ex_goldequip()" }
}

tbSHIJIN2GOLDEQUIP = {
		{ "<#> Đồ phổ Hoàng Kim - Định Quốc Thanh Sa Trường Sam", { 0, 159 }, 0.12 },
		{ "<#> Đồ phổ Hoàng Kim - Định Quốc Ô Sa Phát Quán", { 0, 160 }, 0.12 },
		{ "<#> Đồ phổ Hoàng Kim - Định Quốc Xích Quyên Nhuyễn Ngoa", { 0, 161 }, 0.12 },
		{ "<#> Đồ phổ Hoàng Kim - Định Quốc Tử Đằng Hộ uyển", { 0, 162 }, 0.12 },
		{ "<#> Đồ phổ Hoàng Kim - Định Quốc Ngân Tàm Yêu đái", { 0, 163 }, 0.12 },
		{ "<#> Đồ phổ Hoàng Kim - An Bang Băng Tinh Thạch Hạng Liên", { 0, 164 }, 0.1 },
		{ "<#> Đồ phổ Hoàng Kim - An Bang Cúc Hoa Thạch Chỉ hoàn", { 0, 165 }, 0.1 },
		{ "<#> Đồ phổ Hoàng Kim - An Bang Điền Hoàng Thạch Ngọc Bội", { 0, 166 }, 0.1 },
		{ "<#> Đồ phổ Hoàng Kim - An Bang Kê Huyết Thạch Giới Chỉ ", { 0, 167 }, 0.1 },
}

function main()
	local tbOpp = {
				"<#> Đây là Bánh trung thu nhân đậu, xin mời dùng thử!/#cake_ex_gift(891)",
				"<#> Đây là bánh trung thu đậu trứng, xin mời dùng thử!/#cake_ex_gift(893)",
				"<#> Đây là Bánh Trung thu Hạnh nhân, xin mời dùng thử!/#cake_ex_gift(895)",
				"<#> Đây là bánh trung thu thập cẩm, xin mời dùng thử!/#cake_ex_gift(896)",
				"<#> Không có gì! Ta chỉ đến thăm lão thôi!/OnCancel",
	}
	Say("<#> Tay nghề làm bánh của các vị sư phụ ở đây đều vào hạng thượng thừa. Mỗi năm ta đều trông đợi dịp trung thu này. Bạn trẻ có chuyện gì không?", getn(tbOpp), tbOpp )
end

function OnCancel()
end

function cake_ex_gift(dtype)
	local count = CalcEquiproomItemCount( 6, 1, dtype, -1 )
	if ( count <= 0 ) then
		Say("<#> Bạn trẻ! Bánh trung thu của ngươi đâu? Định trêu chọc già này ư?", 1, "<#> Xin lỗi! Ta sai rồi!/OnCancel" )
		return
	end
	Say("<#> A! Xưa giờ ta chưa bao giờ được ăn bánh ngon như vầy! Đây là chút thành ý! Có bánh ngon nhớ quay lại tặng cho ta nhé!", 1, "Nhận lễ phẩm!/#take_ex_gift("..dtype..")")

end

function take_ex_gift(dtype)
	local dpass = ConsumeEquiproomItem(1, 6, 1, dtype, -1)
	if ( dpass ~= 1 ) then
		print("delete item cake error dtype = "..dtype)
		return
	end
	Msg2Player("<#> Bạn mất 1 "..tbCAKE2GIFT[dtype][1])
	
	if ( dtype == 896 ) then
		shijin_ex_goldequip()
	else
		AddItem(tbCAKE2GIFT[dtype][3][1], tbCAKE2GIFT[dtype][3][2], tbCAKE2GIFT[dtype][3][3], tbCAKE2GIFT[dtype][3][4], tbCAKE2GIFT[dtype][3][5], tbCAKE2GIFT[dtype][3][6], tbCAKE2GIFT[dtype][3][7] )
		Msg2Player("<#> Bạn nhận được "..tbCAKE2GIFT[dtype][2])
		WriteLog(date("%y-%m-%d,%H:%M,").."ACCOUNT:"..GetAccount()..",NAME:"..GetName()..", give "..tbCAKE2GIFT[dtype][1].." in exchange for "..tbCAKE2GIFT[dtype][2])
	end
end

function shijin_ex_goldequip()
	local base = 0
	for i = 1, getn( tbSHIJIN2GOLDEQUIP ) do
		base = base + tbSHIJIN2GOLDEQUIP[ i ][ 3 ]
	end
	base = 100 * base
	
	local sum = 0
	local num = random(1, base)

	for i = 1, getn( tbSHIJIN2GOLDEQUIP ) do
		sum = sum + tbSHIJIN2GOLDEQUIP[i][3] * 100
		if( sum >= num ) then
			AddGoldItem( tbSHIJIN2GOLDEQUIP[i][2][1], tbSHIJIN2GOLDEQUIP[i][2][2] )
			Msg2Player("<#> Bạn nhận được 1 bộ "..tbSHIJIN2GOLDEQUIP[i][1])
			WriteLog(date("%y-%m-%d,%H:%M,").."ACCOUNT:"..GetAccount()..",NAME:"..GetName()..", give "..tbCAKE2GIFT[896][1].." in exchange for "..tbSHIJIN2GOLDEQUIP[i][1])
			break
		end
	end
end