function vm_BirthPlan()
	Say("<#> Chào mừng 'Võ Lâm Truyền Kỳ' tròn một tuổi, từ 11/6/2006 đến 18/6 các hiệp khách luyện công sẽ nhận được nhiều quà thưởng thú vị! Hãy nhanh chân lên!", 3,
	"<#> Làm bánh sinh nhật./vm_birth_wantcake1",
	"<#> Làm bánh sinh nhật thượng hạn./vm_birth_wantcake2",
	"<#> Ta chỉ đến chơi thôi!/OnCancel")
end

function vm_birth_wantcake1()
	Say("<#> Làm bánh sinh nhật cần <color=yellow>5 bột tinh và 5 đường tinh<color>. Làm ngay chứ?", 2,
	"<#> Đúng! Xin sư phụ trổ tài!/vm_birth_makecake1",
	"<#> Lát nữa sẽ quay lại!/OnCancel")
end

function vm_birth_makecake1()
	local nCount_flour = CalcEquiproomItemCount(4, 976, 1, 1)
	local nCount_sugar = CalcEquiproomItemCount(4, 977, 1, 1)
	if (nCount_flour >= 5 and nCount_sugar >= 5 and ConsumeEquiproomItem(5, 4, 976, 1, -1) == 1 and ConsumeEquiproomItem(5, 4, 977, 1, -1) == 1) then
		AddItem(6,1,1100,1,1,1)--生日蛋糕
		Say("<#> Bánh sinh nhật đã làm xong! Hãy mang đi chung vui với mọi người!", 0)
		WriteLog(GetLocalDate("%Y%m%d").."\t sinh nhật Võ lâm Truyền Kỳ \t"..GetName().."\t"..GetAccount().."\t Làm bánh sinh nhật.")
	else
		Say("<#> Làm bánh sinh nhật cần <color=yellow>5 bột tinh và 5 đường tinh<color>, có đủ nguyên liệu lại đến nhé!", 0)
	end
end

function vm_birth_wantcake2()
	Say("<#> Làm bánh sinh nhật thượng hạn cần <color=yellow>5 bột tinh, 5 đường tinh, 2 sữa tươi và 2 trứng gà<color>. Làm ngay chứ?", 2,
	"<#> Đúng! Xin sư phụ trổ tài!/vm_birth_makecake2",
	"<#> Lát nữa sẽ quay lại!/OnCancel")
end

function vm_birth_makecake2()
	local nCount_flour = CalcEquiproomItemCount(4, 976, 1, 1)
	local nCount_sugar = CalcEquiproomItemCount(4, 977, 1, 1)
	local nCount_egg = CalcEquiproomItemCount(4, 978, 1, 1)
	local nCount_milk = CalcEquiproomItemCount(4, 975, 1, 1)
	if (nCount_flour >= 5 and nCount_sugar >= 5 and nCount_egg >= 2 and nCount_milk >= 2) then
		ConsumeEquiproomItem(2, 4, 978, 1, -1)
		ConsumeEquiproomItem(2, 4, 975, 1, -1)
		ConsumeEquiproomItem(5, 4, 976, 1, -1)
		ConsumeEquiproomItem(5, 4, 977, 1, -1)
		AddItem(6,1,1101,1,1,1)--高级蛋糕
		Say("<#> Bánh sinh nhật đã làm xong! Hãy mang đi chung vui với mọi người!", 0)
		WriteLog(GetLocalDate("%Y%m%d").."\t sinh nhật Võ lâm Truyền Kỳ \t"..GetName().."\t"..GetAccount().."\t Làm bánh sinh nhật thượng hạn")
	else
		Say("<#> Làm bánh sinh nhật thượng hạn cần <color=yellow>5 bột tinh, 5 đường tinh, 2 sữa tươi và 2 trứng gà<color>, có đủ nguyên liệu lại đến nhé!", 0)
	end
end