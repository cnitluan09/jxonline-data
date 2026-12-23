--国情徽章
--by 小浪多多
--2007-08-8
TASK_EXP = 1832;					--经验变量，最多4E,不叠加
TASK_TOP_EXP = 400000000;	--最多可得经验
TASK_GET_EXP = 2091945;		--一次获得经验
TASK_LEVEL = 50						--等级限制
TASK_DATE_END = 07092324--使用截至时间
function main(sel)
	nDate = tonumber(GetLocalDate("%y%m%d%H"))
	if TASK_DATE_END < nDate then
		Talk(1,"","Thật đáng tiếc, vật phẩm này đã quá hạn sử dụng.")
		return 0
	end
	if GetLevel() < TASK_LEVEL then
		Talk(1,"","Chỉ có người chơi cấp từ 50 trở lên mới có thể sử dụng huy chương Quốc Khánh.")
		return 1
	end
	local nexp = GetTask(TASK_EXP);
	local addexp = TASK_GET_EXP;
	if nexp >= TASK_TOP_EXP then
		Talk(1,"","Chỉ có thể nhận được tối đa 400 triệu điểm kinh nghiệm!!!")
		return 1
	end
	
	if nexp + addexp > TASK_TOP_EXP then
		addexp = TASK_TOP_EXP - nexp ;
		SetTask(TASK_EXP,TASK_TOP_EXP);
	else
		SetTask(TASK_EXP,tonumber(nexp+addexp));
	end
	
	AddOwnExp(addexp);
	Msg2Player(format("Bạn nhận được %d điểm kinh nghiệm.",addexp));
	WriteLog(format("[GuoQingHuiZhang]\t Date:%s\t Account:%s\t Name:%s\t Effect:GetExp %s",GetLocalDate("%y-%m-%d %H:%M:%S"),GetAccount(),GetName(),addexp));
		
end