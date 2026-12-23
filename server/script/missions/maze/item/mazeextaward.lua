Include("\\script\\lib\\awardtemplet.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\bittask_lib.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\lib\\droptemplet.lua")
tbMazeExtAward = {};
tbMazeExtAward.	tbTSK_GetBaoRuong = 3076;
tbMazeExtAward.tbExpAward = {szName = "Điểm Kinh Nghiệm", nExp = 2e6}
tbMazeExtAward.tbServerAward = {-- Phan thuong server cu
	[1] = {
		{szName = "Điểm Kinh Nghiệm", nExp = 10e6},
	},
	[2] = {
			{{szName="Đồ Phổ Kim Ô Khôi",tbProp={6,1,2982,1,0,0},nCount=1,nRate=3},},
			{{szName="Đồ Phổ Kim Ô Y",tbProp={6,1,2983,1,0,0},nCount=1,nRate=3},},
			{{szName="Đồ Phổ Kim Ô Hài",tbProp={6,1,2984,1,0,0},nCount=1,nRate=3},},
			{{szName="Đồ Phổ Kim Ô Yêu Đái",tbProp={6,1,2985,1,0,0},nCount=1,nRate=3},},
			{{szName="Đồ Phổ Kim Ô Hộ Uyển",tbProp={6,1,2986,1,0,0},nCount=1,nRate=3},},
			{{szName="Đồ Phổ Kim Ô Hạng Liên",tbProp={6,1,2987,1,0,0},nCount=1,nRate=3},},
			{{szName="Đồ Phổ Kim Ô Bội",tbProp={6,1,2988,1,0,0},nCount=1,nRate=3},},
			{{szName="Đồ Phổ Kim Ô Thượng Giới",tbProp={6,1,2989,1,0,0},nCount=1,nRate=3},},
			{{szName="Đồ Phổ Kim Ô Hạ Giới",tbProp={6,1,2990,1,0,0},nCount=1,nRate=3},},
			{{szName="Đồ Phổ Kim Ô Khí Giới",tbProp={6,1,2991,1,0,0},nCount=1,nRate=1},},
			{{szName="Kim Ô Lệnh",tbProp={6,1,2349,1,0,0},nCount=1,nRate=0.25},},
			{{szName="Bảo Rương Kim Ô Khôi",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={2,0,0,0,0,0}, nRate=0.25},},
			{{szName="Bảo Rương Kim Ô Y",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={6,0,0,0,0,0},nRate=0.25},},
			{{szName="Bảo Rương Kim Ô Hài",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={8,0,0,0,0,0},nRate=0.25},},
			{{szName="Bảo Rương Kim Ô Yêu Đái",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={5,0,0,0,0,0},nRate=0.25},},
			{{szName="Bảo Rương Kim Ô Hộ Uyển",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={4,0,0,0,0,0},nRate=0.25},},
			{{szName="Bảo Rương Kim Ô Hạng Liên",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={1,0,0,0,0,0},nRate=0.25},},
			{{szName="Bảo Rương Kim Ô Bội",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={9,0,0,0,0,0}, nRate=0.25},},
			{{szName="Bảo Rương Kim Ô Thượng Giới",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={3,0,0,0,0,0},nRate=0.125},},
			{{szName="Bảo Rương Kim Ô Hạ Giới",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={10,0,0,0,0,0},nRate=0.125},},
			{{szName="Bảo Rương Kim Ô Vũ Khí",tbProp={6,1,30180,1,0,0},nCount=1,tbParam={7,0,0,0,0,0},nRate=0.0625},},
			{{szName="Hành Hiệp Lệnh",tbProp={6,1,2566,1,0,0},nCount=5,nRate=50},},
			{{szName="Thương Lang Thạch",tbProp={6,1,2712,1,0,0},nCount=1,nRate=1},},
			{{szName="Vân Lộc Thạch",tbProp={6,1,2711,1,0,0},nCount=1,nRate=2},},
			{{szName="Thanh Câu Thạch",tbProp={6,1,2710,1,0,0},nCount=1,nRate=2},},
			{{szName="Đồ Phổ Bạch Hổ Khôi",tbProp={6,1,3173,1,0,0},nCount=1,nRate=0.013},},
			{{szName="Đồ Phổ Bạch Hổ Y",tbProp={6,1,3174,1,0,0},nCount=1,nRate=0.0125},},
			{{szName="Đồ Phổ Bạch Hổ Hài",tbProp={6,1,3175,1,0,0},nCount=1,nRate=0.0125},},
			{{szName="Đồ Phổ Bạch Hổ Yêu Đái",tbProp={6,1,3176,1,0,0},nCount=1,nRate=0.0125},},
			{{szName="Đồ Phổ Bạch Hổ Hộ Uyển",tbProp={6,1,3177,1,0,0},nCount=1,nRate=0.0125},},
			{{szName="Đồ Phổ Bạch Hổ Hạng Liên",tbProp={6,1,3178,1,0,0},nCount=1,nRate=0.0125},},
			{{szName="Đồ Phổ Bạch Hổ Bội",tbProp={6,1,3179,1,0,0},nCount=1,nRate=0.0125},},
			{{szName="Đồ Phổ Bạch Hổ Thượng Giới",tbProp={6,1,3180,1,0,0},nCount=1,Rate=0.0625},},
			{{szName="Bạch Hổ Đồ Phổ Hạ Giới",tbProp={6,1,3181,1,0,0},nCount=1,nRate=0.0625},},
			{{szName="Đồ Phổ Bạch Hổ Vũ Khí",tbProp={6,1,3182,1,0,0},nCount=1,nRate=0.0025},},

	},		
}
function tbMazeExtAward:MazeBossAward(mate)
	local nOldPlayer = PlayerIndex
	PlayerIndex = mate.m_PlayerIndex
	tbAwardTemplet:Give(self.tbServerAward[2], 1, {"KiemGiaMeCung", "KillBossLongCuuThienAward"})
	PlayerIndex = nOldPlayer
end

function tbMazeExtAward:_Message(CaptainName)
	local strMessage = format("Tổ đội của <color=green> %s <color>đã tiêu diệt thành công Boss Long Cửu Thiên tại Thí Kiếm Cốc",CaptainName)
	AddGlobalNews(strMessage)
	local handle = OB_Create();
	ObjBuffer:PushObject(handle, strMessage)
	RemoteExecute("\\script\\event\\msg2allworld.lua", "broadcast", handle)
	OB_Release(handle)
end

function tbMazeExtAward:MazeStepFinishAward(mate)
		local tbMazeAward = {
			{szName="Bảo Rương Kiếm Gia",tbProp={6,1,30203,1,0,0},nCount=1},
		}
		local nOldPlayer = PlayerIndex
		PlayerIndex = mate.m_PlayerIndex
		if PlayerFunLib:CheckTaskDaily(self.tbTSK_GetBaoRuong, 5, format("Hôm nay ngươi đã nhận<color=yellow> 5 <color>lần phần thưởng này, không thể nhận thêm."), "<") then
			PlayerFunLib:AddTaskDaily(self.tbTSK_GetBaoRuong, 1)
			tbAwardTemplet:Give(tbMazeAward, 1, {"KiemGiaMeCung", "KillBossAward"})
		end	
		PlayerIndex = nOldPlayer
end
