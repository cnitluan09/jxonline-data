Include( "\\script\\lib\\string.lua" );

function main(nItem)
	return 1;
end

function GetDesc(nItem)
	local _, _, _, lvl = GetItemProp(nItem);
	return "<color=blue>Phẩm chất thuộc tính:<color=yellow>"..lvl;
end