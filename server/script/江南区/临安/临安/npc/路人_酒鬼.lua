-- 临安　路人　酒鬼
-- byÊºDan_Deng(2003-09-16)
Include("\\script\\task\\newtask\\branch\\xiepai\\branch_xiepaitasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")
function main()
	i = random(0,6)
	Uworld1059 = nt_getTask(1059)
	if ( Uworld1059 ~= 0 ) then
		branch_zuihan()
	else
		if (i == 0) then
			Talk(1,"","Tửu quỷ ta tâm nguyện lớn nhất là được uống tất cả rượu ngon của thiên hạ,chỉ cần đạt được tâm nguyện này có chết cũng cam lòng. ")
		elseif (i == 1) then
			Talk(1,"","Rượu Giang Tô, rượu Lâm An, Tây Hồ đệ nhất tửu, Thanh xuyên Hồng lạc tửu, Cửu Châu nhất dạ tửu...tất cả ta đã đều nếm qua nhưng vẫn chưa xứng là đệ nhất tửu ")
		elseif (i == 2) then
			Talk(1,"","Rượu Giang Tô, rượu Lâm An, Tây Hồ đệ nhất tửu, Thanh xuyên Hồng lạc tửu, Cửu Châu nhất dạ tửu...tất cả ta đã đều nếm qua nhưng vẫn chưa xứng là đệ nhất tửu ")
		elseif (i == 3) then
			Talk(1,"","Rượu Giang Tô, rượu Lâm An, Tây Hồ đệ nhất tửu, Thanh xuyên Hồng lạc tửu, Cửu Châu nhất dạ tửu...tất cả ta đã đều nếm qua nhưng vẫn chưa xứng là đệ nhất tửu ")
		elseif (i == 4) then
			Talk(1,"","Rượu Giang Tô, rượu Lâm An, Tây Hồ đệ nhất tửu, Thanh xuyên Hồng lạc tửu, Cửu Châu nhất dạ tửu...tất cả ta đã đều nếm qua nhưng vẫn chưa xứng là đệ nhất tửu ")
		elseif (i == 5) then
			Talk(1,"","Rượu Tôn Nghĩa thì đắng, rượu Lăng Thanh thì chua, nhưng hương thơm thì không thể chê được giống như có trăm loại cỏ thơm vậy. Bất kể là nam phụ lão ấu chỉ cần nghe mùi hương này là biết ngay Tôn Lăng tửu. Những kẻ bị tử tội được uống một vò trước khi bị chém đầu kể cũng thỏa lòng ")
		else
			Talk(1,"","Cần phải biết! Cảnh giới của mỹ tửu cũng chí cao như nhân sinh vậy. ái chà, có nói ra ngươi cũng không hiểu! ")
		end
	end
end;
