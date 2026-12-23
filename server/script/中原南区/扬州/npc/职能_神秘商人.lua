-- 扬州　职能　神秘商人
-- By Li_Xin (2004-08-17)
-- By Ren Bin (2004-12-15) 增加千奇百怪动物秀的活动入口



Include("\\script\\global\\shenmi_chapman.lua") 
Include( "\\script\\global\\mask_ani.lua" )
Include( "\\script\\global\\weapon_ring.lua" )
Include("\\script\\event\\act2years_yn\\baibaoxiang.lua") 


function main()
	do return end
	str=
	{
		"<#> Ta từ Tây Vực xa xôi đến Trung Nguyên để thu thập Thủy Tinh, Kim Nguyên Bảo và Ngân phiếu. Ta sẵn sàng đổi các bảo vật để được những thứ đó! Khách quan có gì đổi không?",
		"<#> Trao đổi Đồ phổ vũ khí /get1",
		"<#> Mua Kỳ trân dị bảo/get2",
--		"<#>参加千奇百怪动物秀活动/hello",
--		"<#>购买圣诞节日面具/chr_buy",
--		"<#>武器换戒指/weapon_ring",
		"<#> Ta xem thử trước đã!/no",
		"<#>Ta muốn đổi bảo rương/BaiBaoXiang_Give_UI"
	};
	local ndate = tonumber(GetLocalDate("%y%m%d%H"))
	
	Say(str[1],4,str[5],str[2],str[3],str[4])
	
end;

function chr_buy()

	Say("Ta có 2 bảo vật dành cho dịp Giáng sinh này, đó là <color=red>Ông Già Noel<color> và <color=red>Thiên Sứ Giáng sinh<color>. Nếu mau riêng mỗi cái là <color=red>399 vạn lượng<color>, mua cả 2 cái chỉ có <color=red>688 vạn lượng<color>. Còn do dự gì nữa?",4,"Mua Mặt nạ Ông Già Noel (399 vạn) /mask","Mua Mặt nạ Thiên Sứ Giáng sinh (399 vạn) /mask","Mua cả 2 Mặt nạ (688 vạn) /mask_all","Để ta suy nghĩ kỹ lại xem/no")

end

function mask_all()

	on_Pay = 6880000
	if ( GetCash() >= on_Pay ) then
		Pay( on_Pay )
		AddItem(0,11,70,0,0,0,0)
		AddItem(0,11,71,0,0,0,0)
		Msg2Player("Bạn nhận được 1 bộ Mặt nạ ")
	else
		Say("Quên mang tiền à? Không sao! Ta ở đây đợi ngươi! Nhưng nhớ quay lại sớm nhé!",1,"Được!/no")
	end
end


function mask(msel)

	on_Pay = 3990000
	if ( GetCash() >= on_Pay ) then
		Pay( on_Pay )
		if ( msel == 0 ) then
			AddItem(0,11,70,0,0,0,0)
			Msg2Player("Bạn nhận được 1 Mặt nạ Ông Già Noel")
		else
			AddItem(0,11,71,0,0,0,0)
			Msg2Player("Bạn nhận được 1 Mặt nạ Thiên Sứ Giáng sinh")
		end
	else
		Say("Quên mang tiền à? Không sao! Ta ở đây đợi ngươi! Nhưng nhớ quay lại sớm nhé!",1,"Được!/no")
	end

end

function no()

end