Include( "\\script\\item\\checkmapid.lua" )

function EatMedicine()
	AddSkillState( 494, 50, 0, 3240);
	Msg2Player("Bạn được 1 viên Cao Thiểm hoàn");
end