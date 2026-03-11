SetTimer, close_window, 100
return

SetTitleMatchMode, 2

global hard_id, user_name, expire_date

global full_name, folder_name, model_name, ext_name, drive_name, file_attribute, org_folder, orgpcb_name, workpcb_name
global aoi_export_folder, bbt_export_folder, drill_export_folder, film_export_folder, metal_export_folder, aoi_export_file, bbt_export_file, drill_export_file, film_export_file, metal_export_file, org_folder, bbt_file
global cam_info_file, layer_max, layer_min, inn_layer_min, inn_layer_max, build_up, core_exist, ivh_comp, ivh_sold, hot_press, via_type, large_window, core_comp, core_sold

global master_working_paper, working_paper, working_paper_txt
global master_press_paper, press_paper, press_paper_txt
global master_cam_paper, cam_paper, cam_paper_txt
global master_drill_paper, drill_paper, drill_paper_txt

global pcb_area_xsize, pcb_area_ysize, pnl_xsize, pnl_ysize, stack_dist
global delevery, working_pnl_ea, thickness, surface_treat, psr_color
global silk_color, customer
global outer_copper_1, inner_copper_1, adding_text

global master_etc_paper, etc_paper, etc_paper_txt
global current_sheet, array_file, press_file, file_attribute

global pnl_xsize, pnl_ysize, pnl_array_xea, pnl_array_yea
global pnl_array_xea2, pnl_array_yea2, array_xea, array_yea
global array_ea, pnl_array_ea
global company, delevery_ea

global full_name, model_name, folder_name, ext_name, drive_name
global aoi_export_folder, bbt_export_folder, drill_export_folder
global film_export_folder, pnl_export_folder, inkjet_export_folder, ldi_export_folder
global aoi_export_file, bbt_export_file, film_export_file, inkjet_export_file
global ldi_export_file, drill_export_file, panel_export_file, metal_folder
global backup_sub_folder, backup_main_folder, backup_drill_folder, customer
global append_spec_2

global work := 0

close_window:
{
	FileEncoding, CP949
	Driveget,hard_id,serial,C:\
	user_accept := 0
	FormatTime, current_date,, yyyyMMdd

	company_file := "C:\ACT_60\Tools\company.info"
	current_folder := "C:\ACT_60\Scr(main)\scrtemp\current_folder"
	if FileExist(company_file) {
		FileReadLine, company_name, %company_file%, 1
		company := LTrim(company_name)
		StringLower, company, company
	} else {
		company := ""
	}

	company_list := ["dmt", "gaon", "hwanduk", "intime", "mjt", "eunsung", "hado", "plustech", "flex"]

	if FileExist(current_folder) {
		FileReadLine, db_name, %current_folder%, 1
		StringLower, db_name, db_name
	}

	if (company = "hwanduk")
	{
		version := "patch"

		;;강봉군
		user_serial := "148602285"
		user_name := "user"
		if (user_name = A_UserName) and (user_serial = hard_id)
		{
			user_accept := 1
		}
		;;이재근
		user_serial := "1821026232"
		user_name := "user"
		if (user_name = A_UserName) and (user_serial = hard_id)
		{
			user_accept := 1
		}
		user_serial := "2249897886"
		;;;;user_name := "ksh"
		if (user_serial = hard_id)
		{
			version := "superviser"
			user_accept := 1
		}
		;;BBT
		user_serial := "3636125264"
		user_name := "Q"
		if (user_name = A_UserName) and (user_serial = hard_id)
		{
			user_accept := 1
		}
		user_serial := "3636125264"
		user_name := "Q1"
		if (user_name = A_UserName) and (user_serial = hard_id)
		{
			user_accept := 1
		}

		;;== auto1
		user_serial := "2026075827"
		user_name := "user"
		if (user_name = A_UserName) and (user_serial = hard_id)
		{
			user_accept := 1
		}

		;;== auto2
		user_serial := "2121302038"
		user_name := "user"
		if (user_name = A_UserName) and (user_serial = hard_id)
		{
			user_accept := 1
		}
	}

	if (company = "intime")
	{
		version := "patch"

		;;사양
		user_serial := "2431246768"
		user_name := "MyComputer"
		if (user_name = A_UserName) and (user_serial = hard_id)
		{
			user_accept := 1
		}
		;;캠
		user_serial := "1924319332"
		user_name := "user"
		if (user_name = A_UserName) and (user_serial = hard_id)
		{
			user_accept := 1
		}
		;;임준형
		user_serial := "839048326"
		user_name := "User"
		if (user_name = A_UserName) and (user_serial = hard_id)
		{
			user_accept := 1
		}
	}

	if (company = "gaon")
	{
		version := "patch"

		;; 최찬욱 팀장
		user_serial := "1848525959"
		user_name := "ccu"
		if (user_name = A_UserName) and (user_serial = hard_id)
		{
			user_accept := 1
		}

		;; 신영주과장
		user_serial := "1655483434"
		user_name := "cam-1"
		if (user_name = A_UserName) and (user_serial = hard_id)
		{
			user_accept := 1
		}

		;; 박윤호
		user_serial := "2386537473"
		user_name := "CAM11"
		if (user_name = A_UserName) and (user_serial = hard_id)
		{
			user_accept := 1
		}

		;; 김태환사원
		user_serial := "214920957"
		user_name := "cam10"
		if (user_name = A_UserName) and (user_serial = hard_id)
		{
			user_accept := 1
		}

		;; 한준호주임
		user_serial := "3325423290"
		user_name := "CAM11"
		if (user_name = A_UserName) and (user_serial = hard_id)
		{
			user_accept := 1
		}
	}

	if (company = "mjt")
	{
		version := "patch"

		;; 음경완 2024.08.01
		user_serial := "953103225"
		user_name := "사양실-1"
		if (user_name = A_UserName) and (user_serial = hard_id)
		{
			user_accept := 1
		}
	}

	user_serial := "3969979307"
	if  (user_serial = hard_id)
	{
		;;;; 임봉순
		version := "superviser"
		user_accept := 1
	}

	user_serial := "2263884169"
	if  (user_serial = hard_id)
	{
		;;;; 임봉순
		version := "superviser"
		user_accept := 1
	}

	user_serial := "1747066555"
	if  (user_serial = hard_id)
	{
		;;;; 임봉순
		version := "superviser"
		user_accept := 1
	}

	;;song
	user_serial := "1342919730"
	;;;;user_name := "ROOTCAM"
	if (user_serial = hard_id)
	{
		version := "superviser"
		user_accept := 1
	}

	user_serial := "1960262689"
	if  (user_serial = hard_id)
	{
		;; 박건태
		version := "superviser"
		user_accept := 1
	}

	user_serial := "1220323359"
	if  (user_serial = hard_id)
	{
		;; davincu3
		version := "superviser"
		user_accept := 1
	}

	if ((current_date > expire_date) and (version = "demo") and (version <> "superviser" ))
	{
		user_accept := 0
		msgbox, "Your DEMO Over!!!"
		exitapp
	}

	if (user_accept = 0)
	{
		msgbox, "Can Not Accepted!!!"
		exitapp
	}

	IfWinExist, Composite to Layer
	{
		winkill, Composite to Layer
	}

	IfWinExist, Move Tooling Origin
	{
		ControlClick, 예(&Y), Move Tooling Origin,,,,NA
		winkill, Move Tooling Origin
	}
	IfWinExist,, Undersizing results in dcode less than one mil, one mil used.
	{
		ControlClick, 확인, Tooling Origin,,,,NA
		winkill,, Undersizing results in dcode less than one mil, one mil used
	}

	IfWinExist,Raster Polygon to Vector Filled, Convert this data into a Vector Filled Polygon?
	{
		ControlClick, 확인, Tooling Origin,,,,NA
		winkill,Raster Polygon to Vector Filled, Convert this data into a Vector Filled Polygon?
	}

	IfWinExist,, Line cannot be split at that vertex
	{
		ControlClick, 확인, No Action Taken,,,,NA
		winkill,, Line cannot be split at that vertex
	}

	IfWinExist,, Convert any segmented arcs in the selected items to true arcs?
	{
		ControlClick, 확인, Segment->Arcs,,,,NA
	}

	IfWinExist,, Netlist import done, found no errors.
	{
		ControlClick, 확인, Import Netlist,,,,NA
		winkill,, Netlist import done, found no errors
	}

	IfWinExist,, Did not find a Top and a Bottom layer
	{
		ControlClick, 예(&Y), Net Extract,,,,NA
		winkill,, Did not find a Top and a Bottom layer
	}

	IfWinExist,, Use Info->Find DRC to View violations.
	{
		window_exist := 1
		while(window_exist = 1)
		{
			ControlClick, 아니요(&N), DRC,,,,NA
			IfWinNotExist,, Use Info->Find DRC to View violations.
			{
				window_exist := 0
			}
		}
	}

	ifwinexist,Export Aperture, May crash some photoplotters!
	{
		window_exist := 1
		while(window_exist = 1)
		{
			ControlClick, Button4, Export Aperture, Show this message again
			ControlClick, Button1,Export Aperture,OK,,, NA
			IfWinNotExist, Export Aperture, May crash some photoplotters!
			{
				window_exist := 0
			}
		}
	}

	ifwinexist, teardrop.err
	{
		window_exist := 1
		while(window_exist = 1)
		{
			winkill, teardrop.err
			IfWinNotExist, teardrop.err
			{
				window_exist := 0
			}
		}
	}

	IfWinExist, External Netlist Import Completed.
	{
		ControlClick, Button2,External Netlist Import Completed.,Do not show this message again.,,,NA
		ControlClick, Button1,External Netlist Import Completed., OK,,,NA
		winkill, External Netlist Import Completed.
	}
	IfWinExist, ahk_exe CAMNT95.EXE,A PADS Company
	{
		ControlClick, Button1,,OK,,, NA
	}
}
return

