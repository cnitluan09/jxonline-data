function main()
	Say("<#11423>", 4, "<#11424>/ChangeCamp", "<#11425>/ChangeCamp", "<#11426>/ChangeCamp", "<#11427>/OnCancel");
end;

function ChangeCamp(nSel)
	SetFightState(1)
	if (nSel == 0) then 
		SetCurCamp(1)
	elseif (nSel == 1) then 
		SetCurCamp(2)
	else
		SetCurCamp(4)
	end;
end;

function OnCancel()
end;