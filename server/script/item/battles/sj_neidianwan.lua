Include( "\\script\\item\\checkmapid.lua" )

function EatMedicine()
	AddSkillState( 483, 10, 0, 3240);
	Msg2Player("Bạn được 1 viên Nội Lôi hoàn");
end