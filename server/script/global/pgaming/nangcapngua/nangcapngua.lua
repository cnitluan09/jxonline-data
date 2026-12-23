-- Create & Modified by pg4i3n
-- Bán ngựa Dương Châu - 205 198
	
-- Nguyên vật liệu dùng để nâng cấp chiến mã
	-- Cỏ tươi - 6,1,4891 :  mua ở Bà chủ tiệm vật nuôi Dương Châu 224,193
			-- xếp chồng, giá mỗi cái là 5 vạn
	-- Dây thừng 6,1,4892 : mua ở Bà chủ tiệm vật nuôi Dương Châu 224,193
			-- xếp chồng, giá mỗi cái là 5 vạn
	-- Bắc đẩu thuần mã thuật - 6,1,4894 : mua ở kỳ trân các giá 50xu
			-- KHÔNG xếp chồng, giá 100 tiền đồng
	-- Vật phẩm chứa điểm tích lũy nâng cấp chiến mã
		-- Bắc đẩu thần mã đơn 6,1,4893 : mua ở kỳ trân các
		
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\lib\\progressbar.lua")
Include("\\script\\global\\pgaming\\nangcapngua\\lib\\inc.lua")

function pgHorseUpgradeMain()
	local pg_1 = {}
	tinsert(pg_1, "Xin giúp tại hạ nâng cấp chiến mã/pgHorseUpgradeMain_1")
	tinsert(pg_1, "Ta muốn rút điểm tích lũy nâng cấp chiến mã/pgHorseUpgradeMain_GetPoint")
	tinsert(pg_1, "Tìm hiểu nguyên liệu cần thiết để nâng cấp chiến mã/#pgHorseUpgradeMainInfoUpgrade()")
	tinsert(pg_1, "Kết thúc đối thoại!/pg.OnCancel")
	return Say("Ngựa "..pg.C(1, "Xích Thố").." của Quan Vân Trường có màu đỏ nổi bật, "..pg.C(1,"Ô Vân Đạp Tuyết").." của Trương Phi lại có màu đen như củachủ nhân... là đặc điểm nổi tiếng của những con ngựa quý thời cổ đại!", getn(pg_1), pg_1)
end

