function main()
	return 1
end

--p1 time/1-2 
-- p2 gbl /1-2
-- p3 time /3-4
--p4 gbl /3-4
function GetDesc(nItem)
	
	nP1 = GetItemParam(nItem, 1);

	nP2 = GetItemParam(nItem,2);
	nP3 = GetItemParam(nItem,3);
	nP4 = GetItemParam(nItem,4);
	nP5 = GetItemParam(nItem,5);
	nGlbId = SetByte(nP1, 3, GetByte(nP3,1))
	nGlbId = SetByte(nGlbId, 4, GetByte(nP3,2))
	
	nTime = SetByte(nP2, 3, GetByte(nP4,1))
	nTime= SetByte(nTime, 4, GetByte(nP4,2))


	nEndMonth = mod( floor( nTime/ 100000000 ), 100 );
	nEndDay = mod( floor( nTime/ 1000000 ), 100 );

	if (nP5 ~= 1000) then
		str  = format("<color=Blue>%dtháng%dngày vé số Hoàng Kim\nMã số:%d-%d", nEndMonth, nEndDay,nTime,nGlbId)
	else
		str = format("<color=Yellow> Vé số  á vận hội \n Số thứ tự: %d-%d, ngày nhận thưởng từ 22h30 đến 24h00  ngày 01-09 đến 2-09" ,nTime,nGlbId);
		return str
	end

	return str.."\nThời gian đổi thưởng: Thời gian hoạt động á vận hội từ 22:30 ~ 24:00";
	
end