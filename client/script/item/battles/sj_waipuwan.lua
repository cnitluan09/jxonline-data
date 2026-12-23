Include( "\\script\\item\\checkmapid.lua" )

function EatMedicine()
	AddSkillState( 487, 5, 0, 3240);
	Msg2Player("Bạn được 1 viên Ngoại Phổ hoàn");
end