^Numpad0::
{
	weekofyear := %A_YWeek%
	StringRight, weekofyear, weekofyear, 4
	Gui, Font, s15, Verdana
	Gui, Add, ListBox, h1200 w300 r9 vwork, 파일명변경압축풀기|자동인풋|저장자동|60저장|배열정보저장|비비티로원본복사압축|데이터백업|작지만들기|적층발주서
	Gui, Font, s10, Verdana
	Gui, Add, Text,, {F2} = Tools\input.scr
	Gui, Add, Text,, {F3} = Tools\covered_data_execute.scr
	Gui, Add, Text,, {F4} = Tools\land_cut_execute.scr
	Gui, Add, Text,, {F5} = Tools\eop_execute.scr
	Gui, Add, Text,, WeekofYear : %weekofyear%
	Gui, Add, Text,, MASTER (작지).xls 바탕화면

	Gui, Add, Button, gOk, OK
	Gui, Show
}
return

GuiClose:  ; GUI 창 닫기 버튼 클릭 시
GuiEscape: ; ESC 키로 GUI 닫기 시
{
    SendMessage, 0x184, , , ListBox ; ListBox 상태 처리 (예: 선택된 항목 읽기)
    Gui, Destroy                   ; GUI 닫기
    return
}

Ok:
{
	Gui,submit,nohide
	Gui, Destroy
	SendMessage, 0x184, , ,ListBox

	if (work = "파일명변경압축풀기")
	{
		FileSelectFile, full_name, , *C:\1\, 파일 선택, *

		if (full_name = "")
		{
			MsgBox, 48, 오류, 파일이 선택되지 않았습니다.
			return
		}

		if (!FileExist(full_name))
		{
			MsgBox, 48, 오류, 유효한 파일을 선택하세요.
			return
		}

		FileGetAttrib, attributes, %full_name%
		if InStr(attributes, "D")  ; "D"는 디렉터리를 나타냄
		{
			MsgBox, 48, 오류, 선택된 경로가 파일이 아닙니다.
			return
		}

		file_attribute := FileExist(full_name)
		SplitPath, full_name, model_name, folder_name, ext_name,, drive_name
		org_folder := full_name . "\ORG\"

		new_model_name := model_name
		stringupper, new_model_name, new_model_name
		StringReplace, new_model_name, new_model_name, (GBR), , all
		StringReplace, new_model_name, new_model_name, -GBR, , all
		StringReplace, new_model_name, new_model_name,  _GERBER, , all
		StringReplace, new_model_name, new_model_name, -GERBER, , all
		StringReplace, new_model_name, new_model_name, -(GERBER), , all

		ext_length := StrLen(ext_name) ; 확장자의 길이를 계산
		base_name := SubStr(new_model_name, 1, -ext_length - 1) ; 점(.) 포함

		special_chars := "_`;,!@#$%^&*()-+=[]{}|\,;'\""<>?/~ .,"
		Loop, Parse, special_chars
		{
			Loop, Parse, special_chars
			{
				StringReplace, base_name, base_name, %A_LoopField%, -, All
			}
		}

		while (SubStr(base_name, 1, 1) = "-") {
			base_name := SubStr(base_name, 2)
			base_name := Trim(base_name)
		}

		while (SubStr(base_name, StrLen(base_name), 1) = "-") {
			base_name := SubStr(base_name, 1, StrLen(base_name) - 1) ; 마지막 문자 제거
			base_name := Trim(base_name)
		}
		StringReplace, base_name, base_name, --, -, All

		new_model_name := trim(base_name)
		new_file_name := folder_name . "\" . new_model_name . "." . ext_name

		FileMove, %full_name%, %new_file_name%, 1  ;;; 파일 이름 변경
		alz_new_file_name := """" new_file_name """"
		alz_folder_name := """" folder_name . "\" """"
		run, ALZipCon.exe -x -oa %alz_new_file_name% %alz_folder_name%   ;;; 압축 풀기
		sleep, 1000
		StringTrimRight, new_folder_name, new_file_name, 4
		org_folder := new_folder_name . "\ORG"
		FileCreateDir, %org_folder%
		FileMove, %new_file_name%, %org_folder%, 1  ;;; 압축 파일 이동
	}

	if (work = "자동인풋")
	{
		FileSelectFolder, full_name, *C:\1\, 3
		file_attribute := FileExist(full_name)
		SplitPath, full_name, model_name, folder_name, ext_name,, drive_name

		SetTitleMatchMode, 2
		run, C:\ACT_90\camnt95.exe
		winwait,  Untitled - CAM350 V 9.5

		string_to_delete := ""
		Gui, Font, s15, Verdana
		Gui, Add, ListBox, h800 w300 r6 vcad, ALLEGRO|PADS_COMP|PADS_ART|CR5000|ORCAD|OTHER_CASE
		Gui, Add, text,, STRING_TO_DELETE
		Gui, Add, Edit, r1 vstring_to_delete w300
		Gui, Add, Button, gOk2, Ok
		Gui, Show
		return
	}

	if (work = "저장자동")
	{
		FileSelectFolder, full_name, *C:\1\, 3
		file_attribute := FileExist(full_name)
		SplitPath, full_name, model_name, folder_name, ext_name,, drive_name

		scrfile_name := "C:\ACT_60\Tools\input.scr"
		FileDelete, %scrfile_name%
		append_text := """" scrfile_name """"
		org_folder := full_name . "\ORG\"

		orgpcb_name := full_name . "\ORG\" . model_name . "_org.cam"
		workpcb_name := full_name . "\" . model_name . ".cam"

		FileAppend, `nsetsaveasfile@ "%orgpcb_name%", %scrfile_name%
		FileAppend, `nsetsaveasfile@ "%workpcb_name%", %scrfile_name%

		SetTitleMatchMode, 2

		winwait, Untitled - CAM350 V 9.5
		WinActivate, Untitled - CAM350 V 9.5
		WinWaitActive, Untitled - CAM350 V 9.5
		send, ^{F10}
	}

	if (work = "60저장")
	{
		FileSelectFile, full_name, *C:\1\, 3
		file_attribute := FileExist(full_name)
		SplitPath, full_name, model_name, folder_name, ext_name,, drive_name

		scrfile_name := "C:\ACT_60\Tools\input.scr"
		FileDelete, %scrfile_name%
		append_text := """" scrfile_name """"

		workpcb_name := full_name

		FileAppend, `nexport_60_database@ "%workpcb_name%", %scrfile_name%

		SetTitleMatchMode, 2
		StringLen, model_length, model_name
		StringLen, ext_length, ext_name
		model_length := model_length - ext_length - 1

		StringLeft, model_name, model_name, %model_length%

		Stringlower,model_title,model_name
		model_title := model_title . ".pcb"
		winget,parent_id,Pid,%model_title%

		if (parent_id = "")
		{
			Stringupper, model_title, model_name
			model_title := model_title . ".pcb"
			winget,parent_id,Pid,%model_title%
		}

		if (parent_id = "")
		{
			Stringupper, model_title, model_name
			model_title := model_title . ".PCB"
			winget,parent_id,Pid,%model_title%
		}

		if (parent_id = "")
		{
			Stringlower,model_title,model_name
			model_title := model_title . ".cam"
			winget,parent_id,Pid,%model_title%
		}

		if (parent_id = "")
		{
			Stringupper, model_title, model_name
			model_title := model_title . ".cam"
			winget,parent_id,Pid,%model_title%
		}

		if (parent_id = "")
		{
			Stringupper, model_title, model_name
			model_title := model_title . ".CAM"
			winget,parent_id,Pid,%model_title%
		}

		if (parent_id = "")
		{
			msgbox, "WINDOW PROCESS의 ID가 잡히지 않습니다."
		}

		WinWaitActive, %model_title%
		send, {F2}
	}

	if (work = "배열정보저장")
	{
		FileSelectFolder, full_name, *C:\1\, 3
		file_attribute := FileExist(full_name)
		SplitPath, full_name, model_name, folder_name, ext_name,, drive_name
		array_file := "C:\ACT_60\Scr(main)\scrtemp\" . model_name . "_array.kac"

		SetTitleMatchMode, 2
		WinActivate, KwickFit
		Send,{Alt Down}fetc{Alt Up}
		winwait, Save KwickFit Comma Delimited ASCII File
		ControlSetText,Edit1,%array_file%,Save KwickFit Comma Delimited ASCII File

		IfWinExist, Save KwickFit Comma Delimited ASCII File
		{
			window_exist := 1

			while(window_exist = 1)
			{
				ControlClick, 저장(&S), Save KwickFit Comma Delimited ASCII File,,,,NA
				IfWinNotExist, Save KwickFit Comma Delimited ASCII File
				{
					window_exist := 0
				}

				IfWinExist, 다른 이름으로 저장 확인
				{
					window_exist2 := 1
					while(window_exist2 = 1)
					{
						ControlClick, Button1, 다른 이름으로 저장 확인,예(&Y),,,NA
						IfWinNotExist, 다른 이름으로 저장 확인
						{
							widnwo_exist2 := 0
						}
					}
				}
			}
		}
	}

	if (work = "비비티로원본복사압축")
	{
		FileSelectFolder, full_name, *C:\1\, 3
		file_attribute := FileExist(full_name)
		SplitPath, full_name, model_name, folder_name, ext_name,, drive_name

		if (company  = "hwanduk")
		{
			aoi_export_folder          := full_name . "\AOI\*.*"
			outer_aoi_export_folder    := full_name . "\AOI(OUTER)\*.*"
			bbt_export_folder          := full_name . "\BBT\*.*"
			drill_export_folder        := full_name . "\DRILL_ROUTER\*.*"
			film_export_folder         := full_name . "\FILM\*.*"
			pnl_export_folder          := full_name . "\PNL\*.*"
			inkjet_export_folder       := full_name . "\INK\*.*"
			ldi_export_folder          := full_name . "\LDI\*.*"

			aoi_export_file            := full_name . "\AOI\" . model_name . "(AOI).ZIP"
			outer_aoi_export_file      := full_name . "\AOI(OUTER)\" . model_name . "(AOI).ZIP"
			bbt_export_file            := full_name . "\BBT\" . model_name . "(BBT).ZIP"
			film_export_file           := full_name . "\FILM\" . model_name . "(FILM).zip"
			inkjet_export_file         := full_name . "\INK\" . model_name . ".zip"
			ldi_export_file            := full_name . "\LDI\" . model_name . ".zip"
			drill_export_file          := full_name . "\" . model_name . ".ZIP"
			panel_export_file          := full_name . "\" . model_name . ".LZH"

			drill_copy_file            := full_name . "\DRILL_ROUTER\" . model_name . ".drl"
			outer_aoi_copy_folder      := full_name . "\AOI(OUTER)\"
			file_copy(drill_copy_file, outer_aoi_copy_folder)

			;;== ORG 폴더에서 BBT 폴더로 복사
			org_folder := full_name . "\ORG\"
			bbt_folder := full_name . "\BBT\"
			fileExtensions := ["*.zip", "*.lzh", "*.alz", "*.arj", "*.rar", "*.egg", "*.tar", "*.tgz"]

			Loop, % fileExtensions.MaxIndex()
			{
				sourceFile := org_folder . "\" . fileExtensions[A_Index]  ; 소스 파일 경로
				file_copy(sourceFile, bbt_folder)
			}

			;;== 작업폴더 압축
			CompressFolder(aoi_export_folder, aoi_export_file)
			CompressFolder(outer_aoi_export_folder, outer_aoi_export_file)
			CompressFolder(bbt_export_folder, bbt_export_file)
			CompressFolder(film_export_folder, film_export_file)
			CompressFolder(inkjet_export_folder, inkjet_export_file)
			CompressFolder(ldi_export_folder, ldi_export_file)
			CompressFolder(drill_export_folder, drill_export_file)

			;;== drill_export_file 생성 되기를 기다린다.
			WaitTime := 10000
			Start := A_TickCount
			Loop
			{
				IfExist, %drill_export_file%
				{
					break
				}
				if (A_TickCount - Start > WaitTime)
				{
					MsgBox, 파일이 없습니다.
					break
				}
				Sleep, 100
			}
			file_copy(drill_export_file, panel_export_file)

			metal_folder := full_name . "\METAL\"
			fileNames := ""
			folderNames := ""
			Loop, %metal_folder%\*.*, 2 ; 2는 폴더만 검색
			{
				folderName := A_LoopFileName
				metal_folder_name := metal_folder . folderName . "\*.*"
				metal_file_name := """" . metal_folder . folderName . ".zip" . """"

				CompressFolder(metal_folder_name, metal_file_name)
			}
		}

		if (company = "dmt" || company = "gaon")
		{
			aoi_export_folder          := full_name . "\" . model_name . "(AOI)\*.*"
			bbt_export_folder          := full_name . "\" . model_name . "(BBT)\*.*"
			drill_export_folder        := full_name . "\" . model_name . "(DRILL_ROUTER)\*.*"
			film_export_folder         := full_name . "\" . model_name . "(FILM)\*.*"
			metal_export_folder        := full_name . "\" . model_name . "(METAL)\*.*"
			pnl_export_folder          := full_name . "\" . model_name . "(PNL)\*.*"
			inkjet_export_folder       := full_name . "\" . model_name . "(INK)\*.*"

			aoi_export_file            := full_name . "\" . model_name . "(AOI)\" . model_name . "(AOI).ZIP"
			bbt_export_file            := full_name . "\" . model_name . "(BBT)\" . model_name . "(BBT).ZIP"
			film_export_file           := full_name . "\" . model_name . "(FILM)\" . model_name . "(FILM).zip"
			metal_export_file          := full_name . "\" . model_name . "(METAL)\" . model_name . "(METAL).zip"
			inkjet_export_file         := full_name . "\" . model_name . "(INK)\" . model_name . "(INK).zip"
			drill_export_file          := full_name . "\" . model_name . "(DRILL_ROUTER)\" . model_name . "(DRILL_ROUTER).zip"
			pnl_export_file            := full_name . "\" . model_name . "(PNL)\" . model_name . "(PNL).zip"

			;;== ORG 폴더에서 BBT 폴더로 복사
			org_folder := full_name . "\ORG\"
			bbt_folder := full_name . "\BBT\"
			fileExtensions := ["*.zip", "*.lzh", "*.alz", "*.arj", "*.rar", "*.egg", "*.tar", "*.tgz"]
			Loop, % fileExtensions.MaxIndex()
			{
				sourceFile := org_folder . "\" . fileExtensions[A_Index]
				file_copy(sourceFile, bbt_folder)
			}

			CompressFolder(aoi_export_folder, aoi_export_file)
			CompressFolder(bbt_export_folder, bbt_export_file)
			CompressFolder(film_export_folder, film_export_file)
			CompressFolder(inkjet_export_folder, inkjet_export_file)
			CompressFolder(ldi_export_folder, ldi_export_file)
			CompressFolder(drill_export_folder, drill_export_file)

			;;== drill_export_file 생성 되기를 기다린다.
			WaitTime := 10000
			Start := A_TickCount
			Loop
			{
				IfExist, %drill_export_file%
				{
					break
				}

				if (A_TickCount - Start > WaitTime)
				{
					MsgBox, 파일이 없습니다.
					break
				}

				Sleep, 100
			}
			file_copy(drill_export_file, panel_export_file)

			;;== 메탈데이터는 각 폴더당 생성
			metal_folder := full_name . "\METAL\"
			fileNames := ""
			folderNames := ""
			Loop, %metal_folder%\*.*, 2 ; 2는 폴더만 검색
			{
				folderName := A_LoopFileName
				metal_folder_name := metal_folder . folderName . "\*.*"
				metal_file_name := """" . metal_folder . folderName . ".zip" . """"

				CompressFolder(metal_folder_name, metal_file_name)
			}
		}
	}

	if (work = "데이터백업")
	{
		FileSelectFolder, full_name, *C:\1\, 3
		file_attribute := FileExist(full_name)
		SplitPath, full_name, model_name, folder_name, ext_name,, drive_name

		read_press_info_file()

		if (company  = "hwanduk")
		{
			aoi_export_folder          := full_name . "\AOI\*.*"
			bbt_export_folder          := full_name . "\BBT\*.*"
			drill_export_folder        := full_name . "\DRILL_ROUTER\*.*"
			film_export_folder         := full_name . "\FILM\*.*"
			pnl_export_folder          := full_name . "\PNL\*.*"
			inkjet_export_folder       := full_name . "\INK\*.*"
			ldi_export_folder          := full_name . "\LDI\*.*"

			aoi_export_file            := full_name . "\AOI\" . model_name . "(AOI).ZIP"
			bbt_export_file            := full_name . "\BBT\" . model_name . "(BBT).ZIP"
			film_export_file           := full_name . "\FILM\" . model_name . "(FILM).zip"
			inkjet_export_file         := full_name . "\INK\" . model_name . ".zip"
			ldi_export_file            := full_name . "\LDI\" . model_name . ".zip"
			drill_export_file          := full_name . "\" . model_name . ".ZIP"
			panel_export_file          := full_name . "\" . model_name . ".LZH"

			;;==================================================
			;; 서버연결 상태 확인
			backup_sub_folder := "\\Workserver\d\CAM\WORK-DATA\"
			If !FileExist(backup_sub_folder)
			{
				MsgBox, 서버에 연결되지 않았습니다. 서버 연결을 확인하세요.
				return
			}

			backup_main_folder := "\\camserver\E\WORK-DATA\"
			If !FileExist(backup_main_folder)
			{
				MsgBox, 서버에 연결되지 않았습니다. 서버 연결을 확인하세요.
				return
			}

			backup_drill_folder := "\\Hwanduk\nc\EDIT\"
			If !FileExist(backup_main_folder)
			{
				MsgBox, 서버에 연결되지 않았습니다. 서버 연결을 확인하세요.
				return
			}

			;;==================================================
			;; 드릴 파일 복사
			file_copy(drill_export_file, backup_drill_folder)

			;;==================================================
			;; 라우터 파일 복사
			backup_router_folder := backup_sub_folder . "ROUTER\"
			if !FileExist(backup_router_folder) {
				FileCreateDir, %backup_router_folder%
			}
			FormatTime, currentDate, , MMdd
			backup_router_folder := backup_router_folder . currentDate . "\"
			if !FileExist(backup_sub_folder) {
				FileCreateDir, %backup_router_folder%
			}
			file_copy(drill_export_file, backup_router_folder)

			;;==================================================
			;; SUB 백업 복사
			;; 년도가 없으면 년도 생성
			FormatTime, currentYear, , yyyy
			backup_sub_folder := backup_sub_folder . currentYear . "\"
			if !FileExist(backup_sub_folder) {
				FileCreateDir, %backup_sub_folder%
			}
			;; 월이 없으면 월 생성
			FormatTime, currentMonth, , MM
			currentMonth := currentMonth . "월"
			backup_sub_folder := backup_sub_folder . currentMonth . "\"
			if !FileExist(backup_sub_folder) {
				FileCreateDir, %backup_sub_folder%
			}
			;; 일이 없으면 일 생성
			FormatTime, currentDate, , MMdd
			backup_sub_folder := backup_sub_folder . currentDate . "\"
			if !FileExist(backup_sub_folder) {
				FileCreateDir, %backup_sub_folder%
			}
			;; customer폴더가 없으면 폴더 생성
			backup_sub_folder := backup_sub_folder . customer . "\"
			if !FileExist(backup_sub_folder) {
				FileCreateDir, %backup_sub_folder%
			}
			;; model_name폴더가 없으면 폴더 생성
			backup_sub_folder := backup_sub_folder . model_name . "\"
			if !FileExist(backup_sub_folder) {
				FileCreateDir, %backup_sub_folder%
			}

			from_backup_folder := folder_name . "\" . model_name . "\"
			;; 백업 시작
			file_copy(from_backup_folder, backup_sub_folder)

			;;==================================================
			;; MAIN 백업 복사
			;; 년도가 없으면 년도 생성
			FormatTime, currentYear, , yyyy
			backup_main_folder := backup_main_folder . currentYear . "\"
			if !FileExist(backup_main_folder) {
				FileCreateDir, %backup_main_folder%
			}
			;; 월이 없으면 월 생성
			FormatTime, currentMonth, , MM
			currentMonth := currentMonth . "월"
			backup_main_folder := backup_main_folder . currentMonth . "\"
			if !FileExist(backup_main_folder) {
				FileCreateDir, %backup_main_folder%
			}
			;; 일이 없으면 일 생성
			FormatTime, currentDate, , MMdd
			backup_main_folder := backup_main_folder . currentDate . "\"
			if !FileExist(backup_main_folder) {
				FileCreateDir, %backup_main_folder%
			}
			;; customer폴더가 없으면 폴더 생성
			backup_main_folder := backup_main_folder . customer . "\"
			if !FileExist(backup_main_folder) {
				FileCreateDir, %backup_main_folder%
			}
			;; model_name폴더가 없으면 폴더 생성
			backup_main_folder := backup_main_folder . model_name . "\"
			if !FileExist(backup_main_folder) {
				FileCreateDir, %backup_main_folder%
			}

			from_backup_folder := folder_name . "\" . model_name . "\"
			;; 백업 시작
			file_copy(from_backup_folder, backup_main_folder) . "\"
			return
		}
	}

	if (work = "작지만들기")
	{
		FileSelectFolder, full_name, *C:\1\, 3
		file_attribute := FileExist(full_name)
		SplitPath, full_name, model_name, folder_name, ext_name,, drive_name

		master_working_paper := A_Desktop  . "\" . "MASTER (작지).xls"
		working_paper := full_name . "\" . model_name . "(작지).xls"
		working_paper_txt := model_name . "(작지).xls"

		cam_info_file := "C:\ACT_60\Scr(main)\scrtemp\" . model_name . "_cam.info"
		array_file := "C:\ACT_60\Scr(main)\scrtemp\" . model_name . "_array.kac"

		create_working_paper()
	}

	if (work = "적층발주서")
	{
		FileSelectFolder, full_name, *C:\1\, 3
		file_attribute := FileExist(full_name)
		SplitPath, full_name, model_name, folder_name, ext_name,, drive_name

		cam_info_file := "C:\ACT_60\Scr(main)\scrtemp\" . model_name . "_cam.info"
		array_file := "C:\ACT_60\Scr(main)\scrtemp\" . model_name . "_array.kac"

		master_press_paper := A_Desktop  . "\master_paper\master(적층발주서).xlsx"
		press_paper := full_name . "\" . model_name . "(적층발주서).xlsx"
		press_paper_txt := model_name . "(적층발주서).xlsx"

		master_cam_paper := A_Desktop  . "\master_paper\캠작업일보.xlsx"
		cam_paper := full_name . "\" . model_name . "캠작업일보.xlsx"
		cam_paper_txt := model_name . "캠작업일보.xlsx"

		master_drill_paper := A_Desktop  . "\master_paper\드릴발주서.xls"
		drill_paper := full_name . "\" . model_name . "드릴발주서.xls"
		drill_paper_txt := model_name . "드릴발주서.xlsx"
		create_press_paper()
	}
}
return

CompressFolder(srcFolder, destFile) {
    srcFolder := """" . srcFolder . "*.*" . """"
    destFile := """" . destFile . """"

    run ALZipCon.exe -a -d %srcFolder% %destFile%

    if ErrorLevel {
        MsgBox, 압축 중 오류 발생: %srcFolder%
        return false
    }
    return true
}

file_copy(source, destination)
{
    if (InStr(FileExist(source), "D"))
    {
        run, xcopy "%source%" "%destination%" /Y /E
    }
    else if FileExist(source)
    {
        run, xcopy "%source%" "%destination%" /Y /-I
    }
}

WaitForFileCreation(filePath) {
    Loop {
        if (FileExist(filePath)) {
            return true
        }
        Sleep, 100
    }
    return false
}

read_press_info_file()
{
	press_file := "C:\ACT_60\Scr(main)\scrtemp\" . model_name . "_press"
	if (FileExist(press_file) = "")
	{
		msgbox, "모델명press 파일이 없습니다."
		return
	}

	Loop, read, %press_file%
	{
		if (A_Index = 1)
		{
			pcb_area_xsize := A_LoopReadLine
		}
		if (A_Index = 2)
		{
			pcb_area_ysize := A_LoopReadLine
		}
		if (A_Index = 3)
		{
			pnl_xsize := round(A_LoopReadLine)
		}
		if (A_Index = 4)
		{
			pnl_ysize := round(A_LoopReadLine)
		}
		if (A_Index = 5)
		{
			stack_dist := A_LoopReadLine
		}
		if (A_Index = 6)
		{
			delevery := A_LoopReadLine
		}
		if (A_Index = 7)
		{
			working_pnl_ea := A_LoopReadLine
		}
		if (A_Index = 8)
		{
			thickness := A_LoopReadLine
		}
		if (A_Index = 9)
		{
			surface_treat := A_LoopReadLine
		}
		if (A_Index = 10)
		{
			psr_color := A_LoopReadLine
		}
		if (A_Index = 11)
		{
			silk_color := A_LoopReadLine
		}
		if (A_Index = 12)
		{
			customer := A_LoopReadLine
		}
		if (A_Index = 13)
		{
			delevery_ea := A_LoopReadLine
		}
		if (A_Index = 14)
		{
			adding_text := A_LoopReadLine
		}
		if (A_Index = 15)
		{
			outer_copper_1 := A_LoopReadLine
		}
		if (A_Index = 16)
		{
			inner_copper_1 := A_LoopReadLine
		}
		if (A_Index = 17)
		{
			append_spec_2 := A_LoopReadLine
		}
	}
}

read_cam_info_file()
{
	if (FileExist(cam_info_file) = "")
	{
		msgbox, "모델명_cam.info 파일이 없습니다."
		return
	}

	Loop, read, %cam_info_file%
	{
		if (a_index = 2)
		{
			layer_max := A_LoopReadLine
		}
		if (a_index = 4)
		{
			layer_min := A_LoopReadLine
		}
		if (a_index = 6)
		{
			inn_layer_min := A_LoopReadLine
		}
		if (a_index = 8)
		{
			inn_layer_max := A_LoopReadLine
		}
		if (a_index = 10)
		{
			build_up := A_LoopReadLine
		}
		if (a_index = 12)
		{
			core_exist := A_LoopReadLine
		}
		if (a_index = 14)
		{
			ivh_comp := A_LoopReadLine
		}
		if (a_index = 16)
		{
			ivh_sold := A_LoopReadLine
		}
		if (a_index = 18)
		{
			hot_press := A_LoopReadLine
		}
		if (a_index = 20)
		{
			via_type := A_LoopReadLine
		}
		if (a_index = 22)
		{
			large_window := A_LoopReadLine
		}
		if (a_index = 24)
		{
			core_comp := A_LoopReadLine
		}
		if (a_index = 26)
		{
			core_sold := A_LoopReadLine
		}
    }
}

read_array_info_file()
{
	if (FileExist(array_file) = "")
	{
		msgbox, "모델명_array.kac 파일이 없습니다."
		return
	}

	Loop, read, %array_file%
	{
	    Loop, parse, A_LoopReadLine, `,
		{
			if (A_Index = 8)
			{
				pnl_xsize := floor(A_LoopField)
			}
			if (A_Index = 9)
			{
				pnl_ysize := floor(A_LoopField)
			}
			if (A_Index = 10)
			{
				pnl_array_xea := A_LoopField
			}
			if (A_Index = 11)
			{
				pnl_array_yea := A_LoopField
			}
			if (A_Index = 22)
			{
				pnl_array_xea2 := A_LoopField
			}
			if (A_Index = 23)
			{
				pnl_array_yea2 := A_LoopField
			}
			if (A_Index = 36)
			{
				array_xea := A_LoopField
			}
			if (A_Index = 37)
			{
				array_yea := A_LoopField
			}
		}
	}

	if (pnl_xsize > pnl_ysize)
	{
		temp := pnl_xsize
		pnl_xsize := pnl_ysize
		pnl_ysize := temp
	}
	if (pnl_array_xea2 = "")
	{
		pnl_array_xea2 := 0
		pnl_array_yea2 := 0
	}
	array_ea := array_xea * array_yea
	pnl_array_ea := (pnl_array_xea * pnl_array_yea) + (pnl_array_xea2 * pnl_array_yea2)
}

