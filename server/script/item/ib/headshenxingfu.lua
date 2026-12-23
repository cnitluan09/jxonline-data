tbVNGWORDPOS= tbVNGWORDPOS or {}
tbVNGWORDPOS.tbOtherMap = {
		{523,1579,3121	,"Minh nguyệt trấn Tương Dương",},
		{521,1579,3121	,"Minh nguyệt trấn Thành Đô",},
		{520,1579,3121	,"Minh nguyệt trấn Phượng Tường",},
		{525,1579,3121	,"Minh nguyệt trấn Đại Lý",},
		{524,1579,3121	,"Minh nguyệt trấn Dương Châu",},
		{522,1579,3121	,"Minh nguyệt trấn Biện Kinh",},
		{526,1579,3121	,"Minh nguyệt trấn Lâm An",},
		{55,1602,3125		,"Đào Hoa Nguyên",},
	};

function tbVNGWORDPOS:GotoOtherMap()
	local tab_Content = {};
	local nCount = getn(self.tbOtherMap);
	for i = 1, nCount do
		tinsert(tab_Content, self.tbOtherMap[i][4].."/#tbVNGWORDPOS:GotoStepPos( "..i..")");
	end
	tinsert(tab_Content, "Rời khỏi/no");
	Say("Thần hành phù, đi đến nơi ngươi muốn.", getn(tab_Content), tab_Content);
end

function tbVNGWORDPOS:GotoStepPos(nIdx)
	local tbOtherMap = self.tbOtherMap[nIdx];
	NewWorld(tbOtherMap[1], tbOtherMap[2], tbOtherMap[3]);
	SetFightState(0);
	Msg2Player("Xin hãy ngồi yên, chúng ta đi"..tbOtherMap[4].." nào");
end

