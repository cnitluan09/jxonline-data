--宋金问答 （偶用了一种愚蠢的写法，哎）
--by xiaoyang
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\branch\\branch_head.lua")

function branch_songjinproblem()

	Describe("Dưới đây là các câu hỏi về Chiến trường Tống Kim. Hãy chuẩn bị tinh thần nhé! Bắt đầu được chưa?<enter>",2,"Bắt đầu!/branch_problemstart","Để ta suy nghĩ kỹ lại xem/no")
end

function branch_problemstart()
	Describe(DescLink_SongJinProblem.."1.Khi đã biến thành NPC giữ cờ, làm sao để biết được tọa độ cần đến và cắm được Soái kỳ?<enter>"
	.."A: Sau khi đoạt được Soái Kỳ, ô thông báo sẽ báo tọa độ mục tiêu cần đến, hoặc tùy ý nhấp vào cờ hiệu để biết được tọa độ mục tiêu. Cờ hiệu sẽ không mất cho đến khi đến được mục tiêu, tiếp tục nhấp vào cờ hiệu để cắm Soái Kỳ và mất đi Cờ hiệu.<enter>" --y
	.."B: Sau khi đoạt được Soái Kỳ, ô thông báo sẽ báo tọa độ mục tiêu cần đến, hoặc tùy ý nhấp vào cờ hiệu để biết được tọa độ mục tiêu, nhưng cờ hiệu sẽ mất đi. Sau khi đến được mục tiêu, tiếp tục nhấp vào cờ hiệu để cắm Soái Kỳ và mất đi Cờ hiệu.<enter>"
	.."C: Sau khi đoạt được Soái Kỳ, ô thông báo sẽ báo tọa độ mục tiêu cần đến, hoặc tùy ý nhấp vào cờ hiệu để biết được tọa độ mục tiêu. Sau khi đến được mục tiêu, tiếp tục nhấp vào Cờ hiệu để cắm Soái Kỳ. Cờ hiệu bất luận sử dụng thế nào cũng không mất đi.<en"
	.."Trong 3 đáp án bên trên, đáp án nào chính xác?<enter>",
	3,"A/branch_problem1a","B/branch_problem1b","C/branch_problem1c")
end

function branch_problem1a()
		Describe(DescLink_SongJinProblem.."2.Thời gian bắt đầu Tống Kim đại chiến của phiên bản mới là mấy giờ?<enter>"
	.."A: Bắt đầu báo danh từ 12:00 đến 24:00  mỗi ngày. Thời gian báo danh là 30 phút. Sau khi kết thúc báo danh sẽ chính thức khai chiến, thời gian chiến đấu là 60 phút <enter>"
	.."B: Không có thời gian cố định mà sẽ do hệ thống thông báo.<enter>"
	.."C: Mỗi ngày bắt đầu báo danh vào lúc 11h:00, 13h:00; 15h:00; 17h:00; 19h:00; 21h:00. Thời gian báo danh là 30 phút. Báo danh kết thúc chính thức khai chiến. Thời gian chiến đấu 60 phút.<enter>" --y
	.."Trong 3 đáp án bên trên, đáp án nào chính xác?<enter>",
	3,"A/branch_problem2a","B/branch_problem2b","C/branch_problem2c")
	
end

function branch_problem1b()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem1c()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem2a()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem2b()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem2c()
		Describe(DescLink_SongJinProblem.."3. Sau khi vào khu vực chiến đấu, làm thế nào để biết được tình hình chiến sự hiện tại? <enter>"
	.."A:Người chơi có thể tùy lúc sử dụng phím ~ ( phím nằm trên phím tab) để đóng hoặc mở giao diện chiến báo, sẽ tình hình chiến cuộc hiện tại.<enter>"--y
	.."B:Người chơi chỉ có thể biết được tình hình chiến sự trong ô thông báo ở góc trái bên dưới <enter>"
	.."C:Người chơi có thể đến Quân Nhu Quan ở hậu doanh để hỏi tình hình chiến sự<enter>" 
	.."Trong 3 đáp án bên trên, đáp án nào chính xác?<enter>",
	3,"A/branch_problem3a","B/branch_problem3b","C/branch_problem3c")
end

