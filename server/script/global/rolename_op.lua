ROLENAMEQUERY_FREE		= 0		-- 该角色名未被使用
ROLENAMEQUERY_INVALID	= 1		-- 该角色名非法
ROLENAMEQUERY_USED		= 2		-- 该角色名已被使用
                                -- 
ROLENAMECHANGE_SUCCESS	= 0		-- 更名成功
ROLENAMECHANGE_FAILURE	= 1		-- 更名失败
ROLENAMECHANGE_INVALID	= 2		-- 该角色名非法
ROLENAMECHANGE_USED		= 3		-- 该角色名已被使用
ROLENAMECHANGE_ONLINE	= 4		-- 该角色在线

function QueryNameResult(newname, result)
	local msg = "<color=red>" ..newname.."<color>"
	if (result == ROLENAMEQUERY_FREE) then
		msg = msg .."Tên nhân vật này chưa bị sử dụng"
	elseif (result == ROLENAMEQUERY_USED) then
		msg = msg .."Tên nhân vật này đã có người sử dụng"
	else
		msg = msg .."Tên nhân vật này vô hiệu, không thể sử dụng"
	end
	Talk(1, "", msg)
end

function ChangeNameResult(newname, result)
	local msg = "<color=red>"..newname.."<color>"
	if (result == ROLENAMECHANGE_FAILURE) then
		msg = msg.."Tên nhân vật này không thể sử dụng"
	elseif (result == ROLENAMECHANGE_USED or result == ROLENAMECHANGE_ONLINE) then
		msg = msg.."Tên nhân vật này đã có người sử dụng"
	else
		msg = msg.."Tên nhân vật này vô hiệu, không thể sử dụng"
	end
	Talk(1, "", msg)
end
