--玫瑰种子使用后可以call出一个玫瑰圣诞树
--renbin


IncludeLib("SETTING"); --载入SETTING脚本指令库
Include("\\script\\global\\forbidmap.lua")

function main()
	
	if ( GetFightState() == 1 ) then
		local w,x,y = GetWorldPos()
		local mapindex = SubWorldID2Idx(w)
		if ( mapindex < 0 ) then
			Msg2Player("Get MapIndex Error.")
			return 1
		end
		if ( CheckAllMaps(w) == 1 ) then
			Msg2Player("Đất đai ở đây không thích hợp gieo trồng, ra ngoài rừng trồng thử xem!")
			return 1
		end
		local posx = x*32
		local posy = y*32
		bossid = 608
		bosslvl = 1
		i = random (1,5) - 1
		AddNpc(bossid,bosslvl,mapindex,posx,posy,1,GetName().."Cây thông hoa hồng",1)
--		CallNpc(i,608 + i,10,GetName().."的玫瑰圣诞树",0,1)
		Msg2Player("Bạn đã trồng thành 1 cây Hoa Hồng Giáng Sinh! Hãy mau lắc nó để nhận được bảo vật")
		return 0
	else
		Msg2Player("Cảm ơn bạn đã nuôi dưỡng tôi! Nhưng tôi chỉ có thể sống được ngoài đồng mà thôi! Xin hãy mang tôi đi!")
		return 1
	end
		
end