function branch_problem3a()
	Describe(DescLink_SongJinProblem.."4. Báo danh Tống Kim đại chiến phiên bản mới cấn những điều kiện gì? <enter>"
	.."A: Không hạn chế đẳng cấp, chỉ cần đóng phí báo danh 3000 lượng là có thể tham gia. Sau khi báo danh kết thúc, không thể báo danh nữa.<enter>"
	.."B:Người chơi cần đạt được hoặc vượt qua cấp 40 và đóng phí báo danh 3000 lượng là có thể tham gia. Sau khi thời gian báo danh kết thúc nhưng số người báo danh tham chiến chưa đến 400 người, vẫn có thể tiếp tục báo danh tham gia.<enter>"--y
	.."C:Người chơi cầnđạt được hoặc vượt qua cấp 40 và đóng phí báo danh 3000 lượng là có thể tham gia. Sau khi thời gian báo danh kết thúc, không thể báo danh nữa.<enter>" 
	.."Trong 3 đáp án bên trên, đáp án nào chính xác?<enter>",
	3,"A/branch_problem4a","B/branch_problem4b","C/branch_problem4c")
end

function branch_problem3b()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem3c()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem4a()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem4b()
	Describe(DescLink_SongJinProblem.."5.Người chơi đoạt được Soái Kỳ, biến thành quân cầm cờ, các giá trị thuộc tính có thay đổi không?<enter>"
	.."A: Có. Các thuộc tính của ngươi chơi như kháng tính và lực tấn công đều được tăng.<enter>"
	.."B: Không có thay đổi gì.<enter>"
	.."C: Có. Tốc độ chạy của người chơi sẽ bị giảm theo, các thuộc tính khác không thay đổi.<enter>" --y
	.."Trong 3 đáp án bên trên, đáp án nào chính xác?<enter>",
	3,"A/branch_problem5a","B/branch_problem5b","C/branch_problem5c")
end

function branch_problem4c()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem5a()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem5b()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem5c()
	Describe(DescLink_SongJinProblem.."6. Khi tham gia Tống Kim đại chiến, bị rớt mạng phải làm thế nào?<enter>"
	.."A: Sau khi báo danh bị rớt mạng giữa chừng hoặc đang tham chiến bị rớt mạng, vào mạng lại có thể trực tiếp đi báo danh bằng cách đối thoại xin gia nhập, không cấn phải đóng thêm phí báo danh.<enter>"--y
	.."B: Sau khi báo danh bị rớt mạng giữa chừng hoặc đang tham chiến bị rớt mạng, vào mạng lại có thể trực tiếp đối thoại xin gia nhập, nhưng phải đóng thêm phí báo danh.<enter>"
	.."C: Sau khi báo danh bị rớt mạng giữa chừng hoặc đang tham chiến bị rớt mạng, vào mạng lại không thể gia nhập nữa, chỉ có thể đợi ttrận sau.<enter>" 
	.."Trong 3 đáp án bên trên, đáp án nào chính xác?<enter>",
	3,"A/branch_problem6a","B/branch_problem6b","C/branch_problem6c")
end

function branch_problem6a()
	Describe(DescLink_SongJinProblem.."7. Phiên bản Tống Kim mới có tổn thất khi tử vong hay không?<enter>"
	.."A: Có tổn thất nhất định khi tử vong, sẽ mất đi một số điểm kinh nghiệm nhất định, sau khi tử vong được chuyển đến hậu doanh của chiến trường, có thể tiếp tục xông lên chiến tuyến.<enter>"
	.."B: Không có bất kì tổn thất nào, sau khi tử vong được chuyển đến hậu doanh chiến trường, người chơi có thể tiếp tục xông lên chiến tuyến.<enter>"--y
	.."C: Có. Sau khi tử vong sẽ không thể gia nhập chiến trường nhưng sẽ không mất điểm kinh nghiệm và tiền.<enter>" 
	.."Trong 3 đáp án bên trên, đáp án nào chính xác?<enter>",
	3,"A/branch_problem7a","B/branch_problem7b","C/branch_problem7c")
end

function branch_problem6b()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem6c()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem7a()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem7b()
	Describe(DescLink_SongJinProblem.."8.Có thể mua Công cụ Tống Kim chuyên dùng không?<enter>"
	.."A: Có thể. Trước khi khai chiến, người chơi có thể  dùng điểm tích lũy để đổi công cụ chuyên dụng tại Quân Nhu Quan.<enter>"--y
	.."B: Có thể. Người chơi  có thể đến Quân Nhu Quan bất cứ lúc nào để mua công cụ Tống Kim chuyên dùng, cần phải tốn một số tiền nhất định.<enter>"
	.."C: Không thể. Người chơi chỉ có thể nhận được khi hạ gục một NPC  trong chiến trường.<enter>" 
	.."Trong 3 đáp án bên trên, đáp án nào chính xác?<enter>",
	3,"A/branch_problem8a","B/branch_problem8b","C/branch_problem8c")
