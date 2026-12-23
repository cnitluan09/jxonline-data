--zhongchaolong

--存在5分钟的灯笼


function main()	--对话入口
	
	local tbSay = 
	{
		"Lồng đèn này đẹp quá.",
		"Lồng đèn này lấp lánh đẹp quá",
		"Trung thu ngắm lồng đèn thật là vui.",
		"Trung thu thật lãng mạn, làm ta nhớ nàng quá."
	}
	
	Say(tbSay[random(1,getn(tbSay))], 0)
end;

function OnTimer(nNpcIdx, nTimeOut)
	if (nTimeOut == nil or nTimeOut > 0 ) then
		DelNpc(nNpcIdx)
		return 0;
	end;
	DelNpc(nNpcIdx)
end;