--------------------------------------------------------------
-- FileName		: gmhelp.lua
-- Function		:
-- Author by	: AloneScript @ 15.07.2018
-- Description	: Tìm hiểu về các tính năng của GM
--------------------------------------------------------------

Include("\\script\\lib\\common.lua")

function TakeSpecifiedItem()
	Describe("<color=yellow>Hướng dẫn sử dụng tính năng “Lấy vật phẩm chỉ định”:<color>"
		.."\n\n<*> Bước đầu tiên, bạn hãy nhập <color=red>thông số item cần lấy<color>, mỗi thông số được ngăn cách bởi dấu ','\n"
		.."\n<color=green>"..strfill_center(" Lấy trang bị hoàng kim ", 50, "-").."<color>"
		.."\n* NOTE: yêu cầu GM nhập vào 1 hoặc 2 thông số"
		.."\n\t+ Thông số 1: Quality (1: Hoàng Kim, 2: Thiên Tứ)"
		.."\n\t+ Thông số 2: Index"
		.."\n\t<color=red>KQ: (Index) or (Quality, Index)<color>"
		.."\n<color=green>"..strfill_center(" Lấy vật phẩm, đạo cụ ", 50, "-").."<color>"
		.."\n* NOTE: yêu cầu GM nhập vào đúng 6 thông số (1-6)"
		.."\n\t+ Thông số 1: Genre (thông số cơ bản)"
		.."\n\t+ Thông số 2: DetailType (thông số cơ bản)"
		.."\n\t+ Thông số 3: Particular (thông số cơ bản)"
		.."\n\t+ Thông số 4: Level (đẳng cấp)"
		.."\n\t+ Thông số 5: Series (ngũ hành)"
		.."\n\t+ Thông số 6: Magic (chỉ số may mắn)"
		.."\n\t<color=red>KQ: (Genre, Detail, Particular, Level, Series, Magic)<color>"
		.."\n<color=green>"..strfill_center(" Lấy trang bị đồ tím ", 50, "-").."<color>"
		.."\n* NOTE: yêu cầu GM nhập vào 7 thông số trở lên (1-12)"
		.."\n\t+ Thông số 1: Genre (thông số cơ bản)"
		.."\n\t+ Thông số 2: DetailType (thông số cơ bản)"
		.."\n\t+ Thông số 3: Particular (thông số cơ bản)"
		.."\n\t+ Thông số 4: Level (đẳng cấp)"
		.."\n\t+ Thông số 5: Series (ngũ hành)"
		.."\n\t+ Thông số 6: Magic (chỉ số may mắn)"
		.."\n\t+ Thông số 7: MagicIndex 1 (ID option hiện 1)"
		.."\n\t+ Thông số 8: MagicIndex 2 (ID option ẩn 1)"
		.."\n\t+ Thông số 9: MagicIndex 3 (ID option hiện 2)"
		.."\n\t+ Thông số 10: MagicIndex 4 (ID option ẩn 2)"
		.."\n\t+ Thông số 11: MagicIndex 5 (ID option hiện 3)"
		.."\n\t+ Thông số 12: MagicIndex 6 (ID option ẩn 3)"
		.."\n\t<color=red>KQ: (Genre, Detail, Particular, Level, Series, Magic, MagicIndex1, MagicIndex2, MagicIndex3, MagicIndex4, MagicIndex5, MagicIndex6)<color>"
	, 1,
	"Bước tiếp theo/TakeSpecifiedItem_Page2")
end

function TakeSpecifiedItem_Page2()
	Describe("<color=yellow>Hướng dẫn sử dụng tính năng “Lấy vật phẩm chỉ định”:<color>"
		.."\n\n<*> Bước thứ hai: nhập <color=red>số lượng<color> cần lấy"
		.."\n\n<*> Bước thứ ba: nếu muốn <color=red>thêm option<color> vào món đó, như “khóa bảo hiểm vĩnh viễn”, “khóa bảo hiểm”, “thời hạn sử dụng”, thì hãy lựa chọn theo ý muốn. Còn không muốn lựa chọn thêm option thì chọn dòng “Được rồi, không cần thêm option”"
		.."\n* Lưu ý: Trong hai option “khóa bảo hiểm vĩnh viễn”, “khóa bảo hiểm” này chỉ được lựa chọn 1 trong 2 option"
		.."\n\n<*> Bước thứ tư: sau khi lựa chọn thêm option xong. Nếu thấy được rồi, chọn dòng “Đã xong, ta muốn lấy ngay bây giờ” để nhận được vật phẩm vừa tạo. Còn nếu thấy cần chọn option lại, thì chọn dòng “Chọn lại option”. Xong, vậy là GM có thể có được món mình cần."
	, 1,
	"Ta hiểu rồi!/OnCancel")
end

function MoveToPosition()
	Describe("<color=yellow>Hướng dẫn sử dụng tính năng “Dịch chuyển đến vị trí”:<color>\n\n"
		.."<*> Đầu tiên, GM nhập 3 thông số vị trí cần đến bao gồm: bản đồ, vị trí x, vị trí y"
		.."\n\t<color=red>KQ: (Map, PosX, PosY)<color>"
		.."\n* Lưu ý: khi xuất hiện lỗi “Thất bại! Vị trí không hợp lệ, vui lòng kiểm tra lại.” thì có nghĩa là vị trí tọa độ x, y của bản đồ đó không đúng hoặc không tồn tại."
	,1,
	"Ta hiểu rồi!/OnCancel")
end

function OnCancel()
	return
end