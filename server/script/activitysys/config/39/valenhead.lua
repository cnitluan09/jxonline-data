ValenAct_nStartDate = 20120209
ValenAct_nEndDate = 20120301
ValenAct_TSK_REDLINE = 0
ValenAct_TREE_STATE = 1
ValenAct_TSK_STATE = 2
ValenAct_TSK_PUBTIME = 3
ValenAct_TSK_CREATETIME = 4
ValenAct_TSK_ID_AND_RANDOMTIME = 5
ValenAct_TSK_ACCTIME = 6
ValenAct_TSK_SCORE = 7
ValenAct_TSK_AWARD = 8
ValenAct_TSK_SINGLE_TIME = 9
--ValenAct_nLifePeriod = 30*60 
ValenAct_nMidTime = 60	-- 每个任务放弃未领取时间
ValenAct_nLoopTime = 90	-- 每个任务以领取未完成时间
ValenAct_nStepTime = 300 -- 成长阶段
ValenAct_nStepTaskTime = 270 -- 每个阶段任务时间
ValenAct_nStepPartTime = 30 -- 每个阶段空闲时间
ValenAct_nPickTime = 10*60  -- 采摘时间
ValenAct_nTskStepCount = 3
ValenAct_tbMap = {1,11,37,176,162,78,80, 174,121,153,101,99,100,20,53}
ValenAct_tbNpcId = {1252, 1253, 1254, 1255,}
ValenAct_nUnGrow = 0
ValenAct_nGrowing = 1
ValenAct_tbConfig = {
	["Hạt Giống Hoa Hồng"] = {nTeamSize = 2, nItemIndex = 3109, nSexScore = 1, 
		tbName = {"Mầm hoa hồng", "Cây hoa hồng nhỏ", "Cây hoa hồng chưa trổ hoa", "Cây hoa hồng nở đầy hoa", },
		tbDialog = {
			"Quân Tâm Tự Ngã Tâm",
			"Chấp Tử Chi Thủ, Dữ Tử Giai Lão.",
			"Thử Tình Vô Kế Tiêu Trừ,Tài Hạ Mao Đầu, Khước Thượng Tâm Đầu.",
			"Ngã Nguyện Dữ Quân Tương Tri",
			"Nguyện Thiên Hạ Hữu Tình Nhân Chung Thành Trước Thuộc.",
		},
		szAddStatKey = "qingrenjie_zhongmeiguihuazhong",
	},
	["Đậu Hồng"] = {nTeamSize = nil, nItemIndex = 3110,	nSexScore = nil,
		tbName = {"Hạt Giống Đậu Hồng", "Cây Đậu Hồng nhỏ", "Cây Đậu Hồng chưa ra hoa", "Cây Đậu Hồng kết trái", },
		tbDialog = {
			"Hồng Đậu Sinh Nam Quốc, Xuân Lai Phát Kỷ Chi",
			"Nguyện Quân Đa Thái Hiệt, Thử Vật Tối Tương Tư.",
			"Tình Nhân Oán Dao, Cảnh Tịch Khởi Tương Tư.",
			"Trường Tương Tư, Trường Tương Tư, Nhược Vấn Tương Tư Thậm Liễu Kỳ, Trừ Phi Tương Kiến Thời.",
			"Trường Tưng Tư, Trường Tương Tư, Dục Bả Tương Tư Thuyết Tư Thùy, Thiển Tình Nhân Bất Tri.",
			"Trường Tương Tư Hề Trường Tương Ưc, Đoản Tương Tư Hề Vô Cùng Cực.",
		},
		szAddStatKey = "qingrenjie_zhonghongdou",
	},
}
ValenAct_nRedLineIndex = 3111
ValenAct_Op = {"Tưới nước", "Bón phân", "Cắt cỏ dại", "Bắt sâu",}