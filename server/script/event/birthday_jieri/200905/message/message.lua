-- 越南资料片生日活动
Include("\\script\\event\\birthday_jieri\\200905\\class.lua");
Include("\\script\\lib\\awardtemplet.lua")
tbBirthday0905_msg_award =
{
	[1]	= {szName="Bá Vương Thương", tbProp={6, 1, 2071, 1, 0, 0}, nCount = 2},
	[2]	= {szName="Bá Vương Thương", tbProp={6, 1, 2071, 1, 0, 0}, nCount = 1},
	[3]	= {szName="Bá Vương Thương", tbProp={6, 1, 2071, 1, 0, 0}, nCount = 1},
	[4]	= {szName="Thiên Tàn Đao", tbProp={6, 1, 2072, 1, 0, 0}, nCount = 1},
	[5]	= {szName="Thiên Tàn Đao", tbProp={6, 1, 2072, 1, 0, 0}, nCount = 2},
	[6]	= {szName="Thiên Tàn Đao", tbProp={6, 1, 2072, 1, 0, 0}, nCount = 3},
	[7]	= {szName="Hạ Nhật Cung", tbProp={6, 1, 2073, 1, 0, 0}, nCount = 1 },
	[8]	= {szName="Hạ Nhật Cung", tbProp={6, 1, 2073, 1, 0, 0}, nCount = 1},
};
tbBirthday0905_msg_tskgoal =
{
	500, 6,100,100,1,1,2,100,
};

function birthday0905_settask_message(nIdx)
	if (nIdx == 0) then
		return
	end
	
	if (GetLevel() < 120) then
		Say("Dịch Quan: Đại hiệp chưa đủ điều kiện để nhận nhiệm vụ này", 0);
		return
	end
	
	local ndate 	= tonumber(GetLocalDate("%y%m%d"));
	local ntskid 	= GetTask(tbBirthday0905.tbTask.tsk_msg_curtsk);
	local ntskdate	= GetTask(tbBirthday0905.tbTask.tsk_msg_date+nIdx); 
	if (ntskid == 0) then
		if (ntskdate ~= ndate) then
			Say("Dịch Quan: Đại hiệp hãy cố gắng vượt qua thử thách này!", 0);
			SetTask(tbBirthday0905.tbTask.tsk_msg_curtsk, nIdx);
		else
			Say("Dịch Quan: Đại hiệp đã hoàn thành đủ số lượng nhiệm vụ trong ngày hôm nay rồi. Ngày sau hãy quay lại nhé.", 0);
		end
	else
		if (ntskid == nIdx) then
			Say("Dịch Quan: Đại hiệp đã nhận nhiệm vụ này rồi.", 0);
		else
			Say("Dịch quan: Một lần chỉ  có thể nhận được 1 nhiệm vụ tín sứ.", 0);
		end
	end
end

function birthday0905_gettask_message(nIdx)
	local ndate 	= tonumber(GetLocalDate("%y%m%d"));
	local ntskid 	= GetTask(tbBirthday0905.tbTask.tsk_msg_curtsk);
	local ntskdate	= GetTask(tbBirthday0905.tbTask.tsk_msg_date+nIdx); 
	local ntskcount	= GetTask(tbBirthday0905.tbTask.tsk_msg_needcount);
	if (ntskid ~= nIdx) then
		Say("Dịch quan: Ngươi vẫn chưa nhận nhiệm vụ này.", 0);
		return
	end
	
	if (ntskcount < tbBirthday0905_msg_tskgoal[nIdx]) then
		Say("Dịch Quan: Ngươi không đủ sức mạnh và lòng tin để vượt qua thử thách này sao?", 0);
		return
	end
	
	if (CalcFreeItemCellCount() < 10) then
		Say("Dịch quan: Để bảo đảm sự an toàn cho vật phẩm, xin mời hãy để hành trang thừa 10 ô trống.", 0);
		return
	end
	
	SetTask(tbBirthday0905.tbTask.tsk_msg_curtsk, 0);
	SetTask(tbBirthday0905.tbTask.tsk_msg_date + nIdx, ndate);
	SetTask(tbBirthday0905.tbTask.tsk_msg_needcount, 0);
	Say("Dịch Quan: Làm tốt lắm, đây là phần thưởng xứng đáng dành cho đại hiệp!", 0);
	tbAwardTemplet:GiveAwardByList(tbBirthday0905_msg_award[nIdx], "Hoat dong SNVLTK_Phan thuong nhiem vu tin su")
end

function birthday0905_cancel_message()
	local ntsk 	= tbBirthday0905.tbTask.tsk_msg_curtsk;
	if (GetTask(tbBirthday0905.tbTask.tsk_msg_curtsk) == 0) then
		Say("Dịch quan: Hiện tại đại hiệp vẫn chưa nhận nhiệm vụ mà!", 0);
		return
	end
	SetTask(tbBirthday0905.tbTask.tsk_msg_curtsk, 0)
	SetTask(tbBirthday0905.tbTask.tsk_msg_needcount, 0);
	Say("Dịch quan: Đại hiệp đã hủy bỏ thành công nhiệm vụ hiện tại!", 0);
end