-------------------------------Play Music-------------------------------------------
tbMusic = {
	[1] = { szName = "EDM Gaming Music" , szLink = "\\music\\EDMGamingMusicMixCovered.mp3"},
	[2] = { szName = "Nhạc không biết tên" , szLink = "\\music\\vdel.mp3"},
	[3] = { szName = "Những giây phúc bình yên" , szLink = "\\music\\BinhYenNhungPhutGiay.mp3"},
	[4] = { szName = "Chắc ai đó sẽ về (New Version)" , szLink = "\\music\\ChacAiDoSeVeNewVersion.mp3"},
	[5] = { szName = "Chúng ta không thuộc về nhau" , szLink = "\\music\\ChungTaKhongThuocVeNhau.mp3"},
	[6] = { szName = "Em của ngày hôm qua" , szLink = "\\music\\EmCuaNgayHomQua.mp3"},
	[7] = { szName = "Nắng ấm xa dần" , szLink = "\\music\\NangAmXaDan.mp3"},
	[8] = { szName = "Nắng ấm xa dần (remix)" , szLink = "\\music\\NangAmXaDanOnionnRemix.mp3"},
	[9] = { szName = "Như ngày hôm qua" , szLink = "\\music\\NhuNgayHomQua.mp3"},
	[10] = { szName = "Remember Me" , szLink = "\\music\\RememberMe.mp3"},
	[11] = { szName = "You Of Yesterday" , szLink = "\\music\\YouOfYesterday.mp3"},
}
function takeMusic()
	local szTitle = "Xin chào ! Đại hiệp nghe nhạc gì ?"
	local tbOpt= {}
	for i = 1 , getn(tbMusic) do
		tinsert(tbOpt,{tbMusic[i].szName,playMusic,{i}})
	end
	tinsert(tbOpt,{"Kết thúc đối thoạ"})
	CreateNewSayEx(szTitle, tbOpt)
end
function playMusic(nIndex)
	PlayMusic(tbMusic[nIndex].szLink)
end
--------------------------------------------------------------------------------