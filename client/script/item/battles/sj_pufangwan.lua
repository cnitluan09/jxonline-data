Include( "\\script\\item\\checkmapid.lua" )

function EatMedicine()
	AddSkillState( 473, 5, 0,3240);
	Msg2Player("Bạn được 1 viên Phổ Phòng hoàn");
end