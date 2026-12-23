-- by yfeng

if not BAN_HEAD then
	Include("\\script\\global\\ban.lua")
end

function main(itemIdx)
	local mapid,_,_ = GetWorldPos()
	if(checkSJMaps(mapid)) then
		Msg2Player("Trong chiến trường Tống Kim không thể sử dụng Đại Bảo hoàn.")
		return 1
	end
	local _,_,detail = GetItemProp(itemIdx)
	if(detail == 218) then --攻速丸
		AddSkillState(511,15,1,18*180)
		return 0
	end
	if(detail == 219) then --跑速丸
		AddSkillState(512,15,1,18*180)
		return 0
	end
	if(detail == 220) then --普防丸
		AddSkillState(513,20,1,18*180)
		return 0
	end
	if(detail == 221) then --毒防丸
		AddSkillState(514,20,1,18*180)
		return 0
	end
	if(detail == 222) then --冰防丸
		AddSkillState(515,20,1,18*180)
		return 0
	end
	if(detail == 223) then --火防丸
		AddSkillState(516,20,1,18*180)
		return 0
	end
	if(detail == 224) then --雷防丸
		AddSkillState(517,20,1,18*180)
		return 0
	end
	if(detail == 225) then --减伤丸
		AddSkillState(518,20,1,18*180)
		return 0
	end
	if(detail == 226) then --减晕丸
		AddSkillState(519,20,1,18*180)
		return 0
	end
	if(detail == 227) then --减毒丸
		AddSkillState(520,20,1,18*180)
		return 0
	end
	if(detail == 228) then --减冰丸
		AddSkillState(521,20,1,18*180)
		return 0
	end
	if(detail == 229) then --普攻丸
		AddSkillState(522,10,1,18*180)
		return 0
	end
	if(detail == 230) then --毒攻丸
		AddSkillState(523,10,1,18*180)
		return 0
	end
	if(detail == 231) then --冰攻丸
		AddSkillState(524,10,1,18*180)
		return 0
	end
	if(detail == 232) then --火攻丸
		AddSkillState(525,10,1,18*180)
		return 0
	end
	if(detail == 233) then --雷攻丸
		AddSkillState(526,10,1,18*180)
		return 0
	end
	if(detail == 234) then --长命丸
		AddSkillState(527,10,1,18*180)
		return 0
	end
	if(detail == 235) then --长内丸
		AddSkillState(528,10,1,18*180)
		return 0
	end

end

function GetDesc(itemIdx)
	local _,_,detail = GetItemProp(itemIdx)
	if(detail == 218) then --攻速丸
		return "<color=blue>Trong 3 phút:\n Tốc độ xuất chiêu ngoại công: tăng 30%\n Tốc độ xuất chiêunội công: Tăng 30%<color>"
	end
	if(detail == 219) then --跑速丸
		return "<color=blue>Trong 3 phút:\n Tốc độ di chuyển: Tăng 30%<color>"
	end
	if(detail == 220) then --普防丸
		return "<color=blue>Trong 3 phút:\n Phòng vật lý: Tăng 40%<color>"
	end
	if(detail == 221) then --毒防丸
		return "<color=blue>Trong 3 phút:\n Kháng độc: Tăng 40%<color>"
	end
	if(detail == 222) then --冰防丸
		return "<color=blue>Trong 3 phút:\n Kháng băng: Tăng 40%<color>"
	end
	if(detail == 223) then --火防丸
		return "<color=blue>Trong 3 phút:\n Kháng hỏa: Tăng 40%<color>"
	end
	if(detail == 224) then --雷防丸
		return "<color=blue>Trong 3 phút:\n Kháng lôi: Tăng 40%<color>"
	end
	if(detail == 225) then --减伤丸
		return "<color=blue>Trong 3 phút:\n Thời gian bị thương: Giảm 40%<color>"
	end
	if(detail == 226) then --减晕丸
		return "<color=blue>Trong 3 phút:\n Thời gian choáng: Giảm 40%<color>"
	end
	if(detail == 227) then --减毒丸
		return "<color=blue>Trong 3 phút:\n Thời gian trúng độc: Giảm 40%<color>"
	end
	if(detail == 228) then --减冰丸
		return "<color=blue>Trong 3 phút:\n Thời gian làm chậm: Giảm 40%<color>"
	end
	if(detail == 229) then --普攻丸
		return "<color=blue>Trong 3 phút:\n Sát thương vật lý hệ ngoại công: Tăng 200%\n Sát thương vật lý hệ nội công: Tăng 100 điểm<color>"
	end
	if(detail == 230) then --毒攻丸
		return "<color=blue>Trong 3 phút:\n Độc sát hệ ngoại công: Tăng 10 điểm/lần\n Độc sát hệ nội công: Tăng 10 điểm/lần<color>"
	end
	if(detail == 231) then --冰攻丸
		return "<color=blue>Trong 3 phút:\n Băng sát hệ ngoại công: Tăng 100 điểm\n Băng sát hệ nội công: Tăng 100 điểm<color>"
	end
	if(detail == 232) then --火攻丸
		return "<color=blue>Trong 3 phút:\n Hỏa sát hệ ngoại công: Tăng 100 điểm\n Hỏa sát hệ nội công: Tăng 100 điểm<color>"
	end
	if(detail == 233) then --雷攻丸
		return "<color=blue>Trong 3 phút:\n Lôi sát ngoại công: Tăng 100 điểm\n Lôi sát nội công: Tăng 100 điểm<color>"
	end
	if(detail == 234) then --长命丸
		return "<color=blue>Trong 3 phút:\n Sinh lực lớn nhất: Tăng 1000 điểm<color>"
	end
	if(detail == 235) then --长内丸
		return "<color=blue>Trong 3 phút:\n Nội lực lớn nhất: Tăng 1000 điểm<color>"
	end

end
