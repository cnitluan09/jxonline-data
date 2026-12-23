--description: 汴京府铁塔一层宝箱 天忍教50级任务
--author: yuanlan	
--date: 2003/5/19
-- Update: Dan_Deng(2003-08-14)

function main()
	UTask_tr = GetTask(4);
	UTask_trsub01 = GetTask(21)
	if (UTask_tr == 50*256+20) and (HaveItem(160) == 1) then
		DelItem(160)
		if (GetBit(UTask_trsub01,1) == 0) then
			UTask_trsub01 = SetBit(UTask_trsub01,1,1)
			SetTask(21, UTask_trsub01)
			AddNote("Mở được cơ quan thứ nhất ")
			Msg2Player("Mở tượng Bảo rương ở tầng thứ nhất, mở được cơ quan thứ nhất ")
			if (UTask_trsub01 == 7) then 			-- bin: 100 + 010 + 001
				Talk(1,"","Bạn đã phá được cơ quan tầng 3, cứu được Phụng Hấp Như.")
				Msg2Player("Bạn đã phá được cơ quan tầng 3, cứu được Phụng Hấp Như.")
				SetTask(4, 50*256+50)
				AddNote("Cả ba cơ quan đều đã mở, cứu được Phụng Hấp Như ")
			end
		else
			Talk(1,"","Cơ quan đã mở ra")
		end
	elseif (UTask_tr == 50*256+20) and (GetBit(UTask_trsub01,1) == 1) then
		Talk(1,"","Cơ quan đã mở ra")
	elseif (UTask_tr == 50*256+50)  then
		Talk(1,"","Cơ quan đã mở ra")
	else
		Talk(1,"","Không có chìa khóa thì không thể mở được cơ quan này ")
	end
end;
