--  GetGlbValue(9)  记录时间hour
--  GetGlbValue(8)  记录领取次数
--  GetTask(615)    记录一小时内是否有领过奖
--  圣诞树送礼活动，每小时每台服务器送13个礼物，每人每小时只能领取一个
--  此活动从12月22日持续到1月11日


function main()

	--iRand = random(1,300)
	--if ( iRand < 100 ) then
	--	Say("你在圣诞树许了一个愿，突然发现树上多了一个闪闪发光的东西",2,"真有意思，我来瞧瞧看/present","我还是专心许愿吧/no")
	--else
		Say("Người chơi: Cây Thông đẹp quá! Cầu nguyện ở chỗ này sẽ thành hiện thật!",0)
	--end

end

function present()

	local nLastTime = GetGlbValue(9)
	local nQuantity = GetGlbValue(8)
	local Utask615 = GetTask(615)
	local nHour = tonumber( date( "%m%d%H" ) )
	local nMinute = tonumber( date( "%M") )
	
	if ( nLastTime == 0 and mod( nHour , 100 ) ~= 0 and nMinute < 30 ) then
		SetGlbValue(9,nHour - 1)
		SetGlbValue(8,0)
		AddLocalNews("***Ông già Noel để nhiều quà trên Cây Thông, mọi người mau đến lấy đi!***")
	elseif ( nLastTime ~= nHour and nMinute >= 30 ) then
		SetGlbValue(9,nHour)
		SetGlbValue(8,0)
--		Msg2Player("New hour : ["..nHour.."o'clock] Reset")
		AddLocalNews("***Ông già Noel để nhiều quà trên Cây Thông, mọi người mau đến lấy đi!***")
	end
	nLastTime = GetGlbValue(9)
	nQuantity = GetGlbValue(8)
	if ( Utask615 ~= nLastTime and nQuantity <= 12 ) then
		onTake()
		SetGlbValue(8,nQuantity + 1)
		SetTask(615,nLastTime)
--		Msg2Player("AddItem 1,total = "..nQuantity + 1)
	elseif ( Utask615 == nLastTime ) then
		Say("Đừng có tham thế! Hãy nhường cơ hội cho người khác với!",0)
	else
		Say("Đồ tốt chớp mắt đã bị lấy hết, 1 giờ sau hãy quay lại thử vận may đi!",0)
--		SetTask(615,nHour)
	end		

end

function onTake()

	i = random(1,100000)
	if ( i < 40000 ) then
		AddItem(6,0,20,1,0,0,0)
		Msg2Player("ồ! Là một đóa hoa hồng! Ta muốn tặng nó cho người yêu.")
	elseif ( i < 85000 ) then
		AddItem(6,0,11,1,0,0,0)
		Msg2Player("ồ! Là 1 cây Pháo hoa, ta sẽ bắn cho mọi người xem.")
	elseif ( i < 90000 ) then
		AddItem(6,1,72,1,0,0,0)
		Msg2Player("ồ! Là 1 bình Thiên Sơn Bảo Lộ! Hy vọng nó sẽ đem lại may mắn cho ta.")
	elseif ( i < 95000 ) then
		AddItem(6,1,73,1,0,0,0)
		Msg2Player("Ha! 1 bình Bách Quả Lộ, ta đang cần nó đấy!")
	else
		AddItem(6,1,125,1,0,0,0)
		Msg2Player("Ha? 1 bình Quế Hoa tửu, ta muốn tìm một người bạn cùng nhau đối ẩm!")
	end

end

function no()
end
