--种子、冰晶、圣诞树
--renbin

seed_name ={
	"May mắn",
	"Hoa Hồng",
	"Thủy Tinh",
	"Hoàng Kim"
}

crystal_name ={
	"phiến",
	"Phổ thông",
	"Hoa",
	"Hoàn mỹ "
}

seed_sow	={0,0,0,0,0,0}

function main()
	Say("Giáng Sinh vui vẻ! Ta từ phương Bắc xa xôi đến đây mang theo nhiều lễ vật rất đặc biệt. Chỉ cần Ngươi kiên trì nuôi dưỡng để cây lớn khỏe mạnh. Toàn bộ lễ vật ta đều treo trên các cây đó! Hãy mau đi thu thập <color=red>Băng Tinh<color> và <color=red> hạt Giáng Sinh<color> đi, nếu không sẽ không kịp thời gian!",4,
	"Ta muốn tinh luyện Băng tinh/upg_crystal",
	"Ta muốn ươm hạt Giáng Sinh/sow_seed",
	"Hay quá! Xin hãy nói chi tiết cho ta biết đi!/christ_help",
	"Ha! Ha! Ta chỉ đến để xem dung nhan của ông thôi!/no")
end


function christ_help()
	Say("Chỉ cần bạn trẻ thu thập được những<color=red> phiến Băng Tinh<color> và <color=red>Hạt Giáng Sinh<color> mang đến đây, lão có thể giúp bạn <color=red>tinh luyện Băng tinh<color> và <color=red>ươm hạt Giáng Sinh<color>.",3,
	"Liên quan Thu thập và tinh luyện Băng tinh/bingjing",
	"Liên quan  Hạt và cách ươm/zhongzi",
	"Ta hiểu rồi! Cảm ơn ông nhiều!/no")
end

function bingjing()
	Say("Băng tinh gồm có 4 loại: <color=red> phiến Băng Tinh<color>, <color=red> Băng tinh phổ thông <color>, <color=red>Hoa Băng tinh<color> và <color=red> Hoàn mỹ Băng tinh<color>. Ngươi chỉ cần thu thập được <color=red>Toái phiến Băng Tinh<color>, lão sẽ giúp tinh luyện thành 3 loại còn lại",2,
	"Thu thập Băng tinh/bjcj",
	"Tinh luyện Băng tinh/bjtl")
end


function bjcj()
	Talk(2,""," <color=red>Phiến Băng tinh<color> gồm:\n <color=red>Đỏ<color>: Phượng Tường, Vĩnh Lạc trấn, Nhạn Đãng sơn\n  <color=red>Vàng<color> Thành Đô, Giang Tân thôn, Bạch Thủy động\n <color=red>Tím<color>: Tương Dương, Ba Lăng huyện, Vũ Lăng sơn",
	"<color=red>Trắng<color>: Dương Châu, Đạo Hương thôn, La Tiêu sơn\n <color=red>Lục<color>: Biện Kinh, Chu Tiên trấn, Kiếm Các Tây Nam\n <color=red>Lam<color>: Đại Lý, Thạch Cổ trấn, Phục Lưu động.")
end

function bjtl()
	Talk(3,"","Thứ tự tinh luyện Băng tinh như sau: từ <color=red> phiến Băng tinh<color> -> <color=red> Phổ Thông Băng tinh<color> -> <color=red> Hoa băng tinh<color> -> <color=red>Hoàn Mỹ băng tinh<color>",
	"Bạn trẻ cần phải thu thập <color=red> một bộ 6 viên đồng đẳng cấp (Hồng, Hoàng, Lam, Tử, Lục, Bạch)<color>,lão sẽ giúp tinh luyện thành một viên đẳng cấp cao hơn",
	"Đẳng cấp Băng tinh càng cao thì ươm hạt sẽ càng hiệu nghiệm. Sau khi trồng thành công sẽ nhận được nhiều bảo vật ngoài sự mong đợi!")
end

