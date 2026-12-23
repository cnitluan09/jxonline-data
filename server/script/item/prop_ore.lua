-- 属性矿石
-- Fanghao_Wu 2004.12.15

IncludeLib( "ITEM" );
IncludeLib( "FILESYS" );
Include( "\\script\\lib\\string.lua" );
Include( "\\script\\item\\item_header.lua" );

FILE_MAGIC_INDEX = "magicattriblevel_index.txt";

loadItemTabFiles( FILE_MAGIC_INDEX );

function main( nItemIdx )
	Talk( 2, "", "Sử dụng khoáng thạch có thuộc tính có thể nâng cấp thuộc tính màu xanh tương ứng lên trang bị. Nếu như <color=yellow>khoáng thạch có thuộc tính ẩn<color>, trong lúc nâng cấp cần phải ngũ hành thuộc tính của khoáng giống ngũ hành thuộc tính trang bị.", "Tại thợ rèn ở mỗi thị trấn đều có thể thao tác đúc luyện các trang bị Hoàng Kim và Trang bị Huyền Tinh." );
	return 1;
end

function GetDesc( nItemIdx )
	local strDesc = "";
	local nGenre, nDetailType, nParticular, nLevel, nSeries, nLuck = GetItemProp( nItemIdx );
	if( mod( nParticular, 2 ) == 1 ) then
		strDesc = strDesc.."Thuộc tính ngũ hành:"..toSeries( nSeries ).."\n";
	end
	strDesc = strDesc.."<color=blue>Thuộc tính:"..getMagicDesc( nItemIdx ).."\n";
	strDesc = strDesc.."<color=blue>Phẩm chất thuộc tính:<color=yellow>"..nLevel.."\n";
	strDesc = strDesc.."<color=orange>Loại trang bị có thể khảm nạm:"..getMagicFitEquip( nItemIdx );
	return strDesc;
end

function getMagicDesc( nItemIdx )
	local nItemVer = ITEM_GetItemVersion( nItemIdx );
	local nMagicID = GetItemParam( nItemIdx, 1 );
	local strMagIdxPath = makeItemFilePath( nItemVer, FILE_MAGIC_INDEX );
	local nSearchRow = TabFile_Search( strMagIdxPath, "MAGIC_ID", nMagicID );
	if( nSearchRow > 1 ) then
		return TabFile_GetCell( strMagIdxPath, nSearchRow, "DESC", "" );
	else
		return "";
	end
end

function getMagicFitEquip( nItemIdx )
	local nItemVer = ITEM_GetItemVersion( nItemIdx );
	local nMagicID = GetItemParam( nItemIdx, 1 );
	local strMagIdxPath = makeItemFilePath( nItemVer, FILE_MAGIC_INDEX );
	local nSearchRow = TabFile_Search( strMagIdxPath, "MAGIC_ID", nMagicID );
	if( nSearchRow > 1 ) then
		return TabFile_GetCell( strMagIdxPath, nSearchRow, "FIT_EQUIP", "" );
	else
		return "";
	end
end