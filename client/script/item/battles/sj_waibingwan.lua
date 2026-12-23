Include( "\\script\\item\\checkmapid.lua" )

function EatMedicine()
	AddSkillState( 486, 10, 0, 3240);
	Msg2Player("Bạn được 1 viên Ngoại Băng hoàn");
end