function zhongzi()
	Say("Các hạt gồm có 5 loại: <color=red>hạt Giáng sinh<color>, <color=red>hạt Giáng Sinh may mắn<color>, <color=red>hạt Hoa Hồng Giáng Sinh<color>, <color=red>hạt Thủy Tinh Giáng Sinh<color> và <color=red>hạt Hoàng Kim Giáng Sinh<color>. Bạn trẻ luyện công chỉ có thể thu thập được <color=red>hạt Giáng Sinh<color>, các hạt khác phải do lão giúp đỡ ươm mầm",2,
	"Thu thập các loại hạt/zzcj",
	"Ươm các loại hạt/zzjg")
end

function zzjg()
	Talk(3,"","Bốn loại <color=red>Băng tinh<color> khi tưới lên <color=red>Hạt Giáng Sinh<color> sẽ trồng nên 4 loại cây Giáng Sinh",
	"Cách ươm hạt: \n\n <color=red>6 Phiến Băng tinh tùy ý<color>?<color=red>Hạt giáng sinh<color>?<color=red>Hạt May mắn<color>\n <color=red>6 Phổ Băng Tinh tùy ý<color>?<color=red>Hạt giáng sinh<color>?<color=red> Hạt Hoa hồng",
	"\n\n <color=red>6 Hoa Băng Tinh tùy ý<color>?<color=red>Hạt giáng sinh<color>?<color=red>Hạt Thủy tinh<color>\n <color=red>6 Hoàn Mỹ Băng Tinh tùy ý<color>?<color=red>Hạt giáng sinh<color>?<color=red>Hạt Hoàng Kim<color>.")
end

function zzcj()
	Talk(1,"","Nơi thu thập <color=red>Hạt Giáng Sinh<color>: Lâm An phủ, Nam Nhạc trấn, Long Tuyền thôn, Thập đại môn phái, Hoa Sơn, Đào Hoa nguyên")
end


-----------------------提炼冰晶-----------------------

function upg_crystal()
	Say("Bạn trẻ muốn tinh luyện Băng tinh phải không? Lão sẽ giúp! Nhưng nếu lỡ thất bại, bạn sẽ chỉ nhận lại được <color=red>1 viên<color> mà thôi! Đồng ý chứ?",2,
	"Tinh luyện Phổ Thông Băng tinh (2000 lượng) /crystal_medi",
	"Để ta suy nghĩ kỹ lại xem/no")
end

function crystal_medi()

	local on_pay = 2000
	if ( GetCash() >= on_pay ) then
		if ((CalcEquiproomItemCount(4,468,1,1)>=1) and CalcEquiproomItemCount(4,469,1,1)>=1 and CalcEquiproomItemCount(4,470,1,1)>=1 and CalcEquiproomItemCount(4,471,1,1)>=1 and CalcEquiproomItemCount(4,472,1,1)>=1 and CalcEquiproomItemCount(4,473,1,1)>=1) then
			ConsumeEquiproomItem(1,4,468,1,1)
			ConsumeEquiproomItem(1,4,469,1,1)
			ConsumeEquiproomItem(1,4,470,1,1)
			ConsumeEquiproomItem(1,4,471,1,1)
			ConsumeEquiproomItem(1,4,472,1,1)
			ConsumeEquiproomItem(1,4,473,1,1)
			i_medi = random(1,12000)
			if ( i_medi < 1000 ) then
				AddEventItem(474)
				Msg2Player("Bạn nhận được 1 Hồng Phổ Thông băng tinh")
				Pay(on_pay)
			elseif ( i_medi < 2000 ) then
				AddEventItem(475)
				Msg2Player("Bạn nhận được 1 Hoàng Phổ Thông băng tinh")
				Pay(on_pay)
			elseif ( i_medi < 3000 ) then
				AddEventItem(476)
				Msg2Player("Bạn nhận được 1 Lam Phổ Thông băng tinh")
				Pay(on_pay)
			elseif ( i_medi < 4000 ) then
				AddEventItem(477)
				Msg2Player("Bạn nhận được 1 Tử Phổ Thông băng tinh")
				Pay(on_pay)
			elseif ( i_medi < 5000 ) then
				AddEventItem(478)
				Msg2Player("Bạn nhận được 1 Lục Phổ Thông băng tinh")
				Pay(on_pay)
			elseif ( i_medi < 6000 ) then
				AddEventItem(479)
				Msg2Player("Bạn nhận được 1 Bạch Phổ Thông băng tinh")
				Pay(on_pay)
			else
				Msg2Player("Xin lỗi! Thất bại rồi!Bạn trẻ đừng nản chí! Lần sau nhất định sẽ thành công!!")
				Pay ( on_pay )
				i_back=random(1,7000)
				if (i_back < 2000) then
					AddEventItem(468)
				elseif (i_back < 3000) then
					AddEventItem(469)
				elseif (i_back < 4000) then
					AddEventItem(470)
				elseif (i_back < 5000) then
					AddEventItem(471)
				elseif (i_back < 6000) then
					AddEventItem(472)
				else
					AddEventItem(473)
				end
			end
			check_again(468)	--Is there enough crystals
		else
			Talk(1,"","Xin lỗi! Kiểm tra kỹ lại xem! Cần 1 bộ Phiến Băng tinh 6 màu.")
		end
	else
		Talk(1,"","Xin lỗi! Tiền không đủ! Mau trở về lấy đi!.")
	end
