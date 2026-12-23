Include( "\\script\\item\\checkmapid.lua" )

function EatMedicine()
	AddSkillState( 488, 5, 0, 3240);
	Msg2Player("Bạn được 1 viên Trường Mệnh hoàn");
end