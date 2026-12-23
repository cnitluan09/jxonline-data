-- [stripped post-SHXT] Include("\\script\\task\\150skilltask\\g_task.lua")
Include("\\script\\dailogsys\\g_dialog.lua")


Shijin2mijian=50
Mijian2babao=30
Babao2baiguo=30
Baiguo2shuijing=30
Shuijing2quyuan=3


function main()
	local nNpcIndex = GetLastDiagNpc();
	local nCurDate = tonumber(GetLocalDate("%Y%m%d%H%M"))

	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end

	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = "<npc>Mọi người đều gọi ta là Tống tẩu. "
	G_TASK:OnMessage("Thiên Nhẫn", tbDailog, "DialogWithNpc")
	tbDailog:Show()
end

function aboutluckyzongzi()
	Talk(1,"","Bánh chưng May mắn phải mất ba năm mới làm xong, ăn rồi có thể tăng vận may lên 30 điểm!  Nhưng chỉ có thể phát huy tác dụng ở nơi ăn mà thôi. Bằng hữu có muốn thử không?")
end


function listen()
	Talk(1,"talk2","Khuất Nguyên là đại công thần của Sở quốc!  Ông ta rất có năng lực làm việc,nhưng gặp sự phản đối của quý tộc, bị đày đi Nguyên tương lưu vực. Khi bị đày đi,ông viết bài thơ 'Ly tao'. Sau khi kinh đô nước Sở bị tàn phá, lòng ông lo lắng tổ quốc, sau khi viết tuyệt bút 'hoài sa' ngày 5 tháng 5,ông ôm đá chìm xuống sông Mịch la tự vẫn")
end;

function talk2()
	Talk(1,"talk3","sau khi Khuất Nguyên mất, nhân dân vô cùng tiếc thương! Thường đến bên sông Mịch La gọi hồn. Mọi người  lấy thức ăn ném xuống sông để cho tôm cua rồng cá ăn no rồi sẽ không ăn xác Khuất Nguyên! Từ đó có tục lệ làm Bánh chưng")
end;

function talk3()
	Talk(1,"","Sau này, tới ngày 5 tháng 5 hàng năm, thì có đua thuyền rồng, ăn Bánh chưng để tưởng niệm đại phu Khuất Nguyên!  Đây chính là nguồn gốc của lễ Đoan ngọ.")
end

function lucky()
	if (GetExtPoint(6) >= 32768) then	
		Talk(1,"","Bạn không thể nhận được gạo nếp may mắn! ")
--		SetExtPoint(6,0)
		WriteLog(date("%H%M%S")..": Tài khoản"..GetAccount()..", nhân vật"..GetName()..", lãnh nhận Gạo nếp may mắn thất bại! trạng thái dị thường. ")
	else
		Say("Bạn muốn nhận bao nhiêu gạo nếp may mắn! ",3,"Lấy 10 bánh chưng May Mắn. /lucky10","Lấy 1 bánh chưng May Mắn. /lucky1","Không làm gì hết/no")
	end
end

function lucky10()
	if (GetExtPoint(6) >= 10) then	
		for i=1,10 do
			AddEventItem(405)			
			PayExtPoint(6,1)
		end
		Msg2Player("Bạn nhận được 10 bánh chưng May Mắn. ")
		WriteLog(date("%H%M%S")..": Tài khoản"..GetAccount()..", nhân vật"..GetName()..", nhận được 10  gạo nếp may mắn.")
	else
		Talk(1,"","Bạn không thể nhận được nhiều gạo nếp may mắn như vậy! ")
	end
end

function lucky1()
	if (GetExtPoint(6) > 0) then
		AddEventItem(405)
		PayExtPoint(6,1)
		Msg2Player("Bạn nhận được 1 bánh chưng May Mắn. ")
		WriteLog(date("%H%M%S")..": Tài khoản"..GetAccount()..", nhân vật"..GetName()..", nhận được 1 gạo nếp may mắn.")
	else
		Talk(1,"","Bạn không thể nhận được gạo nếp may mắn! ")
	end
end

function make()
	i=GetCash()
	if (i>=2000) then
	  Say("Làm 1 cái Bánh chưng cần 2000. Khách quan cần bao nhiêu cái?",7,"Bánh chưng Nhân táo/yes1","Bánh chưng Hạt dẻ /yes2","Bánh chưng Thịt heo/yes3","Bánh chưng Thịt bò /yes4","Bánh chưng Thập cẩm/yes5","Bánh chưng May mắn /luckyzongzi","Không làm gì hết/no")
	else
	  Talk(1,"","Làm 1 cái Bánh chưng cần 2000, khách quan hình như chưa đủ tiền! ")
	end