function pgHorseUpgradeMainInfoUpgrade(pg_1)
	if pg_1 then
		if pg_1 == 1 then
			local _pgTbHORSE = { -- Ngựa cần nâng cấp
				-- pg_1_1: ngựa - pg_1_2: Name - pg_1_3: bắc đẩu thuần mã thuật - pg_1_4: cỏ tươi - pg_1_5: dây thừng - pg_1_6: tỷ lệ thành công - pg_1_7: tích lũy cần thiết - pg_1_8: Task số lần nâng cấp thất bại
				{pg_1_1 = {0,10,5,6}, pg_1_2 = "Ô Vân Đạp Tuyết", pg_1_3 = 1, pg_1_4 = 30, pg_1_5 = 50, pg_1_6 = 10, pg_1_7 = 800, pg_1_8 = 5950},
				{pg_1_1 = {0,10,5,7}, pg_1_2 = "Xích Thố", pg_1_3 = 1, pg_1_4 = 50, pg_1_5 = 100, pg_1_6 = 5, pg_1_7 = 1500, pg_1_8 = 5949},
				{pg_1_1 = {0,10,5,8}, pg_1_2 = "Tuyệt ảnh", pg_1_3 = 1, pg_1_4 = 60, pg_1_5 = 150, pg_1_6 = 4, pg_1_7 = 1700, pg_1_8 = 5951},
				{pg_1_1 = {0,10,5,9}, pg_1_2 = "Đích Lô", pg_1_3 = 1, pg_1_4 = 70, pg_1_5 = 200, pg_1_6 = 3, pg_1_7 = 1800, pg_1_8 = 5952},
				{pg_1_1 = {0,10,5,10}, pg_1_2 = "Chiếu Dạ Ngọc Sư Tử", pg_1_3 = 1, pg_1_4 = 100, pg_1_5 = 250, pg_1_6 = 2, pg_1_7 = 2000, pg_1_8 = 5948},
				{pg_1_1 = {0,10,8,10}, pg_1_2 = "Phi Vân", pg_1_3 = 1, pg_1_4 = 150, pg_1_5 = 300, pg_1_6 = 1, pg_1_7 = 2500, pg_1_8 = 5947},
				--{pg_1_1 = {0,10,6,10}, pg_1_2 = "Bôn Tiêu", pg_1_3 = 8, pg_1_4 = 7, pg_1_5 = 2, pg_1_6 = 10, pg_1_7 = 200, pg_1_8 = 5946},
				--{pg_1_1 = {0,10,34,10}, pg_1_2 = "Xích Long Câu", pg_1_3 = 12, pg_1_4 = 8, pg_1_5 = 3, pg_1_6 = 10, pg_1_7 = 300, pg_1_8 = 5938},
				--{pg_1_1 = {0,10,35,10}, pg_1_2 = "Siêu Quang", pg_1_3 = 16, pg_1_4 = 10, pg_1_5 = 5, pg_1_6 = 10, pg_1_7 = 400, pg_1_8 = 5937},
			}
			local pg_2 = 0
			local pg_3_G, pg_3_D, pg_3_P, pg_3_L, pg_3_S
			for pg_Loop_1 = 1, getn(_pgTbHORSE) do
				pg_3_G, pg_3_D, pg_3_P, pg_3_L, pg_3_S = GetItemProp(GetGiveItemUnit(1))
				if pg_3_G == 0 and pg_3_D == 10 and pg_3_P == 2 and pg_3_L >= 9 then
					pg_2 = -1
				elseif _pgTbHORSE[pg_Loop_1].pg_1_1[1] == pg_3_G and _pgTbHORSE[pg_Loop_1].pg_1_1[2] == pg_3_D and _pgTbHORSE[pg_Loop_1].pg_1_1[3] == pg_3_P and _pgTbHORSE[pg_Loop_1].pg_1_1[4] == pg_3_L then
					pg_2 = pg_Loop_1
				end
			end
			if pg_2 == 0 then
				return Talk(1,"","Cái này không phải chiến mã hoặc không thể tiến hành nâng cấp, xin các hạ kiểm tra lại!")
			elseif pg_2 == getn(_pgTbHORSE) then
				return Talk(1,"","Lão phu không thể nâng cấp Thần mã này vì đã đạt đến cảnh giới, xin hãy đi tìm vị cao nhân khác!")
			end
			local pg_3
			if pg_2 == -1 then
				pg_2 = 0
				pg_3 = "Túc Sương"
			else
				pg_3 = _pgTbHORSE[pg_2].pg_1_2
			end
			return Say("Chiến mã: "..pg.C(1, pg_3)
				.."<enter>Nâng lên thần mã: "..pg.C(4, _pgTbHORSE[pg_2+1].pg_1_2)
				.." Yêu cầu:"
				.."<enter>"..pg.C(2, _pgTbHORSE[pg_2+1].pg_1_3.." Bắc đẩu thuẫn mã thuật")
				.."<enter>"..pg.C(2, _pgTbHORSE[pg_2+1].pg_1_4.." Cỏ tươi")
				.."<enter>"..pg.C(2, _pgTbHORSE[pg_2+1].pg_1_5.." Dây thừng")
				.."<enter>Tỷ lệ thành công: "..pg.C(2, _pgTbHORSE[pg_2+1].pg_1_6).."%"
				.."<enter>Hoặc tích lũy: "..pg.C(2, GetTask(5953).."/".._pgTbHORSE[pg_2+1].pg_1_7).." điểm"
				.."<enter>Số lần thất bại: "..pg.C(2, GetTask(_pgTbHORSE[pg_2+1].pg_1_8)).." lần", 1,
				"Ta biết rồi!/pg.OnCancel")
		else
			return Talk(1,"","Mỗi lần chỉ có thể tìm hiểu về 1 loại chiến mã, các hạ vui lòng kiểm tra lại!")
		end
	end
	return GiveItemUI("Nâng Cấp Chiến Mã", "Đặt loại chiến mã mà các hạ muốn nâng cấp vào đây!", "pgHorseUpgradeMainInfoUpgrade", "pg.OnCancel", 1);
end

function pgHorseUpgradeMain_GetPoint()
	Say("Hiện tại các hạ đang có "..pg.C(1, GetTask(5953)).." điểm tích lũy<enter>Mỗi lần rút ra sẽ bị mất "..pg.C(2,"12 điểm").." đổi lấy vật phẩm <enter>chứa 10 điểm lưu trữ<enter>các hạ muốn thực hiện thao tác này không!", 2, "Xác nhận lấy ra vật phẩm lưu trữ điểm/pgHorseUpgradeMain_GetPoint_Ok", "Đợi ta suy nghĩ lại!/pg.OnCancel")
end

