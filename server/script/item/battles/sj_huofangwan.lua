Include( "\\script\\item\\checkmapid.lua" )

function EatMedicine()
	AddSkillState( 476, 5, 0,3240);
	Msg2Player("Bạn được 1 viên Hỏa Phòng hoàn");
end