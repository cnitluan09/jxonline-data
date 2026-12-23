-- 功能：紫色装备系统 - 紫色装备及黄金装备铸造

Include( "\\script\\item\\compound\\compound_header.lua" );
Include( "\\script\\item\\compound\\atlas.lua" );
function onFoundry()
	Say( "Nếu đại hiệp muốn có một món đồ vừa ý thì đem đầy đủ nguyên liệu tới đây. Ta sẽ đúc luyện một vật phẩm ngươi thích nhất!", 4, "Bắt đầu chế tạo/onFoundryItem", "Liên quan chế tạo/onAbout", "Tìm hiểu mảnh Hoàng Kim./onQueryPiece","Để ta suy nghĩ kỹ lại xem/onCancel");
end

-- 开始铸造
function onFoundryItem()
	if( isCompoundableToday() == 1 ) then
		FoundryItem();
	else
		Say( "Lão phu hôm nay mệt rồi, mai tráng sĩ ghé đúc luyện trang bị nha!", 1, "Được! Vậy ta đi trước đây!/onCancel" );
	end
end

function onQueryPiece()
	QueryPiece()
end
-- 关于铸造
function onAbout()
	Talk( 3, "onAbout2", "Sử dụng các nguyên liệu đặc biệt như khoáng thạch có thuộc tính, Huyền Tinh Khoáng Thạch, Trang bị Huyền Tinh, đồ phổ Hoàng Kim có thể chế tạo được Trang bị Huyền Tinh hoặc trang bị Hoàng Kim. Đúc luyện trang bị được phân ra: tinh luyện, chế tạo, nâng cấp, khảm nạm và đồ phổ 5 bộ phận này. Nếu có được các thứ nguyên liệu này thì có thể đến chỗ ta nhờ đúc luyện.", "<color=yellow>Huyền Tinh Khoáng Thạch<color>: Là một loại khoáng thạch đặc biệt, thứ nguyên liệu dùng để nâng cấp, chế tạo, khảm nạm, để nâng cao chất lượng thuộc tính trong quá trình đúc luyện hoặc tính thành công cao. Có tất cả 10 cấp độ, đẳng cấp khoáng càng cao thì hiệu quả cho ra càng lớn.", "<color=yellow>Khoáng thạch có thuộc tính<color>: Ta đem khoáng có thuộc tính nâng cấp tương ứng lên trang bị màu xanh có thuộc tính sẽ có cơ hội nhận được thuộc tính của khoáng thạch đó. Nếu sử dụng khoáng mang thuộc tính ẩn thì ngũ hành thuộc tính của trang bị màu xanh phải giống với thuộc tính ẩn của khoáng. Khoáng thạch có thuộc tính có tới 10 cấp độ, đẳng cấp càng cao khi khảm nạm cho ra điểm thuộc tính càng cao." );
end

function onAbout2()
	Talk( 2, "", "<color=yellow>Trang bị Huyền Tinh<color>: Dùng 1 trang bị màu xanh hoặc màu trắng kết hợp với Huyền Tinh Khoáng Thạch chế tạo sẽ có cơ hội nhận được 1 Trang bị Huyền Tinh từ 1~5 lần cơ hội khảm nạm. Các hàng thuộc tính khác của trang bị sẽ giống với nguyên liệu trang bị được sử dụng.", "<color=yellow>Đồ phổ Hoàng Kim<color>: Mỗi một bộ trang bị Hoàng Kim đều có những đồ phổ Hoàng Kim tương ứng, theo những gì ghi lại trên đồ phổ Hoàng Kim có được bạn sẽ tìm được các món còn lại kết hợp chúng thành bộ trang bị Hoàng Kim." );
end

-- 取消
function onCancel()
end