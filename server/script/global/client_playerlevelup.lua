--Creator:yfeng
--Date:2004-9-6
--Comm:客户端升级提示信息

STRTAB_LEVELUP={
	[2]=		"Chúc mừng bạn đã lên cấp 2, bạn đã có thể đi tìm Võ sư để học Khinh công",
	[5]=		"Chúc mừng bạn đã lên đến cấp 5! Bạn đã có thể đi xem thế giới bên ngoài rồi!.",
	[10]=	"Chúc mừng bạn đã lên đến cấp 10! Bạn đã có thể gia nhập môn phái, PK với người khác, tham gia bất cứ hoạt động nào của Võ lâm!",
	[20]=	"Chúc mừng bạn đã lên đến cấp 20! Bây giờ bạn đã có thể tìm người tâm đầu ý hợp để kết bạn trăm năm, hoặc tiếp tục con đường giang hồ của mình",
	[30]=	"Chúc mừng bạn đã lên đến cấp 30!Hãy quay về môn phái, có rất nhiều nhiệm vụ trông chờ bạn!",
	[40]=	"Chúc mừng bạn đã lên đến cấp 40! Bạn đã có thể  tham gia chiến trường Tống  Kim. Đừng quên quay về môn phái, có rất nhiều nhiệm vụ trông chờ bạn!",
	[50]=	"Chúc mừng bạn đã lên đến cấp 50! Bạn đã có thể đi đảo Tẩy Tủy, nơi đó bạn có vô số lần thử nghiệm hiệu quả tẩy điểm của mình/ hoặc đến Đào hoa đảo để thưởng chứ? cháo Lạp Bát tăng kinh nghiệm! Các thuyền phu và Xa phu đều có thể đưa bạn đi! Nhớ về môn phái làm nhiệm vịu xuất sư để học được tuyệt kỹ trấn phái",
	[60]=	"Bạn có thể nhận nhiệm vụ Hồi sư, hoàn thành sẽ học được tuyệt học trấn phái! ",
}

