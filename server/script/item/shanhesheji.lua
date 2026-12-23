function main()
--增加一块碎石

AddEventItem(351);
Msg2Player("Chúc mừng Bạn! Bạn lấy được một miếng địa đồ sơn hà xã tắc ");
Name = GetName();
str = format("Chúc mừng! %s nhận được một mảnh bản đồ Sơn Hà Xã Tắc!", Name);
AddGlobalNews(str);
WriteLog(date("%m%d%H%M")..str);
DelObject();
end;