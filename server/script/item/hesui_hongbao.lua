--自定义铜钱数量的红包
IncludeLib("ITEM")

function main(nItemIdx)		
	local nMoney = GetItemParam(nItemIdx,1)
	AddStackItem(nMoney,4,417,1,1,0,0,0)
	Msg2Player("Bạn đạt được "..nMoney.."Tiền đồng")
end

function GetDesc(nItemIdx)
	local nMoney = GetItemParam(nItemIdx, 1)
	--local szDesc = ""
	local szDesc = "\nTrong bao lì xì có <color=yellow>"..nMoney.."<color=> tiền đồng"
	return szDesc;
end