-- 结拜的和尚
-- By: Dan_Deng(2003-08-22)

function main(sel)
	if (GetTeamSize() > 1) and (IsCaptain() == 1) then			-- 只有队长才能启动结拜
		Talk(1,"Wswear_select", 11374)
	else
		Talk(1,"", 11375)
	end
end;

function Wswear_select()
	if (GetSex() == 0) then
		P_sex = "Thiếu hiệp"
	else
		P_sex = "Nữ hiệp"
	end
	Say("Tịnh Đốc Thiền Sư: Nói hay lắm! Chỉ cần"..P_sex.."đóng 3000 lượng để sửa tượng Phật, mọi chuyện đều dễ nói.",2,"Quyên 3000 lượng. /Wswear_yes","Không cần!/Wswear_no")
end;

function Wswear_yes()
	if (GetCash() >= 3000) then
		if(SwearBrother(GetTeam()) == 1)then
			Pay(3000)
			Msg2Team("Chúc mừng hai vị đã kết nghĩa Kim Lan. ")
		else
			Msg2Team("Trong nhóm có tồn tại quan hệ phu thê, việc kết bái thất bại. ")
		end
	else
		Talk(1,"", 11376)
	end
end;

function Wswear_no()
end;
