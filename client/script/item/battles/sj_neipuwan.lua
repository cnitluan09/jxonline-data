Include( "\\script\\item\\checkmapid.lua" )

function EatMedicine()
	AddSkillState( 479, 10, 0, 3240);
	Msg2Player("Bạn được 1 viên Nội Phổ hoàn");
end