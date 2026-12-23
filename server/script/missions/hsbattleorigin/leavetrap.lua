Include("\\script\\missions\\cs竞技场\\演武场head.lua");
function main()
	SetCurCamp(GetCamp());
	SetFightState(1);
	SetRevPos(99,43);
	NewWorld(GetLeavePos());
end;