function brew()
	Say("Kinh nghiệm điều chế dược tửu của bổn tiệm xa gần đều biết tiếng. Khách quan muốn điều chế loại dược tửu gì?", 6, "Tiên Linh tửu/god", "Hổ Cốt Tửu/tiger", "Lộc Nhung tửu/antler", "Nhân Sâm tửu/panax", "Ta muốn biết cách thức điều chế dược tửu!/aboutbrewing", "Ta phải đi tìm thêm dược liệu/no");
end

function god()
	Say("Tiên Linh tửu cần có 3 Linh Chi thảo. Khách quan đã có đủ dược liệu chưa?",2, "Đủ rồi! Sư phụ hãy chứng minh kinh nghiệm gia truyền của mình đi!/godyes", "Ta phải đi tìm thêm dược liệu/no");
end

function tiger()
	Say("Hổ Cốt tửu cần có 1 Linh Chi thảo và 3 Hổ cốt. Khách quan đã có đủ dược liệu chưa?",2, "Đủ rồi! Sư phụ hãy chứng minh kinh nghiệm gia truyền của mình đi!/tigeryes", "Ta phải đi tìm thêm dược liệu/no");
end

function antler()
	Say("Lộc Nhung tửu cần có 1 Linh Chi thảo và 3 Lộc Nhung. Khách quan đã có đủ dược liệu chưa?",2, "Đủ rồi! Sư phụ hãy chứng minh kinh nghiệm gia truyền của mình đi!/antleryes", "Ta phải đi tìm thêm dược liệu/no");
end

function panax()
	Say("Nhân Sâm tửu cần có 1 Linh Chi thảo và 3 Nhân Sâm. Khách quan đã có đủ dược liệu chưa?",2, "Đủ rồi! Sư phụ hãy chứng minh kinh nghiệm gia truyền của mình đi!/panaxyes", "Ta phải đi tìm thêm dược liệu/no");
end

function godyes()
	if(GetItemCountEx(943) >= 3) then
		local i = random(1,4);
		if(i > 1) then
			for j=1, 3 do 
				DelItemEx(943);			
			end
			AddEventItem(947);
			Say("Linh Chi thảo thượng hạng cộng với kinh nghiệm gia truyền của ta, Tiên Linh tửu này không ai có thể chê được!",0);
			Msg2Player("Nhận được 1 bình Tiên Linh tửu");
			WriteLog(date("%H%M%S")..": Tài khoản"..GetAccount()..", nhân vật"..GetName().."ÊơÄðệặ³ửÁậ1ặ¿ẽẫÁộắặĂÊ");
		else
			DelItemEx(943);
			Say("Có 1 Linh chi chưa đủ tuổi, phối dược sẽ kém chất lượng. Khách quan hãy chịu khó đi tìm cái khác đi! Ta ở đây chờ!",0);
		end
	else
		Say("Khách quan vẫn chưa đủ dược liệu! Thứ lỗi ta không giúp được!",0);
	end
end

function tigeryes()
	if(GetItemCountEx(943) >= 1 and GetItemCountEx(944) >= 3) then
		local i = random(1, 5);
		if(i > 2) then
			for j=1, 3 do 
				DelItemEx(944);			
			end
			DelItemEx(943);	
			AddEventItem(948);
			Say("Linh Chi thảo và Hổ cốt thượng hạng cộng với kinh nghiệm gia truyền của ta, Hổ Cốt tửu này không ai có thể chê được!",0);
			Msg2Player("Nhận được 1 bình Hổ Cốt tửu");
			WriteLog(date("%H%M%S")..": Tài khoản"..GetAccount()..", nhân vật"..GetName().."ÊơÄðệặ³ửÁậ1ặ¿ằÂạầắặĂÊ");	
		else
			local k = random(1, 4);
			if(k > 3) then
				DelItemEx(943);
				Say("Có 1 Linh chi chưa đủ tuổi, phối dược sẽ kém chất lượng. Khách quan hãy chịu khó đi tìm cái khác đi! Ta ở đây chờ!",0);		
			else
				DelItemEx(944);
				Say("Hổ cốt này chưa đủ tuổi, phối dược sẽ kém chất lượng. Khách quan hãy chịu khó đi tìm cái khác đi! Ta ở đây chờ!",0);
			end		
		end					
	else
		Say("Khách quan vẫn chưa đủ dược liệu! Thứ lỗi ta không giúp được!",0);
	end
