IncludeLib("ITEM")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")
IncludeLib("TASKSYS")
Include("\\script\\global\\signet_head.lua")
Include("\\script\\missions\\basemission\\lib.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\lib\\objbuffer_head.lua")
Include("\\script\\task\\system\\task_string.lua");
IncludeLib("LEAGUE")
IncludeLib("ITEM")
Include("\\script\\lib\\droptemplet.lua")
Include("\\script\\lib\\progressbar.lua")

function main() 
dofile("script/global/pgaming/item/ruongtranbang.lua")
	local tbOpt = {
		{"Thiếu Lâm",ThieuLam},
		{"Thiên Vương",ThienVuong},
		{"Nga My",NgaMy},
		{"Thúy Yên",ThuyYen},
		{"Ngũ Độc",NguDoc},
		{"Đường Môn",DuongMon},
		{"Cái Bang",CaiBang},
		{"Thiên Nhẫn",ThienNhan},
		{"Côn Lôn",ConLon},
		{"Võ Đang",VoDang},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn chọn môn phái nào?<color>", tbOpt)
return 1
end
----------------------------------------------------------------------------------------------------------------------
function VoDang() 
	local tbOpt = {
		{"Võ Đang Quyền",VoDangQuyen},
		{"Võ Đang Kiếm",VoDangKiem},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn chọn môn phái nào?<color>", tbOpt)
end

function VoDangQuyen() 
ItemIndex = AddGoldItem(0,881)
ITEM_SetExpiredTime(ItemIndex, 4320);
SyncItem(ItemIndex); 
SetItemBindState(ItemIndex, -2)
ConsumeEquiproomItem(1,6,1,4904,-1)
end

function VoDangKiem() 
ItemIndex = AddGoldItem(0,888)
ITEM_SetExpiredTime(ItemIndex, 4320);
SyncItem(ItemIndex); 
SetItemBindState(ItemIndex, -2)
ConsumeEquiproomItem(1,6,1,4904,-1)
end
----------------------------------------------------------------------------------------------------------------------
function ConLon() 
	local tbOpt = {
		{"Côn Lôn Đao",ConLonDao},
		{"Côn Lôn Sét",ConLonSet},
		{"Côn Lôn Bùa",ConLonBua},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn chọn môn phái nào?<color>", tbOpt)
end

function ConLonDao() 
ItemIndex = AddGoldItem(0,891)
ITEM_SetExpiredTime(ItemIndex, 4320);
SyncItem(ItemIndex); 
SetItemBindState(ItemIndex, -2)
ConsumeEquiproomItem(1,6,1,4904,-1)
end

function ConLonSet() 
ItemIndex = AddGoldItem(0,898)
ITEM_SetExpiredTime(ItemIndex, 4320);
SyncItem(ItemIndex); 
SetItemBindState(ItemIndex, -2)
ConsumeEquiproomItem(1,6,1,4904,-1)
end

function ConLonBua() 
ItemIndex = AddGoldItem(0,901)
ITEM_SetExpiredTime(ItemIndex, 4320);
SyncItem(ItemIndex); 
SetItemBindState(ItemIndex, -2)
ConsumeEquiproomItem(1,6,1,4904,-1)
end
----------------------------------------------------------------------------------------------------------------------
function ThienNhan() 
	local tbOpt = {
		{"Thiên Nhẫn Kích",ThienNhanKich},
		{"Thiên Nhẫn Đao",ThienNhanDao},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn chọn môn phái nào?<color>", tbOpt)
end

function ThienNhanKich() 
ItemIndex = AddGoldItem(0,868)
ITEM_SetExpiredTime(ItemIndex, 4320);
SyncItem(ItemIndex); 
SetItemBindState(ItemIndex, -2)
ConsumeEquiproomItem(1,6,1,4904,-1)
end

function ThienNhanDao() 
ItemIndex = AddGoldItem(0,874)
ITEM_SetExpiredTime(ItemIndex, 4320);
SyncItem(ItemIndex); 
SetItemBindState(ItemIndex, -2)
ConsumeEquiproomItem(1,6,1,4904,-1)
end
----------------------------------------------------------------------------------------------------------------------
function CaiBang() 
ItemIndex = AddGoldItem(0,855)
ITEM_SetExpiredTime(ItemIndex, 4320);
SyncItem(ItemIndex); 
SetItemBindState(ItemIndex, -2)
ConsumeEquiproomItem(1,6,1,4904,-1)
end
----------------------------------------------------------------------------------------------------------------------
function DuongMon() 
	local tbOpt = {
		{"Đường Môn Nỏ",DuongMonNo},
		{"Đường Môn Bẫy",DuongMonBay},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn chọn môn phái nào?<color>", tbOpt)
end

function DuongMonNo() 
ItemIndex = AddGoldItem(0,843)
ITEM_SetExpiredTime(ItemIndex, 4320);
SyncItem(ItemIndex); 
SetItemBindState(ItemIndex, -2)
ConsumeEquiproomItem(1,6,1,4904,-1)
end

function DuongMonBay() 
ItemIndex = AddGoldItem(0,854)
ITEM_SetExpiredTime(ItemIndex, 4320);
SyncItem(ItemIndex); 
SetItemBindState(ItemIndex, -2)
ConsumeEquiproomItem(1,6,1,4904,-1)
end
----------------------------------------------------------------------------------------------------------------------
function NguDoc() 
	local tbOpt = {
		{"Ngũ Độc Đao",NguDocDao},
		{"Ngũ Độc Chưởng",NguDocBua},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn chọn môn phái nào?<color>", tbOpt)
end

function NguDocDao() 
ItemIndex = AddGoldItem(0,829)
ITEM_SetExpiredTime(ItemIndex, 4320);
SyncItem(ItemIndex); 
SetItemBindState(ItemIndex, -2)
ConsumeEquiproomItem(1,6,1,4904,-1)
end

function NguDocBua() 
ItemIndex = AddGoldItem(0,834)
ITEM_SetExpiredTime(ItemIndex, 4320);
SyncItem(ItemIndex); 
SetItemBindState(ItemIndex, -2)
ConsumeEquiproomItem(1,6,1,4904,-1)
end
----------------------------------------------------------------------------------------------------------------------
function ThuyYen() 
	local tbOpt = {
		{"Thúy Yên Đao",ThuyYenDao},
		{"Thúy Yên Song Đao",ThuyYenSongDao},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn chọn môn phái nào?<color>", tbOpt)
end

function ThuyYenDao() 
ItemIndex = AddGoldItem(0,811)
ITEM_SetExpiredTime(ItemIndex, 4320);
SyncItem(ItemIndex); 
SetItemBindState(ItemIndex, -2)
ConsumeEquiproomItem(1,6,1,4904,-1)
end

function ThuyYenSongDao() 
ItemIndex = AddGoldItem(0,816)
ITEM_SetExpiredTime(ItemIndex, 4320);
SyncItem(ItemIndex); 
SetItemBindState(ItemIndex, -2)
ConsumeEquiproomItem(1,6,1,4904,-1)
end
----------------------------------------------------------------------------------------------------------------------
function NgaMy() 
	local tbOpt = {
		{"Nga My Kiếm",NgaMyKiem},
		{"NGa My Chưởng",NgaMyChuong},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn chọn môn phái nào?<color>", tbOpt)
end

function NgaMyKiem() 
ItemIndex = AddGoldItem(0,796)
ITEM_SetExpiredTime(ItemIndex, 4320);
SyncItem(ItemIndex); 
SetItemBindState(ItemIndex, -2)
ConsumeEquiproomItem(1,6,1,4904,-1)
end

function NgaMyChuong() 
ItemIndex = AddGoldItem(0,801)
ITEM_SetExpiredTime(ItemIndex, 4320);
SyncItem(ItemIndex); 
SetItemBindState(ItemIndex, -2)
ConsumeEquiproomItem(1,6,1,4904,-1)
end
----------------------------------------------------------------------------------------------------------------------
function ThieuLam() 
	local tbOpt = {
		{"Thiếu Lâm Quyền",ThieuLamQuyen},
		{"Thiếu Lâm Đao",ThieuLamDao},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn chọn môn phái nào?<color>", tbOpt)
end

function ThieuLamQuyen() 
ItemIndex = AddGoldItem(0,769)
ITEM_SetExpiredTime(ItemIndex, 4320);
SyncItem(ItemIndex); 
SetItemBindState(ItemIndex, -2)
ConsumeEquiproomItem(1,6,1,4904,-1)
end

function ThieuLamDao() 
ItemIndex = AddGoldItem(0,776)
ITEM_SetExpiredTime(ItemIndex, 4320);
SyncItem(ItemIndex); 
SetItemBindState(ItemIndex, -2)
ConsumeEquiproomItem(1,6,1,4904,-1)
end
----------------------------------------------------------------------------------------------------------------------
function ThienVuong() 
ItemIndex = AddGoldItem(0,793)
ITEM_SetExpiredTime(ItemIndex, 4320);
SyncItem(ItemIndex); 
SetItemBindState(ItemIndex, -2)
ConsumeEquiproomItem(1,6,1,4904,-1)
end
----------------------------------------------------------------------------------------------------------------------