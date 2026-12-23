

ItemType	=	{{"Y phục","Nhẫn","Dây chuyền","Giày","Thắt lưng","Nón","Thủ Trạc","Ngọc Bội"},{1,2,1,1,1,1,1,1}}

function hello()

	Say("Biến! Biến! Biến! Muốn có cặp mắt của chim ưng, đôi tai của loài sói, sức mạnh của loài gấu, muốn làm vua của loài vật? ở đây ta sẽ cho ngươi ước mơ thành hiện thật.",3,"Có thần kỳ vậy không? Để ta thử xem/exchange_mask", "Hay thật đó! Nói ra xem thử đi!/about","Đừng xạo nữa, ta không tin đâu!/no")

end

function exchange_mask()

	GiveItemUI( "Kỳ Trân bảo vật", "Ngươi phải chuẩn bị ngoài vũ khí là 9 bộ <color=blue>trang bị màu xanh <color> và <color=blue>20 vạn <color>ngân lượng, thì có cơ hội nhận được một Mặt nạ thần kỳ. Xin chú ý, khi đổi Mặt nạ có thành công hay không thì trang bị và ngân lượng cũng sẽ biến mất!", "exchange_mask_Confirm", "onCancel" );
	
end

function exchange_mask_Confirm( nCount )

	isItemType = {0,0,0,0,0,0,0,0}
	if ( nCount ~= 9 ) then
		Say("Xin hãy kiểm tra lại, trang bị ngươi đưa ta không phù hợp với yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit( i )
			ItemGenre, DetailType, ParticularType, Level, nSeries, Luck = GetItemProp(nItemIndex)
			magictype , p1, p2, p3 = GetItemMagicAttrib(nItemIndex, 1)
			if ( ItemGenre ~= 0 ) then
				Say("Xin hãy kiểm tra lại, trang bị ngươi đưa ta không phù hợp với yêu cầu!",0)
				return 0
			elseif ( DetailType == 0 ) then
				Say("Bôn ba giang hồ không phải chuyện dễ đâu, thiếu hiệp hãy giữ lấy vũ khí để phòng thân đi",0)
				return 0
			elseif ( DetailType == 10 ) then
				Say("Đi đường mệt mỏi thế này, tráng sĩ cần con ngựa này hơn ta đó!",0)
				return 0
			elseif ( DetailType == 11 ) then
				Say("ở đây ta nhiều Mặt nạ lắm, để bạn tự lấy vậy!",0)
				return 0
			elseif ( DetailType > 11 ) then
				Say("Xin hãy kiểm tra lại, trang bị ngươi đưa ta không phù hợp với yêu cầu!",0)
				return 0
			else
				if ( magictype == 0 ) then
					Say("Với kinh nghiệm buôn bán lâu năm của Ta muốn đem trang bị màu trắng qua mặt ta àh, không dễ đâu!",0)
					return 0
				else
					isItemType[DetailType - 1] = isItemType[DetailType - 1] + 1
				end
			end
		end
	end
	if ( (ItemType[2][1] == isItemType[1]) and (ItemType[2][2] == isItemType[2]) and (ItemType[2][3] == isItemType[3]) and (ItemType[2][4] == isItemType[4]) and (ItemType[2][5] == isItemType[5]) and (ItemType[2][6] == isItemType[6]) and (ItemType[2][7] == isItemType[7]) and (ItemType[2][8] == isItemType[8]) ) then
		onPay = 200000
		if ( GetCash() < onPay ) then
			Say("Mặt nạ của ta không giống như các thứ khác đâu, 20 vạn lượng là rẽ rồi đấy, có tiền rồi hãy đến tìm ta đi!",1,"Được! Để ta về lấy tiền, nhớ để lại cho ta một cái đấy!")
			return 0
		end
		for i = 1, nCount do
		
			nItemIndex = GetGiveItemUnit( i )
			k = RemoveItemByIndex( nItemIndex )
			if ( k ~= 1 ) then
				Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
				return 0
			end
			
		end
		Pay( onPay )
		iGive = random (1,400000)
		if ( iGive < 10000 ) then
			AddItem(0,11,23,0,0,0,0)     --东北虎
			Say("Tốt lắm! Xin lấy Mặt nạ này!",0)
			
		elseif ( iGive < 20000 ) then
			AddItem(0,11,31,0,0,0,0)     --雪狼
			Say("Tốt lắm! Xin lấy Mặt nạ này!",0)
		elseif ( iGive < 40000 ) then
			AddItem(0,11,38,0,0,0,0)     --棕熊
			Say("Tốt lắm! Xin lấy Mặt nạ này!",0)
		elseif ( iGive < 50000 ) then
			AddItem(0,11,61,0,0,0,0)     --金丝猴
			Say("Tốt lắm! Xin lấy Mặt nạ này!",0)
		elseif ( iGive < 60000 ) then
			AddItem(0,11,63,0,0,0,0)     --雪怪
			Say("Tốt lắm! Xin lấy Mặt nạ này!",0)
		elseif ( iGive < 70000 ) then
			AddItem(0,11,65,0,0,0,0)     --梅花鹿
			Say("Tốt lắm! Xin lấy Mặt nạ này!",0)
		elseif ( iGive < 80000 ) then
			AddItem(0,11,66,0,0,0,0)     --白猪
			Say("Tốt lắm! Xin lấy Mặt nạ này!",0)
		else
			Say("Giờ này tới phiền ta, xem như ngươi đã uổng công rồi!",1,"Xem như ta không may vậy! Để tâm trạng ta tốt hơn rồi mới đến tìm ngươi!/no")

		end
	else
		Talk(1,"","Xin hãy kiểm tra lại, trang bị ngươi đưa ta không phù hợp với yêu cầu!")
	end
	
end

function about()

	Say("Ngươi phải chuẩn bị ngoài vũ khí là 9 bộ <color=blue>trang bị màu xanh <color> và <color=blue>20 vạn <color>ngân lượng, thì có cơ hội nhận được một Mặt nạ thần kỳ. Xin chú ý, khi đổi Mặt nạ có thành công hay không thì trang bị và ngân lượng cũng sẽ biến mất!",1,"Oh! Ta hiểu rồi, cám ơn!/no")
end


function no()

end
