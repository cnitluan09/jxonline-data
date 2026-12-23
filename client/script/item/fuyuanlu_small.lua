-- 福缘露（小）
-- Fanghao_Wu 2004.9.6

Include( "\\script\\global\\fuyuan.lua" )

function main()
	if( FuYuan_Add( 10 ) ~= 1 ) then
		Msg2Player( "Bạn tạm thời chưa thể sử dụng Phúc Duyên, trước tiên hãy đi tìm Võ Lâm Minh Truyền Nhân ở các thành phố lớn để mở công năng này. " );
		return 1;
	end	
end