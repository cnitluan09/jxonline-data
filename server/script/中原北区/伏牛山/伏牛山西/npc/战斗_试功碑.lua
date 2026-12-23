function OnDeath()
	skill_level = HaveMagic("Dã Cầu Quyền ")
	if (skill_level >= 0) then
		if (skill_level < 10) then
			Talk(1,"","Bia luyện công một chút phản ứng cũng không có, bạn còn phải luyện nhiều hơn!")
		elseif (skill_level < 20) then
			Talk(1,"","Bia luyện công hình như có lung lay một chút, bạn luyện tập còn ít lắm!")
		elseif (skill_level < 30) then
			Talk(1,"","Bia luyện công chỉ rơi ra vài hòn đá nhỏ, bạn luyện tập vẫn chưa đủ!")
		elseif (skill_level < 40) then
			Talk(1,"","Bia luyện côngbị bạn đánh thủng một lỗ lớn, quyền pháp của bạn đã có một thành tựu!")
		else
			Talk(1,"","<color=red>Xin chúc mừng! Bia luyện công bị đánh nát thành từng mảnh, quyền pháp của bạn đã luyện thành!<color>")
		end
	end
end;