read_company_spec(customer)
{
	filePath := A_Desktop . "\master_paper\업체사양.xlsx"
	sheetName := "홀도금표기업체"

	connectionString := "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" filePath ";Extended Properties=""Excel 12.0 Xml;HDR=NO"";"
	query := "SELECT [F1], [F2] FROM [홀도금표기업체$]"

	fields := StrSplit(customer, "+")

	connection := ComObjCreate("ADODB.Connection")
	connection.Open(connectionString)

	recordset := ComObjCreate("ADODB.Recordset")
	recordset.Open(query, connection)

	results := []
	Loop
	{
        aValue := recordset.Fields("F1").Value
        bValue := recordset.Fields("F2").Value

		for _, field in fields
		{
			if (aValue == field)
			{
				results.Push({field: field, bValue: bValue})
			}
		}

		recordset.MoveNext()
		if (recordset.EOF)
			break
	}

	if (results.MaxIndex())
	{
		resultText := ""
		for _, result in results
		{
			resultText .= result.bValue
		}
	}

	recordset.Close()
	connection.Close()

	return resultText
}

create_press_paper()
{
	read_cam_info_file()
	read_array_info_file()
	read_press_info_file()

	if layer_max > 3
	{
		file_copy(master_press_paper, press_paper)
		sleep, 1000
		xl := ComObjCreate("Excel.Application")
		xl.Workbooks.Open(press_paper)
		xl.Visible := true

		WinMaximize, %press_paper_txt%
		FormatTime, currentDate,, MM.dd

		FormatTime, working_date,, MM-dd
		xl.Range("C3").Value := working_date
		xl.Range("B5").Value := model_name
		xl.Range("C7").Value := layer_max
		xl.Range("F9").Value := pnl_xsize
		xl.Range("H9").Value := pnl_ysize

		xl.Range("E11").Value := pcb_area_xsize
		xl.Range("G11").Value := pcb_area_ysize
		xl.Range("G6").Value := working_pnl_ea

		if (SubStr(thickness, 0) = "T" or SubStr(thickness, 0) = "t") {
			new_thickness := SubStr(thickness, 1, StrLen(thickness) - 1)
		}
		xl.Range("G7").Value := new_thickness
		xl.Range("C12").Value := stack_dist

		delevery2 := StrReplace(delevery, ".", "-")
		xl.Range("G12").Value := delevery2

		xl.Range("C8").Value := outer_copper_1
		xl.Range("G8").Value := inner_copper_1

		xl.ActiveWorkbook.Save()
		xl := ""
	}

	FormatTime, currentDate,, MM.dd
	if layer_max > 3
	{
		material_data := "M-" . layer_max . " " . thickness . " 에스피엘"
	}
	else
	{
		material_data := thickness . " " . outer_copper_1 . "/" . outer_copper_1
	}

	sheet_ea := Round(working_pnl_ea / pnl_array_ea, 1)

	if layer_max > 3
	{
		layer_data := layer_max . "L"
	}
	else
	{
		if layer_max = 2
		{
			layer_data := "양면"
		}
		else if layer_max = 1
		{
			layer_data := "단면"
		}
		else
		{
			layer_data := layer_max . "L"
		}
	}

	file_copy(master_cam_paper, cam_paper)
	xl := ComObjCreate("Excel.Application")
	xl.Workbooks.Open(cam_paper)
	xl.Visible := true

	WinMaximize, %cam_paper_txt%
	xl.Range("B6").Value := delevery
	xl.Range("C6").Value := customer
	xl.Range("D6").Value := model_name
	xl.Range("E6").Value := material_data
	xl.Range("F6").Value := working_pnl_ea
	xl.Range("G6").Value := sheet_ea
	xl.Range("H6").Value := delevery_ea
	xl.Range("I6").Value := layer_data
	xl.Range("K6").Value := "X"
	xl.Range("M6").Value := "KIT"
	xl.Range("O6").Value := "연 1조"
	xl.Range("Q6").Value := "X"
	xl.Range("S6").Value := pcb_area_xsize
	xl.Range("T6").Value := "X"
	xl.Range("U6").Value := pcb_area_ysize
	xl.Range("V6").Value := surface_treat
	xl.Range("W6").Value := psr_color
	xl.Range("X6").Value := silk_color
	xl.Range("Z6").Value := "임봉순"

	temp_txt := ""
	if (StrLen(Trim(adding_text)) > 0)
	{
		if layer_max > 3
		{
			temp_txt := "판넬공법`n" . adding_text
		}
		else
		{
			temp_txt := "판넬공법"
		}
	}
	else
	{
		temp_txt := "판넬공법"
	}

	r_text := read_company_spec(customer)
	if (StrLen(Trim(r_text)) > 0)
	{
		adding_text := temp_txt . "성적서`n" . r_text
	}
	else
	{
		adding_text := temp_txt
	}

	if (StrLen(Trim(append_spec_2)) > 0)
	{
		adding_text := adding_text . "`n" . append_spec_2
	}
	else
	{
		adding_text := adding_text
	}

	xl.Range("AA6").Value := adding_text
	xl.ActiveWorkbook.Save()
	xl := ""

	file_copy(master_drill_paper, drill_paper)
	xl := ComObjCreate("Excel.Application")
	xl.Workbooks.Open(drill_paper)
	xl.Visible := true

	WinMaximize, %drill_paper_txt%
	xl.Range("B5").Value := currentDate
	xl.Range("C5").Value := delevery
	xl.Range("D5").Value := customer
	xl.Range("E5").Value := model_name
	xl.Range("F5").Value := material_data
	xl.Range("I5").Value := working_pnl_ea
	xl.Range("J5").Value := sheet_ea
	xl.Range("K5").Value := "신규"
	xl.Range("L5").Value := layer_data
	xl.Range("M5").Value := adding_text

	xl.ActiveWorkbook.Save()
	xl := ""
}

