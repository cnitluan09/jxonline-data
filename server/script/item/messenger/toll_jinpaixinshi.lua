-------------------------------------------------------------------------
-- FileName		:	toll_jinpaixinshi.lua
-- Author		:	xiaoyang
-- CreateTime	:	2005-08-16 15:28:15
-- Desc			:  	信使任务金牌右键触发脚本
-------------------------------------------------------------------------
Include("\\script\\task\\newtask\\newtask_head.lua")

function main(itemindex)
	local paramvalue = GetItemParam(itemindex, 1)
	if ( paramvalue >= 5 ) then
		Msg2Player("Xin lỗi! Tín sứ lệnh - Vàng của bạn sử dụng quá 5 lần đã bị hủy hoại.")
	elseif ( nt_getTask(1206) < 4 ) then
		Msg2Player("Xin lỗi! Bạn chưa nhận được danh hiệu Tín sứ lệnh - Vàng nên không thể sử dụng được. Hãy đến chỗ Dịch Quan nhận danh hiệu này, cám ơn!")
		return 1
	else
		if ( SetSpecItemParam(itemindex, 1, paramvalue+1) == 1 ) then
			SyncItem(itemindex)
			local Realvalue = 5 - GetItemParam(itemindex, 1)
			Msg2Player("Tín sứ lệnh - Vàng của bạn sau khi sử dụng phục hồi 25 điểm âm trong 1 giờ. Hiện tại còn sử dụng được"..Realvalue.." lần.")
		end
		
		if ( GetSeries() == 0 ) then --金系人物被火克 ，631-635，金木水火土
			AddSkillState( 545, 1, 1, 64800)
			AddSkillState( 634, 4, 1, 64800)
		elseif ( GetSeries() == 1 ) then --木系人物被金克
			AddSkillState( 545, 1, 1, 64800)
			AddSkillState( 631, 4, 1, 64800)
		elseif ( GetSeries() == 2 ) then --水系人物被土克
			AddSkillState( 545, 1, 1, 64800)
			AddSkillState( 635, 4, 1, 64800)
		elseif ( GetSeries() == 3 ) then --火系人物被水克
			AddSkillState( 545, 1, 1, 64800)
			AddSkillState( 633, 4, 1, 64800)
		elseif ( GetSeries() == 4 ) then --土系人物被木克
			AddSkillState( 545, 1, 1, 64800)	
			AddSkillState( 632, 4, 1, 64800)				
		end
		
		return 1
	end
end

function GetDesc( nItem )
	local szDesc;
	local nIssueID, nIDCount;
	local  nPayMonth1
	local nPayMonth1 = GetItemParam( nItem, 1 )
	local Realvalue = 5 - nPayMonth1
	
	szDesc = ""
	szDesc = szDesc..format( "Tín sứ lệnh - Vàng của bạn sau khi sử dụng phục hồi 25 điểm âm trong 1 giờ. Hiện tại còn sử dụng được"..Realvalue.." lần.");
	return szDesc;
end