end


function crystal_high()
	local on_pay = 10000
	if ( GetCash() >= on_pay ) then
		if ((CalcEquiproomItemCount(4,474,1,1)>=1) and CalcEquiproomItemCount(4,475,1,1)>=1 and CalcEquiproomItemCount(4,476,1,1)>=1 and CalcEquiproomItemCount(4,477,1,1)>=1 and CalcEquiproomItemCount(4,478,1,1)>=1 and CalcEquiproomItemCount(4,479,1,1)>=1) then
			ConsumeEquiproomItem(1,4,474,1,1)
			ConsumeEquiproomItem(1,4,475,1,1)
			ConsumeEquiproomItem(1,4,476,1,1)
			ConsumeEquiproomItem(1,4,477,1,1)
			ConsumeEquiproomItem(1,4,478,1,1)
			ConsumeEquiproomItem(1,4,479,1,1)
			i_high = random(1,18000)
			if ( i_high < 1000 ) then
				AddEventItem(480)
				Msg2Player("Bạn nhận được 1 Hồng Hoa Băng tinh")
				Pay(on_pay)
			elseif ( i_high < 2000 ) then
				AddEventItem(481)
				Msg2Player("Bạn nhận được 1 Hoàng Hoa Băng tinh")
				Pay(on_pay)
			elseif ( i_high < 3000 ) then
				AddEventItem(482)
				Msg2Player("Bạn nhận được 1 Lam Hoa Băng tinh")
				Pay(on_pay)
			elseif ( i_high < 4000 ) then
				AddEventItem(483)
				Msg2Player("Bạn nhận được 1 Tử Hoa Băng tinh")
				Pay(on_pay)
			elseif ( i_high < 5000 ) then
				AddEventItem(484)
				Msg2Player("Bạn nhận được 1 Lục Hoa Băng tinh")
				Pay(on_pay)
			elseif ( i_high < 6000 ) then
				AddEventItem(485)
				Msg2Player("Bạn nhận được 1 Bạch Hoa Băng tinh")
				Pay(on_pay)
			else
				Msg2Player("Xin lỗi! Thất bại rồi!Bạn trẻ đừng nản chí! Lần sau nhất định sẽ thành công!!")
				Pay ( on_pay )
				i_back=random(1,7000)
				if (i_back < 2000) then
					AddEventItem(474)
				elseif (i_back < 3000) then
					AddEventItem(475)
				elseif (i_back < 4000) then
					AddEventItem(476)
				elseif (i_back < 5000) then
					AddEventItem(477)
				elseif (i_back < 6000) then
					AddEventItem(478)
				else
					AddEventItem(479)
				end
			end
			check_again(474)	--Is there enough crystals
		else
			Talk(1,"","Xin lỗi! Kiểm tra kỹ lại xem! Cần 1 bộ Phổ Băng Tinh 6 màu.")
		end
	else
		Talk(1,"","Xin lỗi! Tiền không đủ! Mau trở về lấy đi!.")
	end
end
	


