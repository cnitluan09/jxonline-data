 Include("\\script\\task\\newtask\\newtask_head.lua")
 
function IsPickable( nItemIndex, nPlayerIndex )
	return 1
end
 
function PickUp( nItemIndex )
	local Uworld1065 = nt_getTask(1065)+1
	local Uworld1066 = nt_getTask(1066)
	local Uworld1000 = nt_getTask(1000)
	nt_setTask(1065,Uworld1065)
	if ( Uworld1000 == 10 ) and ( Uworld1065 >= 3 ) then 
		Msg2Player("Bạn đã nhận được 3 miếng thịt tươi, có thể đối thoại với Võ sư..")
	elseif ( Uworld1000 == 180) and ( Uworld1065 >= 5 ) then
		Msg2Player("Bạn đã nhận được 5 miếng thịt tươi, có thể đối thoại với Võ sư..")
	elseif ( Uworld1065 == 1 ) and ( Uworld1066 == 0 ) then
		Msg2Player("Bạn có thể đến các Võ sư ở các Tân Thủ Thôn nhận 1 vài nhiệm vụ mua bán thịt tươi. Khi bạn làm nhiệm vụ này có thể được tiền và danh vọng.")
	elseif ( Uworld1066 ~= 0 ) then
		if ( Uworld1066 == Uworld1065 ) then
			Msg2Player("Bạn đã nhận được đủ thịt tươi, có thể trở về tìm Võ sư giao nhiệm vụ.")
		end
	end
	return 0 ; --删除物品
end