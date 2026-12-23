function OnLeaveTong()
	Pay(GetTaskTemp(11))						-- 扣钱
	AddRepute(-1 * GetTaskTemp(12))				-- 降声望
end;
