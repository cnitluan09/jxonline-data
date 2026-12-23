function main()
	local nPreservedPlayerIndex = PlayerIndex;
	local nMemCount = GetTeamSize();--队伍人数
	if nMemCount == 0 then
		Msg2Player("Bạn nhận được phần thưởng tăng đôi điểm kinh nghiệm trong 30 phút.")
		AddSkillState(440, 1, 1, 32400);
	else
		for i = 1, nMemCount do
			PlayerIndex = GetTeamMember( i );--队伍中第i个人PlayerIndex
			Msg2Player("Bạn nhận được phần thưởng tăng đôi điểm kinh nghiệm trong 30 phút.")
			AddSkillState(440, 1, 1, 32400);
		end
		PlayerIndex = nPreservedPlayerIndex;
	end
end