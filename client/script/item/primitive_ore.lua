-- 原始属性矿石
-- Fanghao_Wu 2004.1.28

Include( "\\script\\lib\\string.lua" );

function main()
	Talk( 2, "", "Sử dụng khoáng thạch có thuộc tính có thể nâng cấp thuộc tính màu xanh tương ứng lên trang bị. Nếu như <color=yellow>khoáng thạch có thuộc tính ẩn<color>, trong lúc nâng cấp cần phải ngũ hành thuộc tính của khoáng giống ngũ hành thuộc tính trang bị.", "Tại thợ rèn ở mỗi thị trấn đều có thể thao tác đúc luyện các trang bị Hoàng Kim và Trang bị Huyền Tinh." );
	return 1;
end

function GetDesc( nItemIdx )
	local strDesc = "";
	local nGenre, nDetailType, nParticular, nLevel, nSeries, nLuck = GetItemProp( nItemIdx );
	if( mod( nParticular, 2 ) == 0 ) then
		strDesc = strDesc.."Thuộc tính ngũ hành:"..toSeries( nSeries ).."\n";
	end
	return strDesc;
end