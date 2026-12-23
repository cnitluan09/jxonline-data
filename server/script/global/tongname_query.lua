Include("\\script\\global\\rename_head.lua")

function QueryTongNameResult(tong, result)
	local msg = "<color=red>" .. tong .. "<color>"
	if (result == TONGNAMERES_FREE) then
		msg = msg .. " Tên nhân vật này chưa được sử dụng"
	elseif (result == TONGNAMERES_USED) then
		msg = msg .. " Tên nhân vật này đã có người sử dụng"
	elseif (result == TONGNAMERES_APPLY) then
		msg = msg .. " Tên nhân vật này đã có người đăng ký "
	else
		msg = msg .. " Tên nhân vật này vô hiệu, không thể sử dụng"
	end
	Say(msg, 1, " Biết rồi!/cancel")
end