function pgHorseUpgradeMain_GetPoint_Ok()
	if GetTask(5953) >= 12 then
		SetTask(5953, GetTask(5953) - 12)
		AddItem(6,1,4893,1,0,0)
		Msg2Player(pg.C(1, "Nhận được 1 "..pg.C(1,"Bắc đầu thần mã đơn").."!"))
	else
		return Talk(1,"","Hình như điểm tích lũy của các hạ không đủ để thực <enter>hiện thao tác!")
	end
end

function pgHorseUpgradeMain_1()
	return Talk(1, "pgHorseUpgradeMain_2", "Điểm tích lũy nâng cấp chiến mã: <color=yellow>"..GetTask(5953).."<color><enter>Khi đủ điểm tích lũy sẽ có tỷ lệ thành công 100%.<enter><color=yellow><bclr=red>Chú ý: Cần đặt đúng nguyên liệu theo yêu cầu, nếu dư sẽ không trả lại đâu nhé.")
end

function pgHorseUpgradeMain_2()
	GiveItemUI("Nâng Cấp Chiến Mã", "Vật phẩm cần thiết<enter><color=blue>- Chiến mã cần nâng cấp<enter>- Bắc đẩu thuần mã thuật<enter>  Săn Boss Hoàng Kim có cơ hội nhận được<enter>- Cỏ tươi<enter>  Gặt ở Mạc Bắc Thảo Nguyên<enter>(154,150),(194,199),(194,150),(155,195)<enter>- Dây thừng<enter>  Mua ở npc nâng cấp ngựa<enter>- Và các nguyên liệu tăng may mắn như: Phúc Duyên, Thủy Tinh", "pgHorseUpgradeMain_3", "pg.OnCancel", 1);
end

