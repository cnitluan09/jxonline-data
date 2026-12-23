function InitMission()
	SetMissionV(1,1);--允许报名了
end;

function RunMission()

end;

function EndMission()
	for i = 1, 20 do 
		SetMissionV(i , 0);
	end;
	GameOver();
end;

function OnLeave(RoleIndex)
	PlayerIndex = RoleIndex;
	str2 = GetName().."<#26550>";
	SetLogoutRV(0);
	SetCreateTeam(1);
	SetDeathScript("");--设置死亡脚本为空
	SetPKFlag(0)--关闭PK开关
	ForbidChangePK(0);
	Msg2MSAll(1, str2);
	SetTaskTemp(200, 0);
end;