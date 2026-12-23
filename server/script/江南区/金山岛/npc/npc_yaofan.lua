-- 西山屿 职能 药贩
-- By: li_xin(2005-01-27)

function main()
	Say("Tây Sơn Tự là nơi dễ ra khó vào. Nếu muốn sống lâu hơn trên đó, hãy mua một ít thuốc của ta đi!", 2, "Giao dịch/yes", "Không giao dịch/no")
end;

function yes()
	Sale(100);  			--弹出交易框
end;

function no()
end;
