Include( "\\script\\item\\checkmapid.lua" )

function EatMedicine()
	AddSkillState( 495, 50, 0, 3240);
	Msg2Player("Bạn được 1 viên Cao Trung hoàn");
end