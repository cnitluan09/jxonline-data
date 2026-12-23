-- 西山屿船夫

function main()
	Say("Ngươi muốn ngồi thuyền đến Dương Châu àh? 500 lượng!", 2, "Được thôi! Đi nào!/toyangzhou", "Không ngồi thuyền đâu/no");
end

function toyangzhou()
	if( GetCash() >= 500 ) then
		NewWorld( 80,1369,3369 );
		DisabledUseTownP(0)	-- 不限制其离开西山屿返回扬州后使用回城符
		SetFightState(1);
		Pay( 500 );
	else
		Talk( 1,"","Không tiền không thể lên thuyền!");
	end
end

function no()
end