end;

function luckyzongzi()
	if ((GetItemCountEx(394)>=1) and (GetItemCountEx(395)>=1) and (GetItemCountEx(396)>=1) and (GetItemCountEx(405)>=1) and (GetItemCountEx(397)>=1) and (GetItemCountEx(398)>=1) and (GetItemCountEx(399)>=1)) then 
		Talk(1,"","Đã làm xong rồi!  Xin hãy nhìn xem!  Bảo đảm vừa ý! ")
	  	DelItemEx(394)
	  	DelItemEx(395)
	  	DelItemEx(396)
	  	DelItemEx(405)
	  	DelItemEx(397)
	  	DelItemEx(398)
	  	DelItemEx(399)
	  	AddItem(6,0,70,1,0,0,0)
	  	Msg2Player("Bạn nhận được bánh chưng May Mắn. ")
		WriteLog(date("%H%M%S")..": Tài khoản"..GetAccount()..", nhân vật"..GetName()..", Đã làm xong bánh chưng may mắn. ")
		Pay(2000)
	else
	  	Talk(1,"","Làm Bánh chưng may mắn cần có: Táo đỏ, hạt dẻ, gạo nếp, thịt heo, lá bánh, 1 <color=red>Gạo nếp may mắn<color>. Khách quan chưa đủ vật liệu! ")
	end
end;

function yes1()
	if ((GetItemCountEx(394)>=2) and (GetItemCountEx(396)>=2) and (GetItemCountEx(397)>=2)) then
	  Talk(1,"","Đã làm xong rồi!  Xin hãy nhìn xem!  Bảo đảm vừa ý! ")
	  DelItemEx(394)
	  DelItemEx(396)
	  DelItemEx(397)
	  DelItemEx(394)
	  DelItemEx(396)
	  DelItemEx(397)
	  AddItem(1,7,0,1,0,0,0)
	  Pay(2000)
	  Msg2Player("Bạn nhận được bánh chưng táo đỏ. ")
	else
	  Talk(1,"","Làm Bánh chưng nhân táo cần có: Táo đỏ, gạo nếp và lá bánh, mỗi thứ 2 cái. Khách quan chưa đủ vật liệu! ")
	end
end;

function yes2()
	if ((GetItemCountEx(395)>=2) and (GetItemCountEx(396)>=2) and (GetItemCountEx(397)>=2)) then
	  Talk(1,"","Đã làm xong rồi!  Xin hãy nhìn xem!  Bảo đảm vừa ý! ")
	  DelItemEx(395)
	  DelItemEx(396)
	  DelItemEx(397)
	  DelItemEx(395)
	  DelItemEx(396)
	  DelItemEx(397)
	  AddItem(6,0,60,1,0,0,0)
	  Pay(2000)
	  Msg2Player("Bạn nhận được bánh chưng hạt dẻ. ")
	else
	  Talk(1,"","Làm Bánh chưng hạt dẻ cần có: hạt dẻ, gạo nếp và lá bánh, mỗi thứ 2 cái. Khách quan chưa đủ vật liệu! ")
	end
end;

function yes3()
	if ((GetItemCountEx(395)>=2) and (GetItemCountEx(396)>=2) and (GetItemCountEx(397)>=2) and (GetItemCountEx(398)>=2)) then 
	  Talk(1,"","Đã làm xong rồi!  Xin hãy nhìn xem!  Bảo đảm vừa ý! ")
	  DelItemEx(395)
	  DelItemEx(396)
	  DelItemEx(397)
	  DelItemEx(398)
	  DelItemEx(395)
	  DelItemEx(396)
	  DelItemEx(397)
	  DelItemEx(398)
	  AddItem(6,0,61,1,0,0,0)
	  Pay(2000)
	  Msg2Player("Bạn nhận được bánh chưng thịt heo. ")
	else
	  Talk(1,"","Làm Bánh chưng thịt heo cần có: hạt dẻ, thịt heo, gạo nếp và lá bánh, mỗi thứ 2 cái. Khách quan chưa đủ vật liệu! ")
	end
end;