create_working_paper()
{
	read_cam_info_file()
	read_array_info_file()
	file_copy(master_working_paper, working_paper)
	file_copy(master_drill_paper, drill_paper)
	xl := ComObjCreate("Excel.Application")
	xl.Workbooks.Open(working_paper)
	xl.Visible := true

	if (layer_max < 3)
	{
		product_type := "DS"
		xl.Application.DisplayAlerts := False   ;;; DS
		xl.Sheets("MLB").Delete()
		xl.Sheets("BA").Delete()
		xl.Sheets("4BB").Delete()
		xl.Sheets("BB").Delete()
		xl.Sheets("BC").Delete()
		xl.Sheets("BD").Delete()
		xl.Sheets("적층").Delete()
		xl.Sheets("DS").Select
	}

	if (layer_max > 3 and build_up = 0)
	{
		product_type := "MLB"
		xl.Application.DisplayAlerts := False    ;;; MLB
		xl.Sheets("DS").Delete()
		xl.Sheets("BA").Delete()
		xl.Sheets("4BB").Delete()
		xl.Sheets("BB").Delete()
		xl.Sheets("BC").Delete()
		xl.Sheets("BD").Delete()
		xl.Sheets("MLB").Select
	}

	if (layer_max > 3 and build_up = 1 and ivh_comp = 0 and hot_press = 1)
	{
		product_type := "BA"
		xl.Application.DisplayAlerts := False    ;;; BA
		xl.Sheets("DS").Delete()
		xl.Sheets("MLB").Delete()
		xl.Sheets("4BB").Delete()
		xl.Sheets("BB").Delete()
		xl.Sheets("BC").Delete()
		xl.Sheets("BD").Delete()
		xl.Sheets("BA").Select
	}

	if (layer_max > 3 and build_up = 1 and ivh_comp <> 0 and hot_press = 1)
	{
		product_type := "4BB"
		xl.Application.DisplayAlerts := False    ;;; 4BB
		xl.Sheets("DS").Delete()
		xl.Sheets("MLB").Delete()
		xl.Sheets("BA").Delete()
		xl.Sheets("BB").Delete()
		xl.Sheets("BC").Delete()
		xl.Sheets("BD").Delete()
		xl.Sheets("4BB").Select
	}

	if (layer_max > 5 and build_up = 1 and ivh_comp <> 0 and hot_press > 1)
	{
		product_type := "BB"
		xl.Application.DisplayAlerts := False    ;;; BB
		xl.Sheets("DS").Delete()
		xl.Sheets("MLB").Delete()
		xl.Sheets("BA").Delete()
		xl.Sheets("4BB").Delete()
		xl.Sheets("BC").Delete()
		xl.Sheets("BD").Delete()
		xl.Sheets("BB").Select
	}

	if (layer_max > 3 and build_up = 1 and via_type = 2)
	{
		product_type := "BC"
		xl.Application.DisplayAlerts := False    ;;; BC
		xl.Sheets("DS").Delete()
		xl.Sheets("MLB").Delete()
		xl.Sheets("BA").Delete()
		xl.Sheets("4BB").Delete()
		xl.Sheets("BB").Delete()
		xl.Sheets("BD").Delete()
		xl.Sheets("BC").Select
	}

	if (layer_max > 3 and build_up = 1 and via_type = 3)
	{
		product_type := "BD"
		xl.Application.DisplayAlerts := False    ;;; BD
		xl.Sheets("DS").Delete()
		xl.Sheets("MLB").Delete()
		xl.Sheets("BA").Delete()
		xl.Sheets("4BB").Delete()
		xl.Sheets("BB").Delete()
		xl.Sheets("BC").Delete()
		xl.Sheets("BD").Select
	}

	WinMaximize, %working_paper_txt%

	xl.Range("C3").Value := model_name
	xl.ActiveSheet.range("C3").Interior.ColorIndex := 0
	xl.Range("C5").Value := layer_max
	xl.ActiveSheet.range("C5").Interior.ColorIndex := 0
	xl.Range("H8").Value := array_ea
	xl.ActiveSheet.range("H8").Interior.ColorIndex := 0
	xl.Range("J8").Value := pnl_array_ea
	xl.ActiveSheet.range("J8").Interior.ColorIndex := 0
	xl.Range("C10").Value := pnl_xsize
	xl.ActiveSheet.range("C10").Interior.ColorIndex := 0
	xl.Range("E10").Value := pnl_ysize
	xl.ActiveSheet.range("E10").Interior.ColorIndex := 0
	FormatTime, currentDate,, MM-dd
	xl.Range("M3").Value := currentDate

	temp := 33

	if (InStr(model_name, "+") <> 0)
	{
		loop, parse, model_name, +
		{
			temp2 := "K" . temp
			messege := A_LoopField . " : PCS"
			xl.Range(temp2).Value := messege
			xl.ActiveSheet.range(temp2).Interior.ColorIndex := 15
			temp := temp + 1
		}
	}

	thickness := ""
	psr_color := ""
	silk_color := ""
	temp_str := ""

	Loop, parse, Clipboard, `n`r
	{
		temp_str := trim(A_LoopField)
		StringUpper, temp_str, temp_str

		if (instr(temp_str, "납기") <> 0)
		{
			StringTrimLeft, delivery, temp_str, 6
		}

		Loop, parse, temp_str, /
		{
			if (temp_str <> "")
			{
				temp_str := trim(A_LoopField)
				temp_str_len := strlen(temp_str)
				thick_sensor := substr(temp_str, temp_str_len, 1)
				if (thick_sensor = "T")
				{
					if (temp_str_len = 4)
					{
						thickness := trim(substr(temp_str, temp_str_len - 3, 3))
					}
					else
					{
						thickness := trim(substr(temp_str, temp_str_len - 4, 4))
					}
				}

				if (psr_color = "")
				{
					IfInString, temp_str, GREEN
					{
						psr_color := "GREEN"
						continue
					}
					IfInString, temp_str, 녹색
					{
						psr_color := "GREEN"
						continue
					}
					IfInString, temp_str, WHITE
					{
						psr_color := "WHITE"
						continue
					}
					IfInString, temp_str, 백색
					{
						psr_color := "WHITE"
						continue
					}
					IfInString, temp_str, 흰색
					{
						psr_color := "WHITE"
						continue
					}
					IfInString, temp_str, BLUE
					{
						psr_color := "BLUE"
						continue
					}
					IfInString, temp_str, 청색
					{
						psr_color := "BLUE"
						continue
					}
					IfInString, temp_str, RED
					{
						psr_color := "RED"
						continue
					}
					IfInString, temp_str, 적색
					{
						psr_color := "RED"
						continue
					}

					IfInString, temp_str, BLACK
					{
						psr_color := "BLACK"
						IfInString, temp_str, 무광
						{
							psr_color := psr_color . " 무광"
							continue
						}
						IfInString, temp_str, 유광
						{
							psr_color := psr_color . " 유광"
							continue
						}
					}
					IfInString, temp_str, 블랙
					{
						psr_color := "BLACK"
						IfInString, temp_str, 무광
						{
							psr_color := psr_color . " 무광"
							continue
						}
						IfInString, temp_str, 유광
						{
							psr_color := psr_color . " 유광"
							continue
						}
					}
					IfInString, temp_str, 검정
					{
						psr_color := "BLACK"
						IfInString, temp_str, 무광
						{
							psr_color := psr_color . " 무광"
							continue
						}
						IfInString, temp_str, 유광
						{
							psr_color := psr_color . " 유광"
							continue
						}
					}
				}

				if (psr_color <> "")
				{
					IfInString, temp_str, WHITE
					{
						silk_color := "WHITE"
						continue
					}
					IfInString, temp_str, 백색
					{
						silk_color := "WHITE"
						continue
					}
					IfInString, temp_str, 흰색
					{
						silk_color := "WHITE"
						continue
					}

					IfInString, temp_str, BLACK
					{
						silk_color := "BLACK"
						IfInString, temp_str, 무광
						{
							silk_color := silk_color . " 무광"
							continue
						}
						IfInString, temp_str, 유광
						{
							silk_color := silk_color . " 유광"
							continue
						}
					}
					IfInString, temp_str, 블랙
					{
						silk_color := "BLACK"
						IfInString, temp_str, 무광
						{
							silk_color := silk_color . " 무광"
							continue
						}
						IfInString, temp_str, 유광
						{
							silk_color := silk_color . " 유광"
							continue
						}
					}
					IfInString, temp_str, 검정
					{
						silk_color := "BLACK"
						IfInString, temp_str, 무광
						{
							silk_color := silk_color . " 무광"
							continue
						}
						IfInString, temp_str, 유광
						{
							silk_color := silk_color . " 유광"
							continue
						}
					}
				}
			}
		}
	}

	If ((psr_color = "BLACK") and (InStr(model_name, "BT", StartingPos := 1) <> 0) and (psr_color = "BLACK"))
	{
		psr_color := "BLACK 무광"
	}

	if (delivery <> "")
	{
		xl.Range("M4").Value := delivery
		xl.ActiveSheet.range("M4").Interior.ColorIndex := 0
	}

	if (thickness <> "")
	{
		xl.Range("H5").Value := thickness
		xl.ActiveSheet.range("H5").Interior.ColorIndex := 0
	}

	if (product_type = "DS")
	{
		psr_cell := 16
		psr_remark_cell := 16
		silk_cell := 17
		silk_remark_cell := 17
	}
	else if (product_type = "MLB")
	{
		psr_cell := 19
		psr_remark_cell := 19
		silk_cell := 20
		silk_remark_cell := 20
	}
	else if (product_type = "BA")
	{
		psr_cell := 21
		psr_remark_cell := 21
		silk_cell := 22
		silk_remark_cell := 22
	}
	else if (product_type = "4BB")
	{
		psr_cell := 24
		psr_remark_cell := 24
		silk_cell := 25
		silk_remark_cell := 25
	}
	else if (product_type = "BB")
	{
		psr_cell := 27
		psr_remark_cell := 27
		silk_cell := 28
		silk_remark_cell := 28
	}
	else if (product_type = "BC")
	{
		psr_cell := 22
		psr_remark_cell := 22
		silk_cell := 23
		silk_remark_cell := 23
	}
	else if (product_type = "BD")
	{
		psr_cell := 29
		psr_remark_cell := 29
		silk_cell := 30
		silk_remark_cell := 30
	}

	if (psr_color <> "")
	{
		xl.Range("E" . psr_cell).Value := psr_color
		xl.ActiveSheet.range("E" . psr_cell).Interior.ColorIndex := 0
		xl.Range("K" . psr_remark_cell).Value := psr_color . " 주의!"
		xl.ActiveSheet.range("K" . psr_remark_cell).Interior.ColorIndex := 0
	}
	if (silk_color <> "")
	{
		xl.Range("E" . silk_cell).Value := silk_color
		xl.ActiveSheet.range("E" . silk_cell).Interior.ColorIndex := 0
		xl.Range("K" . silk_remark_cell).Value := silk_color . " 주의!"
		xl.ActiveSheet.range("K" . silk_remark_cell).Interior.ColorIndex := 0
	}
}