function main(lvl)
	Uworld1001 = nt_getTask(1001)
	Uworld1002 = nt_getTask(1002)
	Uworld1003 = nt_getTask(1003)
	if ( GetLevel() == 30 ) then
		if ( Uworld1001 == 60 ) and ( Uworld1002 == 60 ) and ( Uworld1003 == 108) then
			nt_setTask(1001,80)
			nt_setTask(1002,80)
			nt_setTask(1003,109)
			SendTaskOrder("Bạn đồng thời nhận được nhiệm vụ chính, trung, tà cấp 30.")
		elseif ( Uworld1001 == 60 ) and ( Uworld1002 == 60 )  then
			nt_setTask(1001,80)
			nt_setTask(1002,80)
			SendTaskOrder("Bạn đồng thời nhận được nhiệm vụ chính phái, trung lập cấp 30.")
		elseif ( Uworld1001 == 60 ) and ( Uworld1003 == 108)  then
			nt_setTask(1001,80)
			nt_setTask(1003,109)
			SendTaskOrder("Bạn đồng thời nhận được nhiệm vụ chính phái, tà phái cấp 30 ")
		elseif ( Uworld1002 == 60 ) and ( Uworld1003 == 108)  then
			nt_setTask(1002,80)
			nt_setTask(1003,109)
			SendTaskOrder("Bạn đồng thời nhận được nhiệm vụ trung lập, tà phái cấp 30.")
		elseif ( Uworld1001 == 60 ) then
			nt_setTask(1001,80)
			SendTaskOrder("Bạn nhận được nhiệm vụ chính phái cấp 30.")
		elseif ( Uworld1002 == 60 ) then
			nt_setTask(1002,80)
			SendTaskOrder("Bạn nhận được nhiệm vụ trung lập cấp 30.")
		elseif ( Uworld1003 == 108) then
			nt_setTask(1003,109)
			SendTaskOrder("Bạn nhận được nhiệm vụ tà phái cấp 30.")
		end
	elseif ( GetLevel() == 40 ) then
		if ( Uworld1001 == 130 ) and ( Uworld1002 == 110 ) and ( Uworld1003 == 208 ) then
			nt_setTask(1001,150)
			nt_setTask(1002,130)
			nt_setTask(1003,209)
			SendTaskOrder("Bạn đồng thời nhận được nhiệm vụ chính, trung, tà cấp 40")
		elseif ( Uworld1001 == 130 ) and ( Uworld1002 == 110 )  then
			nt_setTask(1001,150)
			nt_setTask(1002,130)
			SendTaskOrder("Bạn đồng thời nhận được nhiệm vụ chính, trung cấp 40.")
		elseif ( Uworld1001 == 130 ) and ( Uworld1003 == 208 )  then
			nt_setTask(1001,150)
			nt_setTask(1003,209)
			SendTaskOrder("Bạn đồng thời nhận được nhiệm vụ chính, tà  cấp 40")
		elseif ( Uworld1002 == 110 ) and ( Uworld1003 == 208 )  then
			nt_setTask(1002,130)
			nt_setTask(1003,209)
			SendTaskOrder("Bạn đồng thời nhận được nhiệm vụ trung, tà cấp 40.")
		elseif ( Uworld1001 == 130 ) then
			nt_setTask(1001,150)
			SendTaskOrder("Bạn nhận dược nhiệm vụ chính phái cấp 40.")
		elseif ( Uworld1002 == 110 ) then
			nt_setTask(1002,130)
			SendTaskOrder("Bạn nhận được nhiệm vụ trung lập cấp 40.")
		elseif ( Uworld1003 == 208 ) then
			nt_setTask(1003,209)
			SendTaskOrder("Bạn nhận được nhiệm vụ tà phái cấp 40.")
		end
	elseif ( GetLevel() == 50 ) then
		if ( Uworld1001 == 200 ) and ( Uworld1002 == 180 ) and ( Uworld1003 == 328) then
			nt_setTask(1001,220)
			nt_setTask(1002,200)
			nt_setTask(1003,329)
			SendTaskOrder("Bạn đồng thời nhận được nhiệm vụ chính, trung, tà cấp 50")
		elseif ( Uworld1001 == 200 ) and ( Uworld1002 == 180 )  then
			nt_setTask(1001,220)
			nt_setTask(1002,200)
			SendTaskOrder("Bạn đồng thời nhận được nhiệm vụ chính phái, trung lập  cấp 50")
		elseif ( Uworld1001 == 200 ) and ( Uworld1003 == 328 )  then
			nt_setTask(1001,220)
			nt_setTask(1003,329)
			SendTaskOrder("Bạn đồng thời nhận được nhiệm vụ chính phái, tà phái cấp 50")
		elseif ( Uworld1002 == 180 ) and ( Uworld1003 == 328 )  then
			nt_setTask(1002,200)
			nt_setTask(1003,329)
			SendTaskOrder("Bạn đồng thời nhận được nhiệm vụ trung lập, tà phái cấp 50")
		elseif ( Uworld1001 == 200 ) then
			nt_setTask(1001,220)
			SendTaskOrder("Bạn nhận được nhiệm vụ chính phái cấp 50")
		elseif ( Uworld1002 == 180 ) then
			nt_setTask(1002,200)
			SendTaskOrder("Bạn nhận được nhiệm vụ trung lập cấp 50")
		elseif ( Uworld1003 == 328 ) then
			nt_setTask(1003,329)
			SendTaskOrder("Bạn nhận được nhiệm vụ tà phái cấp 50")
		end
	elseif ( GetLevel() == 60 ) then
		if ( Uworld1001 == 270 ) and ( Uworld1002 == 240 ) and ( Uworld1003 == 408 ) then
			nt_setTask(1001,290)
			nt_setTask(1002,260)
			nt_setTask(1003,409)
			SendTaskOrder("Bạn đồng thời nhận được nhiệm vụ chính, trung, tà cấp 50")
		elseif ( Uworld1001 == 270 ) and ( Uworld1002 == 240 )  then
			nt_setTask(1001,290)
			nt_setTask(1002,260)
			SendTaskOrder("Bạn đồng thời nhận được nhiệm vụ chính phái, trung lập  cấp 50")
		elseif ( Uworld1001 == 270 ) and ( Uworld1003 == 408 )  then
			nt_setTask(1001,290)
			nt_setTask(1003,409)
			SendTaskOrder("Bạn đồng thời nhận được nhiệm vụ chính phái, tà phái cấp 50")
		elseif ( Uworld1002 == 240 ) and ( Uworld1003 == 408 )  then
			nt_setTask(1002,260)
			nt_setTask(1003,409)
			SendTaskOrder("Bạn đồng thời nhận được nhiệm vụ trung lập, tà phái cấp 50")
		elseif ( Uworld1001 == 270 ) then
			nt_setTask(1001,290)
			SendTaskOrder("Bạn nhận được nhiệm vụ chính phái cấp 50")
		elseif ( Uworld1002 == 240 ) then
			nt_setTask(1002,260)
			SendTaskOrder("Bạn nhận được nhiệm vụ trung lập cấp 50")
		elseif ( Uworld1003 == 408 ) then
			nt_setTask(1003,409)
			SendTaskOrder("Bạn nhận được nhiệm vụ tà phái cấp 50")
		end
	else
		return Msg2Player(STRTAB_LEVELUP[lvl])
	end
end
