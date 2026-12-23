--执子之手卡

--by yfeng
Include ("\\script\\event\\chinesenewyear\\eventhead.lua")

NUMPERMIN = 0  --分钟内拾取的卡数量
LASTTIME = 0 --上一次拾取时的时间

TID_VALIDATION = 501
TID_CARDNUMBER = 502
GETBYTE = 2

function ComputeTime()
	 return tonumber((((date("%m")-1)*30+date("%d")-1)*24+date("%H"))*60+date("%M"))
end

function main(idx)
	return 1
end

function IsPickable( nItemIndex, nPlayerIndex )
	return 1
end

function PickUp( nItemIndex, nPlayerIndex )
	if(not CHINESENEWYEAR) then
		return 0
	end
	local oldPlyIdx = PlayerIndex
	PlayerIndex = nPlayerIndex
	local size = GetTeamSize()
	local myName = GetName()
	local mySex = GetSex()
	local myCode = GetTask(TID_VALIDATION)
	local myNum = GetByte(GetTask(TID_CARDNUMBER),GETBYTE)
	local myLevel = GetLevel()
	if(size < 2) then --
		Msg2Player("Bạn được 1 Uyên Ương Mật, nhưng kẻ cô đơn như bạn không thể mở công năng của thẻ này!")
		PlayerIndex = oldPlyIdx
		return 0
	end
	if(size > 2) then
		Msg2Player("Bạn được 1 Uyên Ương Mật, nhưng nhiều người thế, bạn không biết cùng ai để mở công năng của thẻ này!")
		PlayerIndex = oldPlyIdx
		return 0
	end
	local otherIndex = GetTeamMember(1)
	if( otherIndex == nPlayerIndex) then
		otherIndex = GetTeamMember(2)
	end
	PlayerIndex = otherIndex
	otherName = GetName()
	otherSex = GetSex()
	otherCode = GetTask(TID_VALIDATION)
	otherNum = GetByte(GetTask(TID_CARDNUMBER),GETBYTE)
	otherLevel = GetLevel()
	PlayerIndex = nPlayerIndex
	if(otherSex == mySex) then
		Msg2Player("Bạn được Uyên Ương Mật, nhưng không thể mở công năng của thẻ cho hai bạn cùng giới!")
		PlayerIndex = oldPlyIdx
		return 0
	end
	if(myCode == otherCode and myCode ~=0) then  --验证码相同
		if(myNum == otherNum) then --有情人，卡的数量一样。
			myNum = myNum + 1  --卡片数量累加
			otherNum = myNum
			Msg2Player("Bạn được Uyên Ương Mật, giúp cho duyên phận của bạn và     "..otherName.."thêm gần nhau hơn. Hiện nay, bạn đã tích lũy"..myNum.."Uyên Ương Mật.")
			AddOwnExp(myLevel * (20+0.1*myLevel)-10)
			SetTask(TID_CARDNUMBER,SetByte(GetTask(TID_CARDNUMBER),GETBYTE,myNum)) --回写信息
			PlayerIndex = otherIndex
			Msg2Player(myName.."được 1 Uyên Ương Mật, giúp cho duyên phận của các bạn thêm gần nhau hơn. Hiện nay, bạn đã tích lũy"..otherNum.."Uyên Ương Mật.")
			AddOwnExp(otherLevel * (10+0.07*otherLevel))
			SetTask(TID_CARDNUMBER,SetByte(GetTask(TID_CARDNUMBER),GETBYTE,myNum)) --回写信息
			if(myNum > 98) then --达到99个，与子偕老啦
				myNum = 0
				PlayerIndex = nPlayerIndex
				AddSkillState(530,15,1,2*60*60*18)
				AddSkillState(533,1,1,2*60*60*18)
				Msg2Player("Bạn đã tích lũy được 99 Uyên Ương Mật! Bạn và "..otherName.."cùng mở công năng của thiệp này. Bạn nhận được tăng thêm 30 điểm may mắn trong 2 giờ.")
				SetTask(TID_CARDNUMBER,SetByte(GetTask(TID_CARDNUMBER),GETBYTE,myNum)) --回写信息
				PlayerIndex = otherIndex
				AddSkillState(530,15,1,2*60*60*18)
				AddSkillState(533,1,1,2*60*60*18)
				Msg2Player("Bạn đã tích lũy được 99 Uyên Ương Mật! Bạn và "..myName.."cùng mở công năng của thiệp này. Bạn nhận được tăng thêm 30 điểm may mắn trong 2 giờ.")
				SetTask(TID_CARDNUMBER,SetByte(GetTask(TID_CARDNUMBER),GETBYTE,myNum)) --回写信息
			end
			PlayerIndex = oldPlyIdx
			return 0
		end
		--移情别恋的一对
		if(myNum > otherNum) then --我比她卡多
			myNum = myNum - 1
			if(myNum ~= otherNum) then --损失了，还不等，没缘份啊
				otherNum = otherNum + 1  --你们的缘分再近一点。 :)
			end
		else  --她比我卡多
			myNum = myNum + 1  --加一个
			if(myNum ~=otherNum) then
				otherNum = otherNum - 1
			end
		end
		PlayerIndex = nPlayerIndex
		Msg2Player("Bạn được 1 Uyên Ương Mật, cùng"..otherName.."duyên phận thêm gần nhau hơn. Bạn hiện đã tích lũy được"..myNum.."Uyên Ương Mật.")
		SetTask(TID_CARDNUMBER,SetByte(GetTask(TID_CARDNUMBER),GETBYTE,myNum)) --回写信息
		PlayerIndex = otherIndex
		Msg2Player(myName.."được 1 Uyên Ương Mật, duyên phận của bạn thêm gần nhau hơn. Hiện nay, bạn tích lũy được"..otherNum.."Uyên Ương Mật.")
		SetTask(TID_CARDNUMBER,SetByte(GetTask(TID_CARDNUMBER),GETBYTE,otherNum)) --回写信息
		PlayerIndex = oldPlyIdx
		return 0
	end
	--验证码不同，或者都是0
	local code = GetValidateCode(nPlayerIndex)
	Msg2Player("Bạn được 1 Uyên Ương Mật, đồng thời cùng"..otherName.."bắt đầu bắt đầu cuộc tình duyên. ")
	SetTask(TID_VALIDATION,code)
	PlayerIndex = otherIndex
	Msg2Player(myName.."ược 1 Uyên Ương Mật, đồng thời cùng bạn bắt đầu cuộc tình duyên.")
	SetTask(TID_VALIDATION,code)
	PlayerIndex = oldPlyIdx
	return 0
end

function GetValidateCode(plyIdx)
	local oPID = PlayerIndex
	PlayerIndex = plyIdx
	local mid = GetWorldPos()
	PlayerIndex = oPID
	local time = ComputeTime() --(((date("%m")-1)*30+date("%d")-1)*24+date("%H"))*60+date("%M")
	
	if(time == LASTTIME) then
		NUMPERMIN = NUMPERMIN + 1
	---+----------------+---------+-------+
	---|   LASTTIME     |  MAPID  |NUM/MIN|
	---+----------------+---------+-------+
	---|    16 BIT      |  9 BIT  |  7BIT |
	---+----------------+---------+-------+
	---|     65535      |   511   |  127  |
	---+----------------+---------+-------+
		return LASTTIME * 65536 + mid*128 + NUMPERMIN
	end
	LASTTIME = time
	NUMPERMIN = 0
	return LASTTIME * 65536 + mid*128 + NUMPERMIN
end