function crystal_perfect()
	local on_pay = 100000
	if ( GetCash() >= on_pay ) then
		if ((CalcEquiproomItemCount(4,480,1,1)>=1) and CalcEquiproomItemCount(4,481,1,1)>=1 and CalcEquiproomItemCount(4,482,1,1)>=1 and CalcEquiproomItemCount(4,483,1,1)>=1 and CalcEquiproomItemCount(4,484,1,1)>=1 and CalcEquiproomItemCount(4,485,1,1)>=1) then
			Pay ( on_pay )
			ConsumeEquiproomItem(1,4,480,1,1)
			ConsumeEquiproomItem(1,4,481,1,1)
			ConsumeEquiproomItem(1,4,482,1,1)
			ConsumeEquiproomItem(1,4,483,1,1)
			ConsumeEquiproomItem(1,4,484,1,1)
			ConsumeEquiproomItem(1,4,485,1,1)
			i_perfect = random(1,30000)
			if ( i_perfect < 6000 ) then
				AddEventItem(486)
				WriteLog(date("%H%M%S")..": Tài khoản"..GetAccount()..", nhân vật"..GetName()..", được 1 Hoàn Mỹ Băng Tinh.")
				Msg2Player("Chúc mừng! Bạn nhận được 1 viên Hoàn Mỹ băng tinh! Hãy tưới lên hạt Giáng Sinh để nhận được hạt Hoàng Kim!")
			else
				Msg2Player("Xin lỗi! Thất bại rồi! Bạn trẻ đừng nản chí! Lần sau nhất định sẽ thành công!")
				i_back=random(1,7000)
				if (i_back < 2000) then
					AddEventItem(480)
				elseif (i_back < 3000) then
					AddEventItem(481)
				elseif (i_back < 4000) then
					AddEventItem(482)
				elseif (i_back < 5000) then
					AddEventItem(483)
				elseif (i_back < 6000) then
					AddEventItem(484)
				else
					AddEventItem(485)
				end
			end
			check_again(480)	--Is there enough crystals
		else
			Talk(1,"","Xin lỗi! Kiểm tra kỹ lại xem! Cần 1 bộ Hoa Băng Tinh 6 màu.")
		end
	else
		Talk(1,"","Xin lỗi! Tiền không đủ! Mau trở về lấy đi!.")
	end
end

function check_again(i_item)
	local on_pay = 2000
	if ( i_item == 474 )	then
		on_pay = 10000
	elseif ( i_item == 480 )	then
		on_pay = 100000
	end
	if ( GetCash() >= on_pay ) then
		if ((CalcEquiproomItemCount(4,i_item,1,1)>=1) and CalcEquiproomItemCount(4,i_item + 1,1,1)>=1 and CalcEquiproomItemCount(4,i_item + 2,1,1)>=1 and CalcEquiproomItemCount(4,i_item + 3,1,1)>=1 and CalcEquiproomItemCount(4,i_item + 4,1,1)>=1 and CalcEquiproomItemCount(4,i_item + 5,1,1)>=1)	then
			if ( i_item == 468 )	then
				Say("Bạn trẻ có muốn tiếp tục tinh luyện Phổ Thông Băng tinh không?",2,"Được!/crystal_medi","Không cần!/no")
			elseif ( i_item == 474 )	then
				Say("Bạn trẻ có muốn tiếp tục tinh luyện Hoa Băng tinh không?",2,"Được!/crystal_high","Không cần!/no")
			else
				Say("Bạn trẻ có muốn tiếp tục tinh luyện Hoàn Mỹ Băng tinh không?",2,"Được!/crystal_perfect","Không cần!/no")
			end
		end
	end
end




-----------------------提炼冰晶结束-----------------------


------------------------浇灌种子-------------------------

function sow_seed()
	Say("Ngươi muốn ươm hạt nào? Chỉ cần có đủ tiền và nguyên liệu, lão sẽ giúp hết mình",3,
	"Ươm hạt Giáng Sinh May mắn (3000 lượng) /do_sow_seed",
	"Ươm hạt Hoa Hồng Giáng Sinh (1 vạn lượng) /do_sow_seed",
	"Để ta suy nghĩ lại!/no")
end

