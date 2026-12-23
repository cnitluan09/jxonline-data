--SKILLTYPE
--SKILLLEVEL
--SKILLNAME
--SKILLDESCRIBE

Include([[\script\missions\springfestival\festival_head.lua]]);

function main()
	if (0 == itemuseplacecheck(1)) then
		return 1;
	end;
	CastSkill(SKILLTYPE, SKILLLEVEL);
	Msg2Player("Bạn đã sử dụng một <color=0xB5FDD7>"..SKILLNAME.."<color>?"..SKILLDESCRIBE);
	local nGroupId = GetTask(TK_FE_GROUPID);
	nGroupId = festival_getgroupid(nGroupId)
	Msg2MSGroup(FE_MISSIONID, "<color=0xB5FDD7>"..GetName().."<color> sử dụng <color=0xB5FDD7>"..SKILLNAME.."<color>"..SKILLDESCRIBE, nGroupId);
end;
