Include( "\\script\\lib\\string.lua" );

function main( nItemIdx )
	return 1;
end

function GetDesc( nItemIdx )
	local strDesc = "";
	local _, _, _, _, nSeries = GetItemProp( nItemIdx );
	strDesc = "<enter>"..strDesc.."Thuộc tính ngũ hành:"..toSeries( nSeries ).."\n";
	return strDesc;
end