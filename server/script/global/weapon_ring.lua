--用给予界面实现，用五件武器，包含金、木、水、火、土五行各一件，可换取一个垃圾戒指
--designed by yangqi
--written by renbin

function weapon_ring()

	Say("Gần đây nhẫn quý trên giang hồ hiếm, ta nhân cơ hội đi học phương pháp làm nhẫn, chỉ cần ngươi chuẩn bị một bộ vụ khí có đủ 5 thuộc tính ngũ hành và 10 vạn lượng, ta sẽ giúp đổi một nhẫn thuộc tính màu xanh, ngươi muốn đổi không?",3,"Được, ta đang cần một chiếc nhẫn đây!/exchange_weapon","Để ta tìm hiểu cái đã!/weapon_help","Thôi bỏ đi, ta có nhẫn rồi!/no")

end

function exchange_weapon()

	GiveItemUI( "Vũ khí ngũ hành đổi nhẫn", "Bạn cần chuẩn bị vũ khí ngũ hành phân biệt có Kim, Mộc, Thủy, Hỏa, Thổ, chỉ cần <color=blue>đầy đủ ngũ hành<color>, đồng thời phải có<color=blue> thuộc tính màu xanh<color>, thì có thể đổi được một chiếc nhẫn.<color=blue> Đẳng cấp vũ khí và chủng loại không có hạn chế, mỗi lần như vậy chỉ tốn 10 vạn lượng, xác suất 100%.<color>", "weapon_ring_Confirm", "onCancel" );
	
end

function weapon_ring_Confirm( nCount )

	onSeries = {1,1,1,1,1}
	if ( nCount ~= 5 ) then						--are there 5 weapons
		Say("Xin kiểm tra kỹ, vũ khí bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit( i )		--get itemindex
			ItemGenre, DetailType, ParticularType, Level, nSeries, Luck = GetItemProp(nItemIndex)
			magictype , p1, p2, p3 = GetItemMagicAttrib(nItemIndex, 1)	--get magic attrib
--			Msg2Player("nSeries = "..nSeries)
--			Msg2Player("magictype = "..magictype)
			if ( ItemGenre ~= 0 ) then
				Say("Xin kiểm tra kỹ, vũ khí bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
			elseif ( DetailType ~= 0 and DetailType ~= 1) then					--is it weapon
				Say("Xin kiểm tra kỹ, vũ khí bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
			elseif ( magictype == 0 ) then
				Say("Với kinh nghiệm buôn bán lâu năm của Ta muốn đem trang bị màu trắng qua mặt ta àh, không dễ đâu!",0)
				return 0
			elseif ( nSeries < 0 and nSeries > 4 ) then			--exception
				Say("Trang bị của ngươi lạ quá đi! Trả lại cho ngươi!",0)
				return 0
			elseif ( onSeries[nSeries + 1] == 0 ) then				--五行属性是否齐全
				Say("Xin kiểm tra kỹ, vũ khí ngươi đưa ta không đủ thuộc tính ngũ hành!",0)
				return 0
			else
				onSeries[nSeries + 1] = 0
			end
		end
			onPay = 100000
			if ( GetCash() < onPay ) then
				Say("Không có tiền thì không được rồi, mấy món đồ này sao đổi được nhẫn đây!",0)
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
			local _nSeed = SetRandSeed(234)					--固定的戒指
			AddItem(0,3,0,1,0,0,1,0,0,0,0,0)     			--戒指
			SetRandSeed(_nSeed)
			Say("Uhm~đồ của ngươi đã được xác định, ta nhận đây, chiếc nhẫn này là của ngươi!",0)
		
	end
	
end

function weapon_help()

	Say("Bạn cần chuẩn bị vũ khí ngũ hành phân biệt có Kim, Mộc, Thủy, Hỏa, Thổ, chỉ cần <color=blue>đầy đủ ngũ hành<color>, đồng thời phải có<color=blue> thuộc tính màu xanh<color>, thì có thể đổi được một chiếc nhẫn.<color=blue> Đẳng cấp vũ khí và chủng loại không có hạn chế, mỗi lần như vậy chỉ tốn 10 vạn lượng, xác suất 100%.<color>",1,"Oh! Ta hiểu rồi, cám ơn!/no")

end


function no()

end