function yes4()
	if ((GetItemCountEx(394)>=2) and (GetItemCountEx(396)>=2) and (GetItemCountEx(397)>=2) and (GetItemCountEx(399)>=2)) then 
	  Talk(1,"","Đã làm xong rồi!  Xin hãy nhìn xem!  Bảo đảm vừa ý! ")
	  DelItemEx(394)
	  DelItemEx(396)
	  DelItemEx(397)
	  DelItemEx(399)
	  DelItemEx(394)
	  DelItemEx(396)
	  DelItemEx(397)
	  DelItemEx(399)
	  AddItem(6,0,62,1,0,0,0)
	  Pay(2000)
	  Msg2Player("Bạn nhận được bánh chưng thịt bò. ")
	else
	  Talk(1,"","Làm Bánh chưng thịt heo cần có: thịt heo, Táo đỏ, gạo nếp và lá bánh, mỗi thứ 2 cái. Khách quan chưa đủ vật liệu! ")
	end
end;


function yes5()
	Say("Làm bánh cũng có lúc bị thất bại!  Khách quan đồng ý làm không?",2,"Được. /yes6","Không được. /no")
end;

function yes6()
	if ((GetItemCountEx(394)>=2) and (GetItemCountEx(395)>=2) and (GetItemCountEx(396)>=2) and (GetItemCountEx(397)>=2) and (GetItemCountEx(398)>=2) and (GetItemCountEx(399)>=2)) then 
	  i=random(1,100)
	  if (i<=30) then	
	    Talk(1,"","Đã làm xong rồi!  Xin hãy nhìn xem!  Bảo đảm vừa ý! ")
	    DelItemEx(394)
	    DelItemEx(394)
	    DelItemEx(395)
	    DelItemEx(395)
	    DelItemEx(396)
	    DelItemEx(396)
	    DelItemEx(397)
	    DelItemEx(397)
	    DelItemEx(398)
	    DelItemEx(398)
	    DelItemEx(399)
	    DelItemEx(399)
	    AddItem(6,1,63,1,0,0,0)
	    Msg2Player("Bạn nhận được bánh chưng tổng hợp ")
	    Pay(2000)
	  else
	    Talk(1,"","Ôi Xin lỗi!  Ta làm hỏng rồi! ")
	    DelItemEx(394)
	    DelItemEx(394)
	    DelItemEx(395)
	    DelItemEx(395)
	    DelItemEx(396)
	    DelItemEx(396)
	    DelItemEx(397)
	    DelItemEx(397)
	    DelItemEx(398)
	    DelItemEx(398)
	    DelItemEx(399)
	    DelItemEx(399)
	    Pay(2000)
	  end
	else
	  Talk(1,"","Làm Bánh chưng Thập cẩm cần có Táo đỏ, hạt dẻ, gạo nếp, thịt heo,thịt heo và lá bánh, mỗi thứ 2 cái. Khách quan chưa đủ vật liệu! ")
	end
end;

function skill()
	i=GetCash()
	if (i>=1000) then
	  if (GetItemCountEx(394) >= 1) then
	  		SetTaskTemp(51,394)
	  elseif (GetItemCountEx(395) >= 1) then
	  		SetTaskTemp(51,395)
	  elseif (GetItemCountEx(396) >= 1) then
	  		SetTaskTemp(51,396)
	  elseif (GetItemCountEx(397) >= 1) then
	  		SetTaskTemp(51,397)
	  elseif (GetItemCountEx(398) >= 1) then
	  		SetTaskTemp(51,398)
	  elseif (GetItemCountEx(399) >= 1) then
	  		SetTaskTemp(51,399)
	  end
	  Say("Tổ tiên ta chuyên làm bánh chưng cống nạp cho Hoàng cung nhưng truyền đến đời ta đã khác biệt rất nhiều!  Nếu khách quan đồng ý, ta có thể đem bánh chưng tổng hợp trong tay người điều chế thành bánh chưng cống nạp trong truyền thuyết, chỉ nhận 1000 ngân lượng!  Thử không?",6,"Bánh chưng Thập cẩm Mật ong/yes7","Bánh chưng Thập cẩm Bát bửu/yes8","Bánh chưng Thập cẩm Bách quả /yes9","Bánh chưng Thập cẩm Thượng hạng/yes10","Bánh chưng Thập cẩm Khuất Nguyên/yes11","Không làm gì hết/no")
	else
	  Talk(1,"","Gia công bánh này phải mất 1000 ngân lượng. Khách quan không đủ tiền rồi")
	end
end;

