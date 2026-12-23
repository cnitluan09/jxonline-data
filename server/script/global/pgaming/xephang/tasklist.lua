Include("\\script\\lib\\player.lua")


LadderId = {
	[01] = {n_Id = {10500}, s_Desc = "Đua TOP - Kiểm tra thông báo trên kênh thế giới!"},
	[02] = {n_Id = {10499}, s_Desc = "Verify Client - Danh sách các tài khoản sử dụng Client không hợp lệ!"},
	[03] = {n_Id = {10498}, s_Desc = "Verify Client - Danh sách các tài khoản sử dụng Client không hợp lệ!"},
	[04] = {n_Id = {10497}, s_Desc = "Verify Client - Danh sách các tài khoản sử dụng Client không hợp lệ!"},
	[05] = {n_Id = {10496}, s_Desc = "Verify Client - Danh sách các tài khoản sử dụng Client không hợp lệ!"},
	[06] = {n_Id = {10495}, s_Desc = "Verify Client - Danh sách các tài khoản sử dụng Client không hợp lệ!"},
	[07] = {n_Id = {10494}, s_Desc = "Verify Client - Danh sách các tài khoản sử dụng Client không hợp lệ!"},
	[08] = {n_Id = {10493}, s_Desc = "Verify Client - Danh sách các tài khoản sử dụng Client không hợp lệ!"},
	[09] = {n_Id = {10492}, s_Desc = "Verify Client - Danh sách các tài khoản sử dụng Client không hợp lệ!"},
	[10] = {n_Id = {10491}, s_Desc = "Verify Client - Danh sách các tài khoản sử dụng Client không hợp lệ!"},
	[11] = {n_Id = {10490}, s_Desc = "Verify Client - Danh sách các tài khoản sử dụng Client không hợp lệ!"},
	
	[12] = {n_Id = {10489}, s_Desc = "Xếp hạng Temp - Cao thủ môn phái Thúy Yên"},
	[13] = {n_Id = {10488}, s_Desc = "Xếp hạng Temp - Cao thủ môn phái Nga My"},
	[14] = {n_Id = {10487}, s_Desc = "Xếp hạng Temp - Cao thủ môn phái Đường Môn"},
	[15] = {n_Id = {10486}, s_Desc = "Xếp hạng Temp - Cao thủ môn phái Ngũ Độc"},
	[16] = {n_Id = {10485}, s_Desc = "Xếp hạng Temp - Cao thủ môn phái Thiên Vương"},
	[17] = {n_Id = {10484}, s_Desc = "Xếp hạng Temp - Cao thủ môn phái Thiếu Lâm"},
	[18] = {n_Id = {10483}, s_Desc = "Xếp hạng Temp - Cao thủ môn phái Võ Đang"},
	[19] = {n_Id = {10482}, s_Desc = "Xếp hạng Temp - Cao thủ môn phái Côn Lôn"},
	[20] = {n_Id = {10481}, s_Desc = "Xếp hạng Temp - Cao thủ môn phái Thiên Nhẫn"},
	[21] = {n_Id = {10480}, s_Desc = "Xếp hạng Temp - Cao thủ môn phái Cái Bang"},
}


function SetTask(TaskNo, Value)
	return callPlayerFunction(PlayerIndex, SetTask, TaskID[TaskNo].nTaskID[1], Value)
end

function GetTask(TaskNo)
	return callPlayerFunction(PlayerIndex, GetTask, TaskID[TaskNo].nTaskID[1])
end
