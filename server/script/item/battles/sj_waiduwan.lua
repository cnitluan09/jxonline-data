Include( "\\script\\item\\checkmapid.lua" )

function EatMedicine()
	AddSkillState( 485, 5, 0, 3240);
	Msg2Player("Bạn được 1 viên Ngoại Độc hoàn");
end