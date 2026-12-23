function givemedicine()
	Say("Ha! Ha! Ha! Không uổng công ta đã dạy dỗ ngươi! Để xem ngươi mời ta uống rượu gì nào!",5, "Dâng Tiên Linh Tửu/givegod", "Dâng Hổ Cốt tửu/givetiger", "Dâng Lộc Nhung tửu/giveantler", "Dâng Nhân Sâm tửu/givepanax", "Sư phụ! Mùi vị thế nào?/no");
end

function givegod()
	if(GetItemCountEx(947) >= 1) then
		local i = random(1,3)
		if(i > 1) then
			DelItemEx(947);	
			AddItem(6,1,73,1,0,0);
			Say("Hảo tửu! Hảo tửu! Bách Quả Lộ này tặng cho ngươi! Cảm ơn ngươi đã tặng ta hảo tửu! Ha! Ha! Ha!",0);
			Msg2Player("Nhận được 1 Bách Quả Lộ ");
			WriteLog(date("%H%M%S")..": Tài khoản"..GetAccount()..", nhân vật"..GetName().."ÊơểÚẵèấƯẵÚằợả¯àÃàẵ1áử°ÙạỷÂảĂÊ");				
		else
			DelItemEx(947);
			Say("Bình rược này hình như cất chưa đủ lâu. Có lẽ ta phải đem về chôn thêm 1 năm nữa mới phát huy được dược tính",0);
		end
	else
		Say("Tiên Linh tửu đâu? Tiên Linh tửu đâu? Đừng nói là ngươi đã lén uống hết rồi nhé!", 0);
	end
end

function givetiger()
	if(GetItemCountEx(948) >= 1) then
		local i = random(1,12)
		if(i > 7) then
			DelItemEx(948);	
			AddItem(6,1,72,1,0,0);
			Say("Hảo tửu! Hảo tửu! Tiên Sơn Bảo Lộ này tặng cho ngươi! Cảm ơn ngươi đã tặng ta hảo tửu! Ha! Ha! Ha!",0);
			Msg2Player("Nhận được 1 Tiên Sơn Bảo Lộ ");
			WriteLog(date("%H%M%S")..": Tài khoản"..GetAccount()..", nhân vật"..GetName().."ÊơểÚẵèấƯẵÚằợả¯àÃàẵ1áửèỡẫẵểủÂảĂÊ");			
		else
			DelItemEx(948);
			Say("Bình rược này hình như cất chưa đủ lâu. Có lẽ ta phải đem về chôn thêm 1 năm nữa mới phát huy được dược tính",0);
		end	
	else
		Say("Hổ Cốt tửu đâu? Hổ Cốt tửu đâu? Đừng nói là ngươi đã lén uống hết rồi nhé!", 0);
	end
end

function giveantler()
	if(GetItemCountEx(949) >= 1) then
		local i = random(1,4)
		if(i > 1) then
			DelItemEx(949);	
			AddItem(6,1,125,1,0,0);
			Say("Hảo tửu! Hảo tửu! Quế hoa tửu này tặng cho ngươi! Cảm ơn ngươi đã tặng ta hảo tửu! Ha! Ha! Ha!",0);
			Msg2Player("Nhận được 1 bình Quế Hoa tửu");
			WriteLog(date("%H%M%S")..": Tài khoản"..GetAccount()..", nhân vật"..GetName().."ÊơểÚẵèấƯẵÚằợả¯àÃàẵ1ặ¿ạðằăắặĂÊ");			
		else
			DelItemEx(949);
			Say("Bình rược này hình như cất chưa đủ lâu. Có lẽ ta phải đem về chôn thêm 1 năm nữa mới phát huy được dược tính",0);
		end		
	else
		Say("Lộc Nhung tửu đâu? Lộc Nhung tửu đâu? Đừng nói là ngươi đã lén uống hết rồi nhé!", 0);
	end
end

function givepanax()
	if(GetItemCountEx(950) >= 1) then
		local i = random(1,5)
		if(i > 1) then
			DelItemEx(950);	
			AddItem(6,1,71,1,0,0);
			Say("Hảo tửu! Hảo tửu! Tiên Thảo Lộ này tặng cho ngươi! Cảm ơn ngươi đã tặng ta hảo tửu! Ha! Ha! Ha!",0);
			Msg2Player("Nhận được 1 Tiên Thảo Lộ ");
			WriteLog(date("%H%M%S")..": Tài khoản"..GetAccount()..", nhân vật"..GetName().."ÊơểÚẵèấƯẵÚằợả¯àÃàẵ1ặ¿ẽẫ²íÂảĂÊ");			
		else
			DelItemEx(950);
			Say("Bình rược này hình như cất chưa đủ lâu. Có lẽ ta phải đem về chôn thêm 1 năm nữa mới phát huy được dược tính",0);
		end	
	else
		Say("Nhân Sâm tửu đâu? Nhân Sâm tửu đâu? Đừng nói là ngươi đã lén uống hết rồi nhé!", 0);
	end
end