function pgHorseUpgradeMain_3(pgCount)
	local _pgTbHORSE = { -- Ngựa cần nâng cấp
		-- pg_1_1: ngựa - pg_1_2: Name - pg_1_3: bắc đẩu thuần mã thuật - pg_1_4: cỏ tươi - pg_1_5: dây thừng - pg_1_6: tỷ lệ thành công - pg_1_7: tích lũy cần thiết - pg_1_8: Task số lần nâng cấp thất bại
		{pg_1_1 = {0,10,5,6}, pg_1_2 = "Ô Vân Đạp Tuyết", pg_1_3 = 1, pg_1_4 = 30, pg_1_5 = 50, pg_1_6 = 10, pg_1_7 = 800, pg_1_8 = 5950},
				{pg_1_1 = {0,10,5,7}, pg_1_2 = "Xích Thố", pg_1_3 = 1, pg_1_4 = 50, pg_1_5 = 100, pg_1_6 = 5, pg_1_7 = 1500, pg_1_8 = 5949},
				{pg_1_1 = {0,10,5,8}, pg_1_2 = "Tuyệt ảnh", pg_1_3 = 1, pg_1_4 = 60, pg_1_5 = 150, pg_1_6 = 4, pg_1_7 = 1700, pg_1_8 = 5951},
				{pg_1_1 = {0,10,5,9}, pg_1_2 = "Đích Lô", pg_1_3 = 1, pg_1_4 = 70, pg_1_5 = 200, pg_1_6 = 3, pg_1_7 = 1800, pg_1_8 = 5952},
				{pg_1_1 = {0,10,5,10}, pg_1_2 = "Chiếu Dạ Ngọc Sư Tử", pg_1_3 = 1, pg_1_4 = 100, pg_1_5 = 250, pg_1_6 = 2, pg_1_7 = 2000, pg_1_8 = 5948},
				{pg_1_1 = {0,10,8,10}, pg_1_2 = "Phi Vân", pg_1_3 = 1, pg_1_4 = 150, pg_1_5 = 300, pg_1_6 = 1, pg_1_7 = 2500, pg_1_8 = 5947},
				--{pg_1_1 = {0,10,6,10}, pg_1_2 = "Bôn Tiêu", pg_1_3 = 8, pg_1_4 = 7, pg_1_5 = 2, pg_1_6 = 10, pg_1_7 = 200, pg_1_8 = 5946},
				--{pg_1_1 = {0,10,34,10}, pg_1_2 = "Xích Long Câu", pg_1_3 = 12, pg_1_4 = 8, pg_1_5 = 3, pg_1_6 = 10, pg_1_7 = 300, pg_1_8 = 5938},
				--{pg_1_1 = {0,10,35,10}, pg_1_2 = "Siêu Quang", pg_1_3 = 16, pg_1_4 = 10, pg_1_5 = 5, pg_1_6 = 10, pg_1_7 = 400, pg_1_8 = 5937},
	}
	local _pgTbNguyenLieu = { -- Nguyên liệu
		{{6,1,4894}, "Bắc đẩu thuần mã thuật"},
		{{6,1,4891}, "Cỏ tươi"},
		{{6,1,4892}, "Dây thừng"},
	}
	local _pgLuck = { -- Nguyên liệu tăng may mắn
		{{4,238,1}, "Lam thủy tinh"},
		{{4,239,1}, "Tử thủy tinh"},
		{{4,240,1}, "Lục thủy tinh"},
		{{6,1,122}, "Phúc duyên tiểu"},
		{{6,1,123}, "Phúc duyên trung"},
		{{6,1,124}, "Phúc duyên đại"},
	}
	-- pg_2: Thông số ngựa - pg_3: Bắc đầu thuần mã thuật - pg_4: Cỏ tươi - pg_5: Dây thừng 
	-- pg_6: Lam thủy tinh - pg_7: Tử thủy tinh - pg_8: Lục thủy tinh - pg_9: Phúc duyên tiểu - pg_10: Phúc duyên trung - pg_11: Phúc duyên đại - pg_14: Danh sách ItemIdx - pg_20: Lưu thôg số Item
	local pg_2, pg_3, pg_4, pg_5, pg_6, pg_7, pg_8, pg_9, pg_10, pg_11, pg_14, pg_20 = {}, 0, 0, 0, 0, 0, 0, 0, 0, 0, {}, {}
	if pgCount < 4 then
		return Talk(1,"","Vật phẩm cần thiết để nâng cấp chiến mã gồm: <color=yellow>Chiến mã, Bắc đẩu thuần mã thuật, Cỏ tươi, Dây thừng<color>, các nguyên liệu tăng độ may mắn: <color=blue>Phúc duyên, Thủy tinh<color>. Xem ra các hạ vẫn chưa chuẩn bị kỹ!")
	end
	local pg_13
	local pg_1_nG, pg_1_nD, pg_1_nP, pg_1_nL, pg_1_nS
	for pg_12 = 1, pgCount do
		pg_13 = GetGiveItemUnit(pg_12)
		tinsert(pg_14, pg_13)
		pg_1_nG, pg_1_nD, pg_1_nP, pg_1_nL, pg_1_nS = GetItemProp(pg_13);
		tinsert(pg_20, {pg_1_nG, pg_1_nD, pg_1_nP, pg_1_nL, pg_1_nS, 0, GetItemStackCount(pg_13)})
		if pg_1_nG == 0 and pg_1_nD == 10 then
			if GetItemBindState(pg_13) < 0 then
				return Talk(1,"","Chiến mã của các hạ đã bị phong tỏa tiềm năng và phẩmchất, không thể tiến hành thuần hóa, các hạ vui lòng tìm 1 chiến mã không bị khóa mới có thế tiến hành <enter>nâng cấp!")
			end
			tinsert(pg_2, {{pg_1_nG, pg_1_nD, pg_1_nP, pg_1_nL}, GetItemName(pg_13)})
		elseif pg_1_nG == 6 and pg_1_nP == _pgTbNguyenLieu[1][1][3] then
			pg_3 = pg_3 + 1
		elseif pg_1_nG == 6 and pg_1_nP == _pgTbNguyenLieu[2][1][3] then 
			pg_4 = pg_4 + GetItemStackCount(pg_13)
		elseif pg_1_nG == 6 and pg_1_nP == _pgTbNguyenLieu[3][1][3] then 
			pg_5 = pg_5 + GetItemStackCount(pg_13)
		elseif pg_1_nG == 4 and pg_1_nD == 238 then 
			pg_6 = pg_6 + 1
		elseif pg_1_nG == 4 and pg_1_nD == 239 then 
			pg_7 = pg_7 + 1
		elseif pg_1_nG == 4 and pg_1_nD == 240 then 
			pg_8 = pg_8 + 1
		elseif pg_1_nG == 6 and pg_1_nP == 122 then 
			pg_9 = pg_9 + 1
		elseif pg_1_nG == 6 and pg_1_nP == 123 then 
			pg_10 = pg_10 + 1
		elseif pg_1_nG == 6 and pg_1_nP == 124 then 
			pg_11 = pg_11 + 1
		else
			return Talk(1,"","Để nâng cấp tại hạ chỉ cần: <color=yellow>Chiến mã, Bắc đầu thuần mã thuật, Cỏ tươi, Dây thừng<color>, và các vật phẩm tăng may mắn như: <color=blue>Thủy tinh, Phúc duyên<color>, các hạ vui lòng kiểm tra lại nguyên liệu!")
		end
	end
	if not(pg_2[1]) then
		return Talk(1,"","Tại hạ không tìm thấy loại chiến mã mà các hạ cần nâng cấp, vui lòng kiểm tra lại!")
	else
		if pg.False(pg_2[1][2]) then
			return Talk(1,"","Tại hạ chưa một lần nhìn thấy loại chiến mã này, các hạ có chắc nó là chiến mã chứ!")
		end
	end
	if getn(pg_2) > 1 then 
		return Talk(1,"","Tại hạ chỉ có năng lực nâng cấp mỗi lần 1 chiến mã, các hạ vui lòng chọn 1 chiến mã mà mình cần nâng cấp!")
	end
	local pg_15 = 0
	for pg_16 = 1, getn(_pgTbHORSE) do
		if _pgTbHORSE[pg_16].pg_1_1[1] == pg_2[1][1][1] then
			if _pgTbHORSE[pg_16].pg_1_1[2] == pg_2[1][1][2] then
				if _pgTbHORSE[pg_16].pg_1_1[3] == pg_2[1][1][3] then
					if _pgTbHORSE[pg_16].pg_1_1[4] == pg_2[1][1][4] then
						pg_15 = pg_16 + 1
					end
				end
			end
		end
	end
	if pg_15 == 0 then
		if pg_2[1][1][3] ~= 2 or pg_2[1][1][4] < 9 then
			return Talk(1,"","Loại chiến mã cấp thấp nhất và đủ tư chất để đả thông và thuần hóa chỉ có thể là "..pg.C(1, "Túc Sương thần mã cấp 9 trở lên").." còn các loại ngựa khác không đủ tư chất để tiến hành thuần hóa, các hạ hãy đi tìm cho mình 1 Túc Sương thần mã trước!")
		else
			pg_15 = 1
		end
	end
	if pg_15 > getn(_pgTbHORSE) then
		return Talk(1, "","Hiện tại trong quyển "..pg.C(1, "Bắc đẩu thuần mã thuật").." chưa có ghi chép nào về tư chất và tiềm năng của thần mã "..pg.C(4, _pgTbHORSE[getn(_pgTbHORSE)].pg_1_2).." cả, ta e là không giúp được gì cho các hạ rồi!")
	end
	local pg_17 = pg_2[1][2]
	local pg_18 = _pgTbHORSE[pg_15].pg_1_2
	if pg_3 < _pgTbHORSE[pg_15].pg_1_3 then
		return Say("Chiến mã: "..pg.C(1, pg_17).."<enter>Lên Thần mã: "..pg.C(4, pg_18).."<enter>Yêu cầu:<enter>"..pg.C(2, _pgTbHORSE[pg_15].pg_1_3.." Bắc đẩu thuần mã thuật").."<enter>"..pg.C(2, _pgTbHORSE[pg_15].pg_1_4.." Cỏ tươi").."<enter>"..pg.C(2, _pgTbHORSE[pg_15].pg_1_5.." Dây thừng").."<enter>Hình như các hạ chưa chuẩn bị kỹ!", 1,"Ta biết rồi, đợi ta thu thập nguyên liệu!/pg.OnCancel")
	end
	if pg_4 < _pgTbHORSE[pg_15].pg_1_4 then
		return Say("Chiến mã: "..pg.C(1, pg_17).."<enter>Lên Thần mã: "..pg.C(4, pg_18).."<enter>Yêu cầu:<enter>"..pg.C(2, _pgTbHORSE[pg_15].pg_1_3.." Bắc đẩu thuần mã thuật").."<enter>"..pg.C(2, _pgTbHORSE[pg_15].pg_1_4.." Cỏ tươi").."<enter>"..pg.C(2, _pgTbHORSE[pg_15].pg_1_5.." Dây thừng").."<enter>Hình như các hạ chưa chuẩn bị kỹ!", 1,"Ta biết rồi, đợi ta thu thập nguyên liệu!/pg.OnCancel")
	end
	if pg_5 < _pgTbHORSE[pg_15].pg_1_5 then
		return Say("Chiến mã: "..pg.C(1, pg_17).."<enter>Lên Thần mã: "..pg.C(4, pg_18).."<enter>Yêu cầu:<enter>"..pg.C(2, _pgTbHORSE[pg_15].pg_1_3.." Bắc đẩu thuần mã thuật").."<enter>"..pg.C(2, _pgTbHORSE[pg_15].pg_1_4.." Cỏ tươi").."<enter>"..pg.C(2, _pgTbHORSE[pg_15].pg_1_5.." Dây thừng").."<enter>Hình như các hạ chưa chuẩn bị kỹ!", 1,"Ta biết rồi, đợi ta thu thập nguyên liệu!/pg.OnCancel")
	end
	local pg_19 = ""
	if pg_6 > 0 or pg_7 > 0 or pg_8 > 0 then
		pg_19 = pg_19.." + <color=wood>T.Tinh<color>"
	end
	if pg_9 > 0 or pg_10 > 0 or pg_11 > 0 then
		pg_19 = pg_19.." + <color=wood>P.Duyên<color>"
	end
	return CreateNewSayEx("<link=image:\\spr\\Ui3\\ệýễỡì°±á\\ºẽ³ẫèỉéĐ2.spr><link><color>Chiến mã: "..pg.C(1, pg_17).."<enter>Nâng cấp lên thần mã: "..pg.C(4, pg_18).."<enter>Nâng cấp "..pg_18.." thất bại "..GetTask(_pgTbHORSE[pg_15].pg_1_8).." lần. <enter>Tỷ lệ thành công: "..pg.C(2, _pgTbHORSE[pg_15].pg_1_6).."% + "..pg.C(2, GetTask(_pgTbHORSE[pg_15].pg_1_8) ).."% = "..(pg.C(2, _pgTbHORSE[pg_15].pg_1_6 + (GetTask(_pgTbHORSE[pg_15].pg_1_8) ))).."%"..pg_19.."<enter>Hoặc Tích lũy hiện tại: "..pg.C(2, GetTask(5953).."/".._pgTbHORSE[pg_15].pg_1_7).."<enter>Các hạ muốn tiến hành nâng cấp chứ?",
		{
			{"Xác nhận nâng cấp chiến mã", pgHorseUpgradeMain_4, {pg_20, pg_15, (pg_6 + pg_7 + pg_8), {pg_9, pg_10, pg_11}, pg_17, pg_14}},
			{"Đợi ta suy nghĩ lại", pg.OnCancel},
		})