function do_sow_gold()
	local on_pay = 1000000
	if ( GetCash() >= on_pay ) then
		if ( CalcEquiproomItemCount(4,486,1,1)>=6 and CalcEquiproomItemCount(4,487,1,1)>=1 ) then
			ConsumeEquiproomItem(6,4,486,1,1)
			ConsumeEquiproomItem(1,4,487,1,1)
			Pay( on_pay )
			i_goldseed = random(1,18000)
			if ( i_goldseed < 20000 ) then		--100%rate
				AddItem(6,1,145,1,0,0,0)
				Talk(1,"","Chúc mừng bạn ươm hạt thành công! Mau cùng với bằng hữu nuôi dưỡng hạt quý này! Sẽ nhận được nhiều quà tặng Giáng sinh!")
				Msg2Player("Bạn nhận được 1 hạt"..seed_name[4].."Hạt ")
				WriteLog(date("%H%M%S")..": Tài khoản"..GetAccount()..", nhân vật"..GetName()..", nhận được 1 hạt Hoàng Kim giáng sinh")
				AddGlobalNews(GetName().."Nhận được *Hạt Hoàng Kim*, chúng ta cùng chúc bạn ấy sớm trồng thành công cây Hoàng Kim Giáng Sinh để nhận được trang bị Hoàng Kim!")
			else
				Talk(1,"","Thất bại rồi! Đừng nản chí nhé!")
			end
		else
			Talk(1,"","Xin lỗi! Kiểm tra kỹ lại xem! Cần 6 viên Hoàn Mỹ Băng Tinh và 1 hạt giáng sinh mới có thể ươm")
		end
	else
		Talk(1,"","Xin lỗi! Tiền không mang đủ! Hãy về lấy thêm nhé!")
	end
end

function do_sow_seed(nsel)
	nsel1 = nsel
	nsel = nsel * 6
	local on_pay = 2000
	if ( nsel1 == 0 ) then
		on_pay = 3000
	elseif ( nsel1 == 1 ) then
		on_pay = 10000
	else
		on_pay = 100000
	end
	seed_sow[1] = CalcEquiproomItemCount(4,nsel + 468,1,1)
	seed_sow[2] = CalcEquiproomItemCount(4,nsel + 469,1,1)
	seed_sow[3] = CalcEquiproomItemCount(4,nsel + 470,1,1)
	seed_sow[4] = CalcEquiproomItemCount(4,nsel + 471,1,1)
	seed_sow[5] = CalcEquiproomItemCount(4,nsel + 472,1,1)
	seed_sow[6] = CalcEquiproomItemCount(4,nsel + 473,1,1)
	nTotal = seed_sow[1] + seed_sow[2] + seed_sow[3] + seed_sow[4] + seed_sow[5] + seed_sow[6]
	if ( GetCash() >= on_pay ) then
		if ( nTotal >= 6 and CalcEquiproomItemCount(4,487,1,1)>=1 ) then
			Pay ( on_pay )
			nTimes = 6
			for s = 1, 6 do
				if ( seed_sow[s] >= nTimes ) then
						ConsumeEquiproomItem(nTimes,4,nsel + 467 + s,1,1)
					break
				else
					nTimes = nTimes - seed_sow[s]
						ConsumeEquiproomItem(seed_sow[s],4,nsel + 467 + s,1,1)
				end
			end
			ConsumeEquiproomItem(1,4,487,1,1)
			AddItem(6,1,nsel1 + 142,1,0,0,0)
			Talk(1,"","Chúc mừng bạn ươm hạt thành công! Mau cùng với bằng hữu nuôi dưỡng hạt quý này! Sẽ nhận được nhiều quà tặng Giáng sinh!")
			Msg2Player("Bạn nhận được 1 hạt"..seed_name[nsel1 + 1].."Hạt ")
		else
			Talk(1,"","Xin lỗi! Kiểm tra lại kỹ xem! Cần 6 viên "..crystal_name[nsel1 + 1].."Băng tinh và 1 hạt Giáng Sinh mới có thể ươm")
		end
	else
		Talk(1,"","Xin lỗi! Tiền không đủ! Hãy về lấy thêm đi!")
	end
end





------------------------浇灌种子结束-------------------------
function no()
	Talk(1,"","Cảm ơn ngươi còn nhớ đến ta! Chúc giáng sinh vui vẻ!")
end