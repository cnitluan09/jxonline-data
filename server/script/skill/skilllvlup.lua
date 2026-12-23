SOSkillLevelUp={}
MESSAGES={
	"Vì căn bản của [%s] bạn quá thấp, hạn chế [%s] luyện cấp.",
	"Vì căn bản của [%s] bạn quá thấp, hạn chế [%s] tăng cấp.",
	" [%s] của bạn đã đến tối đa, không thể tiếp tục thăng cấp được!"
}

--峨嵋普渡众生升级限制
function SOSkillLevelUp.Pudu_zhongsheng()
	local perSkills={{93,"Từ Hàng Phổ D"},{89,"Mộng Điệp "},{86,"Lưu Thủy "},{92,"Phật Tâm Từ Hữu"},{282,"Thanh Âm Phạn Xướng"}}
	local mainSkill = {332,"Phổ Độ Chúng Sinh "}
	local mlvl = HaveMagic(mainSkill[1]),plvl
	local i
	if(mlvl>19) then
		Msg2Player(format(MESSAGES[3],mainSkill[2]))
		return 0
	end
	for i=1,getn(perSkills) do
		plvl = HaveMagic(perSkills[i][1])
		if(plvl < 5) then
			Msg2Player(format(MESSAGES[1],perSkills[i][2],mainSkill[2]))
			return 0
		end
		if(mlvl > 15) then
			AddMagic(mainSkill[1],mlvl+1)
			AddMagicPoint(-1)
			return 1
		end
		if(plvl<mlvl+5) then
			Msg2Player(format(MESSAGES[2],perSkills[i][2],mainSkill[2]))
			return 0
		end
	end
	AddMagic(mainSkill[1],mlvl+1)
	AddMagicPoint(-1)
	return 1
end

--唐门乱环击升级限制
function SOSkillLevelUp.Luanhuan_ji()
	local perSkills={{347,"Địa Diệm Hỏa "},{303,"Độc Thích Cốt "},{343,"Xuyên Tâm Thích "},{345,"Hàn Băng Thích "},{349,"Lôi Kích Thuật "}}
	local mainSkill = {351,"Loạn Hoàn Kích"}
	local mlvl = HaveMagic(mainSkill[1]),plvl
	local i
	if(mlvl>19) then
		Msg2Player(format(MESSAGES[3],mainSkill[2]))
		return 0
	end
	for i=1,getn(perSkills) do
		plvl = HaveMagic(perSkills[i][1])
		if(plvl < 5) then
			Msg2Player(format(MESSAGES[1],perSkills[i][2],mainSkill[2]))
			return 0
		end
		if(mlvl > 15) then
			AddMagic(mainSkill[1],mlvl+1)
			AddMagicPoint(-1)
			return 1
		end
		if(plvl<mlvl+5) then
			Msg2Player(format(MESSAGES[2],perSkills[i][2],mainSkill[2]))
			return 0
		end
	end
	AddMagic(mainSkill[1],mlvl+1)
	AddMagicPoint(-1)
	return 1
end

--五毒断筋腐骨升级限制
function SOSkillLevelUp.Duanjin_fugu()
	local perSkills={{67,"Cửu Thiên Cuồng Lôi "},{70,"Xích Diệm Thực Thiên"},{64,"Băng Lam Huyền Tinh"},{356,"Xuyên Y Phá Giáp "},{72,"Xuyên Tâm Độc Thích"}}
	local mainSkill = {390,"Đoạn Cân Hủ Cốt "}
	local mlvl = HaveMagic(mainSkill[1]),plvl
	local i
	if(mlvl>19) then
		Msg2Player(format(MESSAGES[3],mainSkill[2]))
		return 0
	end
	for i=1,getn(perSkills) do
		plvl = HaveMagic(perSkills[i][1])
		if(plvl < 5) then
			Msg2Player(format(MESSAGES[1],perSkills[i][2],mainSkill[2]))
			return 0
		end
		if(mlvl > 15) then
			AddMagic(mainSkill[1],mlvl+1)
			AddMagicPoint(-1)
			return 1
		end
		if(plvl<mlvl+5) then
			Msg2Player(format(MESSAGES[2],perSkills[i][2],mainSkill[2]))
			return 0
		end
	end
	AddMagic(mainSkill[1],mlvl+1)
	AddMagicPoint(-1)
	return 1
end

--天忍摄魂乱心升级限制
function SOSkillLevelUp.Shehun_luanxin()
	local perSkills={{136,"Hỏa Phần Liên Hoa"},{137,"ảo ảnh Phi Hồ "},{140,"Phi Hồng Vô Tích "},{364,"Bi Tô Thanh Phong "},{143,"Lịch Ma Đoạt Hồn"}}
	local mainSkill = {391,"Nhiếp Hồn Loạn Tâm "}
	local mlvl = HaveMagic(mainSkill[1]),plvl
	local i
	if(mlvl>19) then
		Msg2Player(format(MESSAGES[3],mainSkill[2]))
		return 0
	end
	for i=1,getn(perSkills) do
		plvl = HaveMagic(perSkills[i][1])
		if(plvl < 5) then
			Msg2Player(format(MESSAGES[1],perSkills[i][2],mainSkill[2]))
			return 0
		end
		if(mlvl > 15) then
			AddMagic(mainSkill[1],mlvl+1)
			AddMagicPoint(-1)
			return 1
		end
		if(plvl<mlvl+5) then
			Msg2Player(format(MESSAGES[2],perSkills[i][2],mainSkill[2]))
			return 0
		end
	end
	AddMagic(mainSkill[1],mlvl+1)
	AddMagicPoint(-1)
	return 1
end

--昆仑醉仙错骨升级限制
function SOSkillLevelUp.Zuixian_cuogu()
	local perSkills={{392,"Thúc Phược Chú "},{174,"Ki Bán phù "},{393,"Bắc Minh Đáo Hải"},{175,"Khi Hàn Ngạo Tuyết"},{90,"Mê Tung ảo ảnh"}}
	local mainSkill = {394,"Túy Tiên Tá Cốt"}
	local mlvl = HaveMagic(mainSkill[1]),plvl
	local i
	if(mlvl>19) then
		Msg2Player(format(MESSAGES[3],mainSkill[2]))
		return 0
	end
	for i=1,getn(perSkills) do
		plvl = HaveMagic(perSkills[i][1])
		if(plvl < 5) then
			Msg2Player(format(MESSAGES[1],perSkills[i][2],mainSkill[2]))
			return 0
		end
		if(mlvl > 15) then
			AddMagic(mainSkill[1],mlvl+1)
			AddMagicPoint(-1)
			return 1
		end
		if(plvl<mlvl+5) then
			Msg2Player(format(MESSAGES[2],perSkills[i][2],mainSkill[2]))
			return 0
		end
	end
	AddMagic(mainSkill[1],mlvl+1)
	AddMagicPoint(-1)
	return 1
end