end

local pgHorseUpgradeMain_UPGRADE = function(pg_8, pg_11, pg_12, pg_2, pg_9, pg_14)
	-- pg_8: Tỷ lệ thành công lần nâng cấp cố định - pg_11: Tỷ lệ thành công hệ thống - pg_12: Tb thông số Item - pg_2: Row_pgTbHORSE - pg_9: tên ngựa cần nâg cấp
	local _pgTbHORSE = { -- Ngựa cần nâng cấp
		-- pg_1_1: ngựa - pg_1_2: Name - pg_1_3: bắc đẩu thuần mã thuật - pg_1_4: cỏ tươi - pg_1_5: dây thừng - pg_1_6: tỷ lệ thành công - pg_1_7: tích lũy cần thiết - pg_1_8: Task số lần nâng cấp thất bại
		{pg_1_1 = {0,10,5,6}, pg_1_2 = "Ô Vân Đạp Tuyết", pg_1_3 = 1, pg_1_4 = 30, pg_1_5 = 50, pg_1_6 = 10, pg_1_7 = 800, pg_1_8 = 5950},
				{pg_1_1 = {0,10,5,7}, pg_1_2 = "Xích Thố", pg_1_3 = 1, pg_1_4 = 50, pg_1_5 = 100, pg_1_6 = 5, pg_1_7 = 1500, pg_1_8 = 5949},
				{pg_1_1 = {0,10,5,8}, pg_1_2 = "Tuyệt ảnh", pg_1_3 = 1, pg_1_4 = 60, pg_1_5 = 150, pg_1_6 = 4, pg_1_7 = 1700, pg_1_8 = 5951},
				{pg_1_1 = {0,10,5,9}, pg_1_2 = "Đích Lô", pg_1_3 = 1, pg_1_4 = 70, pg_1_5 = 200, pg_1_6 = 3, pg_1_7 = 1800, pg_1_8 = 5952},
				{pg_1_1 = {0,10,5,10}, pg_1_2 = "Chiếu Dạ Ngọc Sư Tử", pg_1_3 = 1, pg_1_4 = 100, pg_1_5 = 250, pg_1_6 = 2, pg_1_7 = 2000, pg_1_8 = 5948},
				{pg_1_1 = {0,10,8,10}, pg_1_2 = "Phi Vân", pg_1_3 = 1, pg_1_4 = 150, pg_1_5 = 300, pg_1_6 = 1, pg_1_7 = 2500, pg_1_8 = 5947},
				--{pg_1_1 = {0,10,6,10}, pg_1_2 = "Bôn Tiêu", pg_1_3 = 8, pg_1_4 = 7, pg_1_5 = 2, pg_1_6 = 10, pg_1_7 = 200, pg_1_8 = 5946},
				--{pg_1_1 = {0,10,34,10}, pg_1_2 = "Xích Long Câu", pg_1_3 = 12, pg_1_4 = 8, pg_1_5 = 3, pg_1_6 = 10, pg_1_7 = 300, pg_1_8 = 5938},
				--{pg_1_1 = {0,10,35,10}, pg_1_2 = "Siêu Quang", pg_1_3 = 16, pg_1_4 = 10, pg_1_5 = 5, pg_1_6 = 10, pg_1_7 = 400, pg_1_8 = 5937},
	}
	local pg_1_nG, pg_1_nD, pg_1_nP, pg_1_nL, pg_1_nS
	for pg_15 = 1, getn(pg_14) do
		if IsMyItem(pg_14[pg_15]) ~= 1 then
			return Talk(1, "", "Nguyên vật liệu không còn trong người của đại hiệp không thể nâng cấp, xin kiểm tra lại hành trang!")
		end
		pg_1_nG, pg_1_nD, pg_1_nP, pg_1_nL, pg_1_nS = GetItemProp(pg_14[pg_15])
		if pg_1_nG ~= pg_12[pg_15][1] or pg_1_nP ~= pg_12[pg_15][3] then
			return Talk(1, "", "Nguyên vật liệu không còn trong người của đại hiệp không thể nâng cấp, xin kiểm tra lại hành trang!")
		end
	end
	for pg_21 = 1, getn(pg_14) do
		RemoveItemByIndex(pg_14[pg_21])
	end
	if pg_8 >= pg_11 then
		SetTask(_pgTbHORSE[pg_2].pg_1_8, 0)
		SetTask(5953, 0)
		AddItem(_pgTbHORSE[pg_2].pg_1_1[1], _pgTbHORSE[pg_2].pg_1_1[2], _pgTbHORSE[pg_2].pg_1_1[3], _pgTbHORSE[pg_2].pg_1_1[4], random(0,4), 0)
		Msg2Player(pg.C(2, "Nâng cấp thành công chiến mã <color=white>"..pg_9.."<color> lên thần mã <color=orange>".._pgTbHORSE[pg_2].pg_1_2.."<color>, Xin chúc mừng!"))
		Talk(1, "", pg.C(2, "Nâng cấp thành công chiến mã <color=white>"..pg_9.."<color> lên thần mã <color=orange>".._pgTbHORSE[pg_2].pg_1_2.."<color>, Xin chúc mừng!"))
		AddLocalNews("Đại hiệp "..pg.C(1, GetName()).." tại Bán ngựa Dương Châu đã nâng cấp thành công chiến mã "..pg.C(4, pg_9).." lên Thần mã "..pg.C(2, _pgTbHORSE[pg_2].pg_1_2)..", Xin chúc mừng!")
		return Msg2SubWorld("Đại hiệp "..pg.C(1, GetName()).." tại Bán ngựa Dương Châu đã nâng cấp thành công chiến mã "..pg.C(4, pg_9).." lên Thần mã "..pg.C(2, _pgTbHORSE[pg_2].pg_1_2)..", Xin chúc mừng!")
	else
		SetTask(_pgTbHORSE[pg_2].pg_1_8, GetTask(_pgTbHORSE[pg_2].pg_1_8) + 1)
		SetTask(5953, GetTask(5953) + 5)
		pgHorseUpgradeMain_OnCancle(pg_12, 2)
		Msg2Player("Lần nâng cấp <color=white>"..pg_9.."<color> lên thần mã "..pg.C(1, _pgTbHORSE[pg_2].pg_1_2).." này đã thất bại, toàn bộ số nguyên liệu sẽ bị mất, xin các hạ đừng nản chí!")
		return Talk(1,"","Lần nâng cấp <color=white>"..pg_9.."<color> lên thần mã "..pg.C(1, _pgTbHORSE[pg_2].pg_1_2).." này đã thất bại, toàn bộ số nguyên liệu sẽ bị mất, xin các hạ đừng nản chí!")
	end
end

local pgHorseUpgradeMain_ONBREAK = function(pg_1)
	-- pgHorseUpgradeMain_OnCancle(pg_1, 1)
	Msg2Player("Nâng cấp ngựa bị gián đoạn, xin thử lại!")
	return Talk(1,"","Nâng cấp ngựa bị gián đoạn, xin thử lại!")
end

function pgHorseUpgradeMain_4(pg_1, pg_2, pg_3, pg_4, pg_9, pg_14)
	-- pg_1{}: Tb thông số Item - pg_2: Row_pgTbHORSE - pg_3: Tổng thủy tinh - pg_4{Phúc duyên tiểu, trung, đại} - pg_5: Số lần thất bại - pg_6: Tích lũy bản thân - pg_7: Tích lũy cần thiết - pg_9: Tên ngựa cần nâg cấp
	-- pg_8: Tổng tỷ lệ thành công
	local _pgTbHORSE = { -- Ngựa cần nâng cấp
		-- pg_1_1: ngựa - pg_1_2: Name - pg_1_3: bắc đẩu thuần mã thuật - pg_1_4: cỏ tươi - pg_1_5: dây thừng - pg_1_6: tỷ lệ thành công - pg_1_7: tích lũy cần thiết - pg_1_8: Task số lần nâng cấp thất bại
		{pg_1_1 = {0,10,5,6}, pg_1_2 = "Ô Vân Đạp Tuyết", pg_1_3 = 1, pg_1_4 = 30, pg_1_5 = 50, pg_1_6 = 10, pg_1_7 = 800, pg_1_8 = 5950},
				{pg_1_1 = {0,10,5,7}, pg_1_2 = "Xích Thố", pg_1_3 = 1, pg_1_4 = 50, pg_1_5 = 100, pg_1_6 = 5, pg_1_7 = 1500, pg_1_8 = 5949},
				{pg_1_1 = {0,10,5,8}, pg_1_2 = "Tuyệt ảnh", pg_1_3 = 1, pg_1_4 = 60, pg_1_5 = 150, pg_1_6 = 4, pg_1_7 = 1700, pg_1_8 = 5951},
				{pg_1_1 = {0,10,5,9}, pg_1_2 = "Đích Lô", pg_1_3 = 1, pg_1_4 = 70, pg_1_5 = 200, pg_1_6 = 3, pg_1_7 = 1800, pg_1_8 = 5952},
				{pg_1_1 = {0,10,5,10}, pg_1_2 = "Chiếu Dạ Ngọc Sư Tử", pg_1_3 = 1, pg_1_4 = 100, pg_1_5 = 250, pg_1_6 = 2, pg_1_7 = 2000, pg_1_8 = 5948},
				{pg_1_1 = {0,10,8,10}, pg_1_2 = "Phi Vân", pg_1_3 = 1, pg_1_4 = 150, pg_1_5 = 300, pg_1_6 = 1, pg_1_7 = 2500, pg_1_8 = 5947},
				--{pg_1_1 = {0,10,6,10}, pg_1_2 = "Bôn Tiêu", pg_1_3 = 8, pg_1_4 = 7, pg_1_5 = 2, pg_1_6 = 10, pg_1_7 = 200, pg_1_8 = 5946},
				--{pg_1_1 = {0,10,34,10}, pg_1_2 = "Xích Long Câu", pg_1_3 = 12, pg_1_4 = 8, pg_1_5 = 3, pg_1_6 = 10, pg_1_7 = 300, pg_1_8 = 5938},
				--{pg_1_1 = {0,10,35,10}, pg_1_2 = "Siêu Quang", pg_1_3 = 16, pg_1_4 = 10, pg_1_5 = 5, pg_1_6 = 10, pg_1_7 = 400, pg_1_8 = 5937},
	}
	local pg_5, pg_6, pg_7, pg_8 = GetTask(_pgTbHORSE[pg_2].pg_1_8), GetTask(5953), _pgTbHORSE[pg_2].pg_1_7, (_pgTbHORSE[pg_2].pg_1_6 + (GetTask(_pgTbHORSE[pg_2].pg_1_8) ))
	local pg_11 = floor((random(0,100) + random(0,100)) / 2)
	if pg_6 >= pg_7 then
		pg_8 = 100
	else
		pg_8 = pg_8 + floor(pg_3/3) + floor((pg_4[1] + pg_4[2] + pg_4[3])/5)
	end
	tbProgressBar:OpenByConfig(10, %pgHorseUpgradeMain_UPGRADE, {pg_8, pg_11, pg_1, pg_2, pg_9, pg_14}, %pgHorseUpgradeMain_ONBREAK, {pg_1})
end

function pgHorseUpgradeMain_OnCancle(pg_1, pg_2)
	if pg_2 == 1 then
		for pg_3 = 1, getn(pg_1) do
			for pg_5 = 1, pg_1[pg_3][7] do
				AddItem(unpack(pg_1[pg_3]))
			end
		end
		return
	elseif pg_2 == 2 then
		for pg_4 = 1, getn(pg_1) do
			if pg_1[pg_4][1] == 0 and pg_1[pg_4][2] == 10 then
				return AddItem(unpack(pg_1[pg_4]))
			end
		end
	end
end

