function yes7()
	flag=nil
	local temp=Shijin2mijian
	if ((HaveCommonItem(6,1,63)>0) and (GetTaskTemp(51) > 0)) then 
		if(GetItemCountEx(404)>0) then
			flag=1
			temp=Shijin2mijian+10
		end
		Talk(1,"","Xin hãy đợi 1 lát! ")
	    	DelItemEx(GetTaskTemp(51))
	  	i=random(1,100)
	  	if (i<=temp) then	
	    		Talk(1,"","Nghệ thuật làm bánh tổ truyền quả nhiên không tệ, ta đã hoàn thành Bánh chưng Thập cẩm mật ong")
	    		DelCommonItem(6,1,63)
	    		AddItem(6,1,64,1,0,0,0)
	    		Pay(1000)
	    		if(flag) then
	    			DelItemEx(404)
	    		end
	    		Msg2Player("Bạn nhận được bánh chưng mứt hoa quả! ")
	  	else
	    		Talk(1,"","Thất bại rồi, Bánh chưng tốt như vậy không dễ làm đâu, chỉ có thể đưa cho khách quan Bánh chưng Thập cẩm này thôi! ")
	    		Pay(1000)
	    		Msg2Player("Bạn nhận được bánh chưng tổng hợp ")
	    		if(flag) then
	    			DelItemEx(404)
	    		end
	  	end
	else
	  	Talk(1,"","làm Bánh chưng Thập cẩm mật ong cần có 1 phần Bánh chưng Thập cẩm và các nguyên liệu khác.Khách quan chưa đủ vật liệu! ")
	end
end;

function yes8()
	flag=nil
	local temp=Mijian2babao
	if ((HaveCommonItem(6,1,64)>0) and (GetTaskTemp(51) > 0)) then 
		if(GetItemCountEx(404)>0) then
			flag=1
			temp=Mijian2babao+20
		end
	  	Talk(1,"","Xin hãy đợi 1 lát! ")
	    	DelItemEx(GetTaskTemp(51))
	  	i=random(1,100)
	  	if (i<=temp) then	
	    		Talk(1,"","Nghệ thuật làm bánh tổ truyền quả nhiên không tệ, ta đã hoàn thành Bánh chưng Thập cẩm Bát bửu! ")
	    		DelCommonItem(6,1,64)
	    		AddItem(6,1,65,1,0,0,0)
	    		Pay(1000)
	    		if(flag) then
	    			DelItemEx(404)
	    		end
	    		Msg2Player("Bạn nhận được bánh chưng Bát Bửu ")
  	  	else
	    		Talk(1,"","Thất bại rồi, Bánh chưng tốt như vậy không dễ làm đâu, chỉ có thể đưa cho khách quan Bánh chưng Thập cẩm này thôi! ")
	    		DelCommonItem(6,1,64)
	    		AddItem(6,1,63,1,0,0,0)
	    		Pay(1000)
	    		Msg2Player("Bạn nhận được bánh chưng tổng hợp ")
	    		if(flag) then
	    			DelItemEx(404)
	    		end
  	  	end
	else
	  	Talk(1,"","Làm Bánh chưng Thập cẩm Bát bửu cần có 1 phần Bánh chưng Thập cẩm và 1 Bánh chưng bất kỳ khác. Khách quan chưa đủ vật liệu! ")
	end
end;


function yes9()
	flag=nil
	local temp=Babao2baiguo
	if ((HaveCommonItem(6,1,65)>0) and (GetTaskTemp(51) > 0)) then 
		if(GetItemCountEx(404)>0) then
			flag=1
			temp=Babao2baiguo+10
		end
	  	Talk(1,"","Xin hãy đợi 1 lát! ")
	    	DelItemEx(GetTaskTemp(51))
	  	i=random(1,100)
	  	if (i<=temp) then	
	    		Talk(1,"","Nghệ thuật làm bánh tổ truyền quả nhiên không tệ, ta đã hoàn thành Bánh chưng Thập cẩm! ")
	    		DelCommonItem(6,1,65)
	    		AddItem(6,1,66,1,0,0,0)
	    		Pay(1000)
	    		if(flag) then
	    			DelItemEx(404)
	    		end
	    		Msg2Player("Bạn nhận được Bánh chưng Thập cẩm! ")
	  	else
	    		Talk(1,"","Thất bại rồi, Bánh chưng tốt như vậy không dễ làm đâu, chỉ có thể đưa cho khách quan Bánh chưng Thập cẩm này thôi! ")
	    		DelCommonItem(6,1,65)
	    		AddItem(6,1,63,1,0,0,0)
	    		Pay(1000)
	    		Msg2Player("Bạn nhận được bánh chưng tổng hợp ")
	    		if(flag) then
	    			DelItemEx(404)
	    		end
	  	end
	else
	  	Talk(1,"","Làm Bánh chưng Thập cẩm bách quả cần 1 phần Bánh chưng Thập cẩm Bát bửu và một Bánh chưng bất kỳ. Khách quan chưa đủ vật liệu! ")
	end
