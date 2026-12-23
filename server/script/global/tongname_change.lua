Include("\\script\\global\\rename_head.lua")

function ChangeTongNameResult(old_tong, new_tong, result)
	local msg = "<color=red>"..new_tong.."<color>"
	if (result == TONGNAMERES_SUCCESS) then
		local value = GetTask(TASKVALUE_BLEND)
		value = SetBit(value, 2, 0)
		SetTask(TASKVALUE_BLEND, value)
		msg = msg .. " Thay đổi tên thành công, sẽ hiệu quả sau khi bảo trì "
	elseif (result == TONGNAMERES_USED) then
		msg = msg .. " Tên nhân vật này đã có người sử dụng"
	elseif (result == TONGNAMERES_APPLY) then
		msg = msg .. " Tên nhân vật này đã có người đăng ký "
	else
		msg = msg .. " Tên nhân vật này vô hiệu, không thể sử dụng"
	end
	Say(msg, 1, "Biết rồi!/cancel")
end