end

function antleryes()
	if(GetItemCountEx(943) >= 1 and GetItemCountEx(945) >= 3) then
		local i = random(1, 2);
		if(i == 1) then
			for j=1, 3 do 
				DelItemEx(945);			
			end
			DelItemEx(943);	
			AddEventItem(949);
			Say("Linh Chi thảo và Lộc Nhung thượng hạng cộng với kinh nghiệm gia truyền của ta, Lộc Nhung tửu này không ai có thể chê được!",0);
			Msg2Player("Nhận được 1 bình Lộc Nhung tửu");	
			WriteLog(date("%H%M%S")..": Tài khoản"..GetAccount()..", nhân vật"..GetName().."ÊơÄðệặ³ửÁậ1ặ¿ÂạẩìắặĂÊ");	
		else
			local k = random(1, 4);
			if(k > 3) then
				DelItemEx(943);
				Say("Có 1 Linh chi chưa đủ tuổi, phối dược sẽ kém chất lượng. Khách quan hãy chịu khó đi tìm cái khác đi! Ta ở đây chờ!",0);		
			else
				DelItemEx(945);
				Say("Có 1 Lộc Nhung chưa đủ tuổi, phối dược sẽ kém chất lượng. Khách quan hãy chịu khó đi tìm cái khác đi! Ta ở đây chờ!",0);
			end		
		end			
	else
		Say("Khách quan vẫn chưa đủ dược liệu! Thứ lỗi ta không giúp được!",0);
	end
end

function panaxyes()
	if(GetItemCountEx(943) >= 1 and GetItemCountEx(946) >= 3) then
		local i = random(1, 4);
		if(i > 1) then
			for j=1, 3 do 
				DelItemEx(946);			
			end
			DelItemEx(943);	
			AddEventItem(950);
			Say("Linh Chi thảo và Nhân sâm thượng hạng cộng với kinh nghiệm gia truyền của ta, Nhân Sâm tửu này không ai có thể chê được!",0);
			Msg2Player("Nhận được 1 bình Nhân Sâm tửu");
			WriteLog(date("%H%M%S")..": Tài khoản"..GetAccount()..", nhân vật"..GetName().."ÊơÄðệặ³ửÁậ1ặ¿ẩậ²ẻắặĂÊ");	
		else
			local k = random(1, 4);
			if(k > 3) then
				DelItemEx(943);
				Say("Có 1 Linh chi chưa đủ tuổi, phối dược sẽ kém chất lượng. Khách quan hãy chịu khó đi tìm cái khác đi! Ta ở đây chờ!",0);		
			else
				DelItemEx(946);
				Say("Có 1 Lộc Nhung chưa đủ tuổi, phối dược sẽ kém chất lượng. Khách quan hãy chịu khó đi tìm cái khác đi! Ta ở đây chờ!",0);
			end			
		end
	else
		Say("Khách quan vẫn chưa đủ dược liệu! Thứ lỗi ta không giúp được!",0);
	end
end

function aboutbrewing()
	Say("Bổn tiệm chỉ cất Dược tửu khi đã có đủ các dược liệu thượng thừa. <enter>Tiên Linh tửu cần có 3 Linh Chi thảo.<enter>Hổ Cốt tửu cần có 1 Linh Chi thảo và 3 Hổ cốt.<enter>Lộc Nhung tửu cần có 1 Linh Chi thảo và 3 Lộc Nhung.<enter>Nhân Sâm tửu cần có 1 Linh Chi thảo và 3 Nhân Sâm.",0);
end