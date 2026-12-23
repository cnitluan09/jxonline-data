Include([[\script\missions\springfestival\festival_head.lua]]);

function OnMagicAttrib()
    local nOldPlayer = PlayerIndex;
    
    local nAttackTimes = GetTask(TK_FE_ATTACKED_TIMES) + 1;
    
    local idx = GetLastDamageNpc();
    local nHurtPlayer = NpcIdx2PIdx(idx);
    
    PlayerIndex = nHurtPlayer;
    
    if (GetTask(TK_FE_GROUPID) <= FE_SMALLMAPCOUNT) then
        SetTask(TK_FE_COUNT_ONETIME, GetTask(TK_FE_COUNT_ONETIME) + 1);
        Msg2Player("Bạn đánh trúng "..FE_ANIMALNAME..GetTask(TK_FE_COUNT_ONETIME).."lần!");
    end;
    
    PlayerIndex = nOldPlayer;
    if (nAttackTimes >= 20) then
        festival_go_other_place();
        AddSkillState(673, 20, 0, 20 * 18);
        AddSkillState(309, 10, 0, 20 * 18); --不受攻击
        Msg2Player("Quái thú mỗi khi bị pháo nổ trúng 20 lần thì sẽ bị choáng trong <color=yellow>20 giây<color>!");
        nAttackTimes = 0;
    end;
    SetTask(TK_FE_ATTACKED_TIMES, nAttackTimes);
    AddSkillState(674, 15, 0, 5 * 18);
end;