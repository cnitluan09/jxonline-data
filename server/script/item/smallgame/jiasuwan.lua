SKILLTYPE = 670;
SKILLLEVEL2 = 5;
SKILLLEVEL3 = 0;
SKILLEFECT = "Tăng tốc độ di chuyển trong 10 giây";

function main()
	AddSkillState(SKILLTYPE, SKILLLEVEL2, SKILLLEVEL3, 10 * 18); --第二个参数是技能的级别；
	Msg2Player("<#>Ngươi nhận được <color=0xB5FDD7>"..SKILLEFECT.."<color>");
end
