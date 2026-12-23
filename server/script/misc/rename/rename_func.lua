-------------------------------------------------------------------------
-- FileName		:	rename_func.lua
-- Author		:	lailigao
-- CreateTime	:	2006-07-02 16:38:37
-- Desc			:	在线改名功能
-- Include("\\script\\misc\\rename\\rename_func.lua")
---------------------------------------------------------------------------

Include("\\script\\global\\rename_head.lua")

-- 重名玩家更改角色名对话
function func_online_rename_role(strInfo, strError)
	if (check_renamerole() == 1) then
		Say(strInfo,
			3,
			"<#> Tìm hiểu tên nhân vật còn sử dụng được không/query_rolename",
			"<#> Thay đổi tên nhân vật của mình/change_rolename",
			"<#> Để lần sau ta thay đổi vậy/cancel");
	else
		deny(strError)
	end
end

-- 查询角色名
function query_rolename()
	AskClientForString("on_query_rolename", "", 1, 20, "<#> Xin nhập tên nhân vật cần tìm hiểu");
end

function on_query_rolename(new_name)
	QueryRoleName(new_name);
end

-- 重名玩家更改角色名
function change_rolename()
	Say("<#> Các bước cụ thể: Rời Bang Hội nếu có, đối thoại với NPC, nhập tên nhân vật cần thay đổi vào, bạn sẽ tự động rời mạng. Sau 3 phút đăng nhập lại, nếu tên nhân vật đã thay đổi thì được xem đổi tên thành công; nếu chưa thay đổi, mời bạn thực hiện lại các bước trên. Nếu xuất hiện một số hiện tượng lạ xin liên hệ GM giải quyết.",
		2,
		"<#> Bắt đầu thay đổi tên nhân vật/change_rolename2",
		"<#> Để ta suy nghĩ lại/cancel")
end

function change_rolename2()
	local _, nTongId = GetTongName()
	if (nTongId ~= 0) then
		Msg2Player(" <color=green>Đại hiệp đã có Bang Hội không thể tiến hành thao tác này!<color>")
		return
	end
	AskClientForString("on_change_rolename", "", 1, 20, "<#> Xin nhập tên nhân vật mới vào");
end

function on_change_rolename(new_name)
	if (check_renamerole() == 1) then
		if (GetName() == new_name) then
			Talk(1, "", "<#> Bạn muốn đổi tên gì?")
		else
			RenameRole(new_name);
		end
	end
end

-- 重名帮会更改帮会名
function online_rename_tong(strInfo, strError)
	if (check_renametong() == 1) then
		Say(strInfo,
			3,
			"<#> Kiểm tra tên Bang hội còn sử dụng được không?/query_tongname",
			"<#> Sửa đổi tên Bang hội của mình/change_tongname",
			"<#> Để lần sau ta thay đổi vậy/cancel")
	else
		deny(strError)
	end
end

-- 查询帮会名
function query_tongname()
	AskClientForString("on_query_tongname", "", 1, 20, "<#> Xin nhập tên Bang hội muốn tìm hiểu");
end

function on_query_tongname(new_tong)
	if (check_renametong() == 1) then
		QueryTongName(new_tong)
	end
end

-- 更改帮会名
function change_tongname()
	Say("<#> Các bước cụ thể: Đối thoại với NPC, nhập tên bang hội cần thay đổi vào, bạn sẽ tự động rời mạng. Sau 3 phút đăng nhập lại, nếu tên bang hội đã thay đổi thì được xem đổi tên thành công; nếu chưa thay đổi, mời bạn thực hiện lại các bước trên. Nếu xuất hiện một số hiện tượng lạ xin liên hệ GM giải quyết.", 
		2,
		"<#> Bắt đầu thay đổi tên Bang hội/change_tongname2",
		"<#> Để ta suy nghĩ lại/cancel");
end

function change_tongname2()
	AskClientForString("on_change_tongname", "", 1, 20, "<#> Xin nhập tên Bang hội mới vào");
end

function on_change_tongname(new_tong)
	if (GetTongMaster() ~= GetName()) then
		Talk(1, "", "<#> Chỉ có bang chủ mới có thể thay đổi tên Bang hội")
	elseif (check_renametong() == 1) then
		old_tong, res = GetTong()
		if (res == 1 and old_tong ~= "") then
			if (old_tong == new_tong) then
				Say("<#> Không thể thay đổi tên Bang hội giống nhau", 1, "<#> Biết rồi!/cancel")
			else
				RenameTong(old_tong, new_tong)
			end
		end
	end
end

function deny(strError)
	Say(strError,
		1,
		"<#> Biết rồi!/cancel")
end
