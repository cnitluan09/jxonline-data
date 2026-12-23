function main(nItemIndex)
	Say("Quốc Khánh vui vẻ!Bạn có thể đem quà Quốc Khánh đến các thành thị gặp lễ quan để đổi ngân lượng. Yêu cầu đẳng cấp trên 50, mỗi tài khoản chỉ được 3 nhân vật tham gia.", 2,
	"Hủy bỏ vật phẩm này./#del_moneygift("..nItemIndex..")",
	"Hủy bỏ /OnCancel");
	return 1;
end;

function OnCancel()
end;

function del_moneygift(nItemIndex)
	RemoveItemByIndex(nItemIndex);
end;