tab_dw_material = 
{
	head = {"Long Đầu", {6,1,428},},
	tail = {"Đuôi Rồng",{6,1,431}},
	body = {"Thân Rồng",{6,1,429}},
	bone = {"Xương Rồng",{6,1,430}},
	oar = 	{"Mái chèo",{6,1,432}},
	helm = {"Bánh lái", {6,1,433}},
	drum = {"Trống",{6,1,434}},
	smallboat = { "Thuyền Rồng nhỏ ", {6,1,422}, {{"head",1},{ "tail", 1}, {"body",1}, {"bone",1}, {"oar",4}, {"helm",1}, {"drum",1}}  , 100 , "Tạo Thuyền rồng nhỏ cần 1 đầu rồng, 1 đuôi rồng, 1thân rồng, 4 mái chèo, 1 bánh lái và 1 trống." , "dw_convert_sb" },
	boat = {"Thuyền Rồng truyền thống", {6,1,423}, { {"smallboat",1}, {"oar",4}}   ,50 ,   "Tạo Thuyền rồng truyền thống cần 1 Thuyền rồng nhỏ và 4 mái chèo", "dw_convert_nb" },
	horseboat = { "Thuyền Rồng đầu ngựa", {6,1,424}, {{"smallboat",1}, {"boat",1}, {"head", 1}   }       , 40 ,"Tạo Mã đầu thuyền rồng cần 1 Thuyền rồng nhỏ, 1 Thuyền rồng truyền thống và 1 đầu rồng" , "dw_convert_hb"  },
	birdboat = {"Thuyền Rồng đầu Phụng", {6,1,425}, {{"horseboat",1}, {"boat",1} , {"head",1} }, 30       ,  "Tạo Thuyền rồng đầu phụng cần 1 Thuyền rồng đầu ngựa,  1 Thuyền rồng truyền thống và 1 đầu rồng"  , "dw_convert_bb"     },
	beastboat = {"Thuyền rồng hình thú ", {6,1,426}, {{"birdboat",1}, {"horseboat",1}, {"head",1} }, 20    ,"Tạo Thuyền rồng hình thú cần 1 Thuyền rồng đầu phụng, 1 Thuyền rồng đầu ngựa và 1 đầu rồng"  ,"dw_convert_stb"   },
	hugeboat = {"Thuyền Rồng to", {6,1,427}, { {"beastboat",1}, {"birdboat",1}, {"horseboat",1}  } ,20  ,"Tạo Thuyền rồng loại lớn cần 1 Thuyền rồng hình thú, 1 Thuyền rồng đầu phụng và 1Mã đầu thuyền rồng"  ,"dw_convert_hgb"            },
}

function printinfo(something)
	print("phải chế tạo"..tab_dw_material[something][1]..":")
	for i = 1, getn(tab_dw_material[something][3]) do 
		print(tab_dw_material[something][3][i][2].."cái"..tab_dw_material[tab_dw_material[something][3][i][1]][1])
	end
	print("Tỷ lệ ghép là "..tab_dw_material[something][4])

end

function duanwu_convert()
	Say("Chế tạo các loại thuyền rồng chỉ cần <color=red>10000 lượng<color>, nếu thất bại toàn bộ sẽ mất đi! Ngươi xác định chế tạo chứ?", 7,"Thuyền Rồng nhỏ /#dw_convert_first('smallboat')","Thuyền Rồng truyền thống/#dw_convert_first('boat')","Thuyền Rồng đầu ngựa/#dw_convert_first('horseboat')","Thuyền Rồng đầu Phụng/#dw_convert_first('birdboat')", "Thuyền Rồng đầu thú /#dw_convert_first('beastboat')","Thuyền Rồng to/#dw_convert_first('hugeboat')","Không cần!/OnCancel")
end

function dw_convert_first(item)
	if (GetCash() < 10000) then
		Say(" Chế tạo các loại thuyền rồng chỉ cần <color=red>10000 lượng<color>, Tiền của bạn không đủ.",0)
		return
	end
	GiveItemUI("Ghép thuyền Rồng",tab_dw_material[item][5], tab_dw_material[item][6])
end

function dw_convert(itemname , count)
	if(count == 0) then
		Talk(1,"","<#> Lễ quan cười híp mắt: 'có gì đưa ta không? '","Bạn gãi gãi đầu: 'Thôi chết! Ta quên mất rồi! '")
		return nil
	end
	local tab = {}
	local reqcount = 0
	for i = 1, getn(tab_dw_material[itemname][3]) do 
		tab[i] = {}
		tab[i][1] = tab_dw_material[itemname][3][i][1]
		tab[i][2] = tab_dw_material[itemname][3][i][2]
		reqcount = reqcount + tab[i][2]
	end
	
	if (reqcount ~= count) then
		Say(" Số lượng vật liệu cần thiết cho món đồ bạn cần ghép không phù hợp với số lượng thực tế, có phải bạn làm sai không?", 2, "ồ! Để ta ghép lại/duanwu_convert", "Xin lỗi! Ta làm sai rồi! Ta xem lại chút nhé!/OnCancel")
		return
	end
	
	for i = 1, count do 
		local itemIdx = GetGiveItemUnit( i )
		local g,d,p = GetItemProp(itemIdx)
		
		local bValid = 0
		for j = 1, getn(tab) do 
			if (tab_dw_material[tab[j][1]][2][1] == g and tab_dw_material[tab[j][1]][2][2] == d and tab_dw_material[tab[j][1]][2][3] == p) then
				bValid = 1
				tab[j][2] = tab[j][2] - 1
				if (tab[j][2] < 0) then
					Say(" Vật liệu bạn dặt vào không đúng, hãy kiểm tra lại!",0)
					return
				end
				break
			end
		end
		if (bValid == 0) then
			Say(" Vật liệu bạn dặt vào không đúng, hãy kiểm tra lại!", 0)
			return
		end
	end
	
	if (Pay(10000) == 0) then
		Say(" Chế tạo các loại thuyền rồng chỉ cần <color=red>10000 lượng<color>, Tiền của bạn không đủ.",0)
		return
	end
	for i=1,count do
		RemoveItemByIndex(GetGiveItemUnit(i))
	end
	
	ran = random(1,100)
	if (ran <= tab_dw_material[itemname][4]) then
		AddItem(tab_dw_material[itemname][2][1], tab_dw_material[itemname][2][2], tab_dw_material[itemname][2][3],1,1,1 )
		WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]: tạo thành 1"..tab_dw_material[itemname][1]);
		Say(" Chúc mừng bạn, "..tab_dw_material[itemname][1].." đã chế tạo thành công!",0)
	else
		Say(" Rất xin lỗi! Lão phu còn chưa thuần thục công nghệ chế tạo, tạo thất bại rồi!",0)
	end
end

--------------------------------------------------------------------------------------------------
function dw_convert_sb(count)
	dw_convert("smallboat", count)
end

function dw_convert_nb(count)
	dw_convert("boat", count)
end

function dw_convert_hb(count)
	dw_convert("horseboat", count)
end

function dw_convert_bb(count)
	dw_convert("birdboat", count)
end

function dw_convert_stb(count)
	dw_convert("beastboat", count)
end

function dw_convert_hgb(count)
	dw_convert("hugeboat", count)
end