end

function branch_problem7c()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem8a()
	Describe(DescLink_SongJinProblem.."9. Sau khi gia nhập chiến trường có thể bày bán vật phẩm không?<enter>"
	.."A: Người chơi chỉ có thể bày bán ở  điểm báo danh Tống Kim.<enter>"
	.."B: Người chơi không thể bày bán trong chiến trường và điểm báo danh Tống Kim.<enter>"
	.."C: Người chơi có thể bày bán trong chiến trường và điểm báo danh Tống Kim.<enter>" --y
	.."Trong 3 đáp án bên trên, đáp án nào chính xác?<enter>",
	3,"A/branch_problem9a","B/branch_problem9b","C/branch_problem9c")	
end

function branch_problem8b()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem8c()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem9a()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem9b()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem9c()
	Describe(DescLink_SongJinProblem.."10. Trong chiến trường Tống Kim, có thể tùy ý đổi phe được không? <enter>"
	.."A: Không được. Người chơi  khi tham gia báo danh bên nào, sau này trong tất cả các chiến dịch người chơi nhất thiết phải tham gia bên đó.<enter>"
	.."B: Không! Mỗi người trong 1 lần chiến dịch chỉ có thể tham gia 1 phe. <enter>"
	.."C: Được! Trận đầu tham gia phe này, trận sau có thể tham gia phe kia. <enter>"--y
	.."Trong 3 đáp án bên trên, đáp án nào chính xác?<enter>",
	3,"A/branch_problem10a","B/branch_problem10b","C/branch_problem10c")	
end

function branch_problem10a()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem10b()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem10c()
	Describe(DescLink_SongJinProblem.."11. Làm thế nào để vào chiến trường Tống Kim?<enter>"
	.."A:  Có thể đến điểm báo danh phe Tống tại Tương Dương, điểm báo danh phe Kim tại Chu Tiên Trấn hoặc sử dụng Tống Kim Chiêu thư để trực tiếp đến điểm báo danh.<enter>"--y
	.."B: Đến Xa phu trả một khoản tiền nhất định để đến điểm báo danh.<enter>"
	.."C: Đến vệ binh thành môn nộp 5000 lượng để trực tiếp đưa đến chiến trường Tống Kim.<enter>" 
	.."Trong 3 đáp án bên trên, đáp án nào chính xác?<enter>",
	3,"A/branch_problem11a","B/branch_problem11b","C/branch_problem11c")	
end

function branch_problem11a()
	Describe(DescLink_SongJinProblem.."12. Làm thế nào có được Tống Kim Chiêu thư?<enter>"
	.."A: Đánh quái vật có được.<enter>"
	.."B: Có thể đến tiệm tạp hóa để mua, mỗi cái 5000 lượng.<enter>"--y
	.."C: Cần dùng vật phẩm đặc biệt để đổi.<enter>" 
	.."Trong 3 đáp án bên trên, đáp án nào chính xác?<enter>",
	3,"A/branch_problem12a","B/branch_problem12b","C/branch_problem12c")	
end

function branch_problem11b()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem11c()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem12a()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problem12b()
	Describe("Chúc mừng bạn đã đáp chính xác! Bạn đã qua ải!",1,"Kết thúc đối thoại/branch_problemend")
end

function branch_problem12c()
	Talk(1,"","Xin lỗi! Bạn đã trả lời sai! Thử lại nhé!")
	return
end

function branch_problemend()
	Uworld1053 = nt_getTask(1053)
	Uworld1057 = nt_getTask(1057)
	Uworld1061 = nt_getTask(1061)
	AddOwnExp(200000)
	if ( Uworld1053 == 30 ) then
		nt_setTask(1053,40)
	elseif ( Uworld1057 == 50 ) then
		nt_setTask(1057,60)
	elseif ( Uworld1061 == 50 ) then
		nt_setTask(1061,60)
	end
	Msg2Player("Bạn đã qua ải thành công! Có thể nhận nhiệm vụ tiếp theo!")
end