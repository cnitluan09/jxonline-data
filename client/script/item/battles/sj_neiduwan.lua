Include( "\\script\\item\\checkmapid.lua" )

function EatMedicine()
	AddSkillState( 480, 5, 0, 3240);
	Msg2Player("Bạn được 1 viên Nội Độc hoàn");
end