end;

function yes10()
	flag=nil
	local temp=Baiguo2shuijing
	if ((HaveCommonItem(6,1,66)>0) and (GetTaskTemp(51) > 0)) then 
		if(GetItemCountEx(404)>0) then
			flag=1
			temp=Baiguo2shuijing+5
		end
	  	Talk(1,"","Xin hãy đợi 1 lát! ")
	    	DelItemEx(GetTaskTemp(51))
	  	i=random(1,100)
	  	if (i<=temp) then	
	    		Talk(1,"","Nghệ thuật làm bánh tổ truyền quả nhiên không tệ, ta đã hoàn thành Bánh chưng Thập cẩm Thủy Tinh! ")
	    		DelItemEx(398)
	    		DelItemEx(399)
	    		DelCommonItem(6,1,66)
	    		AddItem(6,1,67,1,0,0,0)
	    		Pay(1000)
	    		if(flag) then
	    			DelItemEx(404)
	    		end
	    		Msg2Player("Bạn nhận được bánh chưng Thủy Tinh! ")
	  	else
	    		Talk(1,"","Thất bại rồi, Bánh chưng tốt như vậy không dễ làm đâu, chỉ có thể đưa cho khách quan Bánh chưng Thập cẩm này thôi! ")
	    		DelCommonItem(6,1,66)
	    		AddItem(6,1,63,1,0,0,0)
	    		Pay(1000)
	    		if(flag) then
	    			DelItemEx(404)
	    		end
	    		Msg2Player("Bạn nhận được bánh chưng tổng hợp ")
	  	end
	else
	  	Talk(1,"","Làm Bánh chưng Thập cẩm Thủy Tinh cần 1 phần Bánh chưng Thập cẩm bách quả và 1 Bánh chưng tùy ý. Khách quan chưa đủ vật liệu! ")
	end
end;



function yes11()
	flag=nil
	local temp=Shuijing2quyuan
	if ((HaveCommonItem(6,1,67)>0) and (GetTaskTemp(51) > 0)) then 
		if (GetItemCountEx(404)>0) then
			flag = 1
			temp = Shuijing2quyuan + 3
		end
		Talk(1,"","Xin hãy đợi 1 lát! ")
	   	DelItemEx(GetTaskTemp(51)) 
	  	i = random(1,100)
	  	if (i<=temp) then	
	   		Talk(1,"","Đây là Bánh chưng Thập cẩm Khuất Nguyên!  Ha ha!  Hu hu!  Ta thành công rồi! ")
		        DelCommonItem(6,1,67)
		        sel=AddItem(6,1,68,1,0,0,0)
		        time=GetItemGenTime(sel)
		        name=GetName()
	   	 	Pay(1000)
	   	 	if(flag) then
	    			DelItemEx(404)
	    		end
	    		Msg2Player("Bạn nhận được bánh chưng Khuất Nguyên ")
	    		n = GetGlbValue(1)+1
	    		SetGlbValue(1,n)
				WriteLog(date("%H%M%S")..": Tài khoản"..GetAccount()..", nhân vật"..GetName()..", đã làm thành công bánh chưng Khuất Nguyên! Số Bánh chưng Thập cẩm Khuất Nguyên hôm nay là "..n.."Con ")
    			AddGlobalNews("Nói mọi người biết 1 tin vui, bánh chưng Khuất Nguyên trong truyền thuyết đã được làm ra, mọi người tiếp tục nỗ lực nhé! ")
		else
			Talk(1,"","Thất bại rồi, Bánh chưng tốt như vậy không dễ làm đâu, chỉ có thể đưa cho khách quan Bánh chưng Thập cẩm này thôi! ")
			DelCommonItem(6,1,67)
			AddItem(6,1,63,1,0,0,0)
			Pay(1000)
			if(flag) then
	    			DelItemEx(404)
	    		end
			Msg2Player("Bạn nhận được bánh chưng tổng hợp ")
		end
	else
		Talk(1,"","Làm Bánh chưng Thập cẩm Khuất Nguyên cần 1 phần Bánh chưng Thập cẩm Thủy Tinh và 1 Bánh chưng tùy ý. Khách quan chưa đủ vật liệu! ")
	end
end


function quyuan()
	Talk(1,"","Khuất Nguyên Mật phương là mật tịch tổ phụ ta truyền lại, bây giờ bị mất rồi!  Các vị có thể giúp ta đi tìm nó không?")
end;

function no()
end;