Ok2:
{
	Gui,submit,nohide
	Gui, Destroy
	SendMessage, 0x184, , ,listbox

	if (string_to_delete <> "")
	{
		Loop, Files, %full_name%\*.*, F
		{
			current_file := A_LoopFileName
			StringReplace, new_file, current_file, %string_to_delete%, , all

			current_file_name := full_name . "\"  . current_file
			new_file_name := full_name . "\" . new_file
			FileMove, %current_file_name%, %new_file_name%
		}
	}
	current_folder_file := "C:\ACT_60\Scr(main)\scrtemp\current_folder"
	FileDelete, %current_folder_file%
	FileAppend, %full_name%, %current_folder_file%

	scrfile_name := "C:\ACT_60\tools\input.scr"
	FileDelete, %scrfile_name%
	append_text := """" scrfile_name """"
	org_folder := full_name . "\ORG\"

	orgpcb_name := full_name . "\ORG\" . model_name . "_org.cam"
	workpcb_name := full_name . "\" . model_name . ".cam"

	FileAppend, Auto_Import@ "%full_name%", %scrfile_name%


	if (cad = "ALLEGRO")
	{
		FileAppend, `n!include "C:\ACT_60\Scr(main)\layer_name_arrange_allegro.scr", %scrfile_name%
	}
	if (cad = "PADS_COMP")
	{
		FileAppend, `n!include "C:\ACT_60\Scr(main)\layer_name_arrange_pads_comp.scr", %scrfile_name%
	}
	if (cad = "PADS_ART")
	{
		FileAppend, `n!include "C:\ACT_60\Scr(main)\layer_name_arrange_pads_art.scr", %scrfile_name%
	}
	if (cad = "CR5000")
	{
		FileAppend, `n!include "C:\ACT_60\Scr(main)\layer_name_arrange_cr5000.scr", %scrfile_name%
	}
	if (cad = "ORCAD")
	{
		FileAppend, `n!include "C:\ACT_60\Scr(main)\layer_name_arrange_orcad.scr", %scrfile_name%
	}
	if (cad = "OTHER_CASE")
	{
		FileAppend, `n!include "C:\ACT_60\Scr(main)\layer_name_arrange_hiv.scr", %scrfile_name%
	}

	FileAppend, `nsetsaveasfile@ "%orgpcb_name%", %scrfile_name%
	FileAppend, `nsetsaveasfile@ "%workpcb_name%", %scrfile_name%

	SetTitleMatchMode, 2
	winwait, Untitled - CAM350 V 9.5
	WinActivate, Untitled - CAM350 V 9.5
	WinWaitActive, Untitled - CAM350 V 9.5
	send, {F2}
}
return

^Numpad9::
{
	Settimer, close_window, Delete
	exitapp
}
return