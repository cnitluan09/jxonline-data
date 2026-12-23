function main()
	Say("<#>Tổng quản khu vực chiến đấu: Để nội bộ bang hội và các bang hội tỷ thí võ nghệ với nhau, ta có thể giúp mọi người thay đổi phe phái, nhưng khi ra khỏi khu chiến đấu thì sẽ khôi phục lại như cũ, ngươi muốn tạm thời đổi phe phái không." ,5, "Phe Chính/camp1", "Phe Tà phái/camp2", "Phe Trung lập/camp3", "Khôi phục lại phe phái ban đầu/retorecamp", "Ta vẫn chưa muốn đổi./cancel");
end

function camp1()
	SetCurCamp(1);
	Msg2Player("Tạm thời đổi sang chính phái.");
end

function camp2()
	SetCurCamp(2);
	Msg2Player("Tạm thời đổi sang tà phái.");
end

function camp3()
	SetCurCamp(3);
	Msg2Player("Tạm thời đổi sang trung lập.");
end

function retorecamp()
	SetCurCamp(GetCamp())
end

function cancel()
end

