; Register Popup Group (Simple kill targets)
GroupAdd, SimpleKillWindows, Composite to Layer
GroupAdd, SimpleKillWindows, teardrop.err
GroupAdd, SimpleKillWindows, External Netlist Import Completed.

CheckAuth()
SetTimer, ClosePopups, 100
return

SetTitleMatchMode, 2

global work := 0

CheckAuth()
{
	global version, company, expire_date

	FileEncoding, CP949
	DriveGet, hard_id, serial, C:\
	if (hard_id < 0)
	{
		hard_id := hard_id * -1
	}
	hard_id := hard_id . ""  ; 객체 배열 조회 시 문자열 키로 찾기 위한 강제 형변환
	user_accept := 0
	version     := "demo"
	FormatTime, current_date,, yyyyMMdd

	; File I/O: Exactly once
	company_file := "C:\ACT_60\Tools\company.info"
	if FileExist(company_file) {
		FileReadLine, company_name, %company_file%, 1
		company := LTrim(company_name)
		StringLower, company, company
	} else {
		company := ""
	}

	; O(1) Auth DB: { Serial: "Permission" }
	; General users by company (serial -> username mapping)
	; AHK v1 associative array: auth_db[company][serial] = username
	auth_db := { "hwanduk": { "148602285":  "user"
	                        , "1821026232": "user"
	                        , "3636125264": ["Q","Q1"]
	                        , "2026075827": "user"
	                        , "2121302038": "user" }
	           , "intime":  { "2431246768": "MyComputer"
	                        , "1924319332": "user" }
	           , "gaon":    { "1848525959": "ccu" }
	           , "mjt":     { "953103225":  "SpecRoom-1" } }

	; Supervisors regardless of company (pass if serial matches)
	superviser_ids := { "3969979307": 1
	                  , "2263884169": 1
	                  , "1747066555": 1
	                  , "1342919730": 1 }

	; Check supervisors first (regardless of company)
	if (superviser_ids["" . hard_id] != "") {
		version     := "superviser"
		user_accept := 1
	}

	; Check general users by company
	if (!user_accept && auth_db[company] != "") {
		version := "patch"
		entry   := auth_db[company]["" . hard_id]
		if (entry != "") {
			; entry is string or array
			if IsObject(entry) {
				Loop, % entry.MaxIndex() {
					if (entry[A_Index] = A_UserName) {
						user_accept := 1
						break
					}
				}
			} else {
				if (entry = A_UserName)
					user_accept := 1
			}
		}
	}

	; Expiration check
	if ((current_date > expire_date) && (version = "demo")) {
		MsgBox, Your DEMO Over!!!
		ExitApp
	}

	if (user_accept = 0) {
		MsgBox, Can Not Accepted!!!
		ExitApp
	}
}

ClosePopups:
{
	; Simple kill window: GroupAdd at once
	WinKill, ahk_group SimpleKillWindows

	; Special processing window (requires ControlClick)
	IfWinExist, Move Tooling Origin
	{
		ControlClick, (&Y), Move Tooling Origin,,,,NA
		WinKill, Move Tooling Origin
	}

	IfWinExist,, Undersizing results in dcode less than one mil, one mil used.
	{
		ControlClick, OK, Tooling Origin,,,,NA
		WinKill,, Undersizing results in dcode less than one mil, one mil used
	}

	IfWinExist,Raster Polygon to Vector Filled, Convert this data into a Vector Filled Polygon?
	{
		ControlClick, OK, Tooling Origin,,,,NA
		WinKill,Raster Polygon to Vector Filled, Convert this data into a Vector Filled Polygon?
	}

	IfWinExist,, Line cannot be split at that vertex
	{
		ControlClick, OK, No Action Taken,,,,NA
		WinKill,, Line cannot be split at that vertex
	}

	IfWinExist,, Convert any segmented arcs in the selected items to true arcs?
	{
		ControlClick, OK, Segment->Arcs,,,,NA
	}

	IfWinExist,, Netlist import done, found no errors.
	{
		ControlClick, OK, Import Netlist,,,,NA
		WinKill,, Netlist import done, found no errors
	}

	IfWinExist,, Did not find a Top and a Bottom layer
	{
		ControlClick, (&Y), Net Extract,,,,NA
		WinKill,, Did not find a Top and a Bottom layer
	}

	IfWinExist,, Use Info->Find DRC to View violations.
	{
		Loop {
			ControlClick, ??(&N), DRC,,,,NA
			IfWinNotExist,, Use Info->Find DRC to View violations.
				break
		}
	}

	IfWinExist, Export Aperture, May crash some photoplotters!
	{
		Loop {
			ControlClick, Button4, Export Aperture, Show this message again
			ControlClick, Button1, Export Aperture, OK,,, NA
			IfWinNotExist, Export Aperture, May crash some photoplotters!
				break
		}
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
	Gui, Add, ListBox, h1200 w300 r5 vwork, Rename_Extract|Auto_Save|Copy_Compress_BBT|Data_Backup|Create_Working_Paper
	Gui, Font, s10, Verdana
	Gui, Add, Text,, {F2} = Tools\input.scr
	Gui, Add, Text,, {F3} = Tools\covered_data_execute.scr
	Gui, Add, Text,, {F4} = Tools\land_cut_execute.scr
	Gui, Add, Text,, {F5} = Tools\eop_execute.scr
	Gui, Add, Text,, WeekofYear : %weekofyear%
	Gui, Add, Text,, MASTER_Working_Paper.xls Desktop

	Gui, Add, Button, gOk, OK
	Gui, Show
}
return

GuiClose:  ; When GUI Close button is clicked
GuiEscape: ; When escaping GUI with ESC key
{
    SendMessage, 0x184, , , ListBox ; ListBox state processing (e.g., read selected item)
    Gui, Destroy                   ; Close GUI
    return
}

Ok:
{
	Gui, Submit, NoHide
	Gui, Destroy
	SendMessage, 0x184, , , ListBox

	; Task Dispatch Table (Task Name -> Function Name)
	task_map := { "Rename_Extract": "Task_RenameAndExtract"
	            , "Auto_Save":         "Task_AutoSave"
	            , "Copy_Compress_BBT":   "Task_CopyAndCompress"
	            , "Data_Backup":         "Task_DataBackup"
	            , "Create_Working_Paper":         "Task_CreateWorkingPaper" }

	target_func := task_map[work]
	if (target_func != "") {
		%target_func%()
	} else {
		MsgBox, 48, Error, Unregistered task: %work%
	}
}
return

;
; Task Functions
;

Task_RenameAndExtract()
{
	global full_name, model_name, folder_name, ext_name, drive_name, org_folder

	FileSelectFile, full_name, , *C:\1\, Select File, *
	if (full_name = "")
	{
		MsgBox, 48, Error, No file was selected.
		return
	}
	if (!FileExist(full_name))
	{
		MsgBox, 48, Error, Please select a valid file.
		return
	}
	FileGetAttrib, attributes, %full_name%
	if InStr(attributes, "D")
	{
		MsgBox, 48, Error, The selected path is not a file.
		return
	}

	SplitPath, full_name, model_name, folder_name, ext_name,, drive_name
	org_folder := full_name . "\ORG\"

	new_model_name := model_name
	StringUpper, new_model_name, new_model_name
	for index, suffix in ["(GBR)", "-GBR", "_GERBER", "-GERBER", "-(GERBER)"]
		StringReplace, new_model_name, new_model_name, %suffix%, , All

	ext_length := StrLen(ext_name)
	base_name  := SubStr(new_model_name, 1, -ext_length - 1)

	special_chars := "_`;,!@#$%^&*()-+=[]{}|\,;'""""<>?/~ .,"
	Loop, Parse, special_chars
		StringReplace, base_name, base_name, %A_LoopField%, -, All

	while (SubStr(base_name, 1, 1) = "-")
		base_name := Trim(SubStr(base_name, 2))
	while (SubStr(base_name, StrLen(base_name), 1) = "-")
		base_name := Trim(SubStr(base_name, 1, StrLen(base_name) - 1))
	StringReplace, base_name, base_name, --, -, All

	new_model_name := Trim(base_name)
	new_file_name  := folder_name . "\" . new_model_name . "." . ext_name

	FileMove, %full_name%, %new_file_name%, 1
	alz_new_file_name := """" new_file_name """"
	alz_folder_name   := """" folder_name . "\" """"
	Run, ALZipCon.exe -x -oa %alz_new_file_name% %alz_folder_name%
	Sleep, 1000
	StringTrimRight, new_folder_name, new_file_name, 4
	org_folder := new_folder_name . "\ORG"
	FileCreateDir, %org_folder%
	FileMove, %new_file_name%, %org_folder%, 1
}


Task_AutoSave()
{
	global full_name, model_name, folder_name, ext_name, drive_name, org_folder, orgpcb_name, workpcb_name

	FileSelectFolder, full_name, *C:\1\, 3
	SplitPath, full_name, model_name, folder_name, ext_name,, drive_name

	scrfile_name := "C:\ACT_60\Tools\input.scr"
	FileDelete, %scrfile_name%
	org_folder   := full_name . "\ORG\"
	orgpcb_name  := full_name . "\ORG\" . model_name . "_org.cam"
	workpcb_name := full_name . "\" . model_name . ".cam"

	FileAppend, `nsetsaveasfile@ "%orgpcb_name%", %scrfile_name%
	FileAppend, `nsetsaveasfile@ "%workpcb_name%", %scrfile_name%

	SetTitleMatchMode, 2
	WinWait,     Untitled - CAM350 V 9.5
	WinActivate, Untitled - CAM350 V 9.5
	WinWaitActive, Untitled - CAM350 V 9.5
	Send, ^{F10}
}



Task_CopyAndCompress()
{
	global full_name, model_name, folder_name, ext_name, drive_name, company
	global aoi_export_folder, bbt_export_folder, drill_export_folder, film_export_folder
	global metal_export_folder, pnl_export_folder, inkjet_export_folder, ldi_export_folder
	global aoi_export_file, bbt_export_file, drill_export_file, film_export_file
	global metal_export_file, inkjet_export_file, ldi_export_file, panel_export_file, metal_folder

	FileSelectFolder, full_name, *C:\1\, 3
	SplitPath, full_name, model_name, folder_name, ext_name,, drive_name

	if (company = "hwanduk")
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

		drill_copy_file        := full_name . "\DRILL_ROUTER\" . model_name . ".drl"
		outer_aoi_copy_folder  := full_name . "\AOI(OUTER)\"
		file_copy(drill_copy_file, outer_aoi_copy_folder)

		org_folder := full_name . "\ORG\"
		bbt_folder := full_name . "\BBT\"
		fileExtensions := ["*.zip", "*.lzh", "*.alz", "*.arj", "*.rar", "*.egg", "*.tar", "*.tgz"]
		Loop, % fileExtensions.MaxIndex()
			file_copy(org_folder . "\" . fileExtensions[A_Index], bbt_folder)

		CompressFolder(aoi_export_folder,       aoi_export_file)
		CompressFolder(outer_aoi_export_folder, outer_aoi_export_file)
		CompressFolder(bbt_export_folder,       bbt_export_file)
		CompressFolder(film_export_folder,      film_export_file)
		CompressFolder(inkjet_export_folder,    inkjet_export_file)
		CompressFolder(ldi_export_folder,       ldi_export_file)
		CompressFolder(drill_export_folder,     drill_export_file)

		WaitForFile(drill_export_file)
		file_copy(drill_export_file, panel_export_file)

		metal_folder := full_name . "\METAL\"
		Loop, %metal_folder%\*.*, 2
		{
			metal_folder_name := metal_folder . A_LoopFileName . "\*.*"
			metal_file_name   := """" . metal_folder . A_LoopFileName . ".zip" . """"
			CompressFolder(metal_folder_name, metal_file_name)
		}
	}

	if (company = "dmt" || company = "gaon")
	{
		aoi_export_folder    := full_name . "\" . model_name . "(AOI)\*.*"
		bbt_export_folder    := full_name . "\" . model_name . "(BBT)\*.*"
		drill_export_folder  := full_name . "\" . model_name . "(DRILL_ROUTER)\*.*"
		film_export_folder   := full_name . "\" . model_name . "(FILM)\*.*"
		metal_export_folder  := full_name . "\" . model_name . "(METAL)\*.*"
		pnl_export_folder    := full_name . "\" . model_name . "(PNL)\*.*"
		inkjet_export_folder := full_name . "\" . model_name . "(INK)\*.*"

		aoi_export_file    := full_name . "\" . model_name . "(AOI)\" . model_name . "(AOI).ZIP"
		bbt_export_file    := full_name . "\" . model_name . "(BBT)\" . model_name . "(BBT).ZIP"
		film_export_file   := full_name . "\" . model_name . "(FILM)\" . model_name . "(FILM).zip"
		metal_export_file  := full_name . "\" . model_name . "(METAL)\" . model_name . "(METAL).zip"
		inkjet_export_file := full_name . "\" . model_name . "(INK)\" . model_name . "(INK).zip"
		drill_export_file  := full_name . "\" . model_name . "(DRILL_ROUTER)\" . model_name . "(DRILL_ROUTER).zip"
		pnl_export_file    := full_name . "\" . model_name . "(PNL)\" . model_name . "(PNL).zip"

		org_folder := full_name . "\ORG\"
		bbt_folder := full_name . "\BBT\"
		fileExtensions := ["*.zip", "*.lzh", "*.alz", "*.arj", "*.rar", "*.egg", "*.tar", "*.tgz"]
		Loop, % fileExtensions.MaxIndex()
			file_copy(org_folder . "\" . fileExtensions[A_Index], bbt_folder)

		CompressFolder(aoi_export_folder,    aoi_export_file)
		CompressFolder(bbt_export_folder,    bbt_export_file)
		CompressFolder(film_export_folder,   film_export_file)
		CompressFolder(inkjet_export_folder, inkjet_export_file)
		CompressFolder(ldi_export_folder,    ldi_export_file)
		CompressFolder(drill_export_folder,  drill_export_file)

		WaitForFile(drill_export_file)
		file_copy(drill_export_file, panel_export_file)

		metal_folder := full_name . "\METAL\"
		Loop, %metal_folder%\*.*, 2
		{
			metal_folder_name := metal_folder . A_LoopFileName . "\*.*"
			metal_file_name   := """" . metal_folder . A_LoopFileName . ".zip" . """"
			CompressFolder(metal_folder_name, metal_file_name)
		}
	}
}

Task_DataBackup()
{
	global full_name, model_name, folder_name, ext_name, drive_name, company, customer
	global aoi_export_folder, bbt_export_folder, drill_export_folder, film_export_folder
	global pnl_export_folder, inkjet_export_folder, ldi_export_folder
	global aoi_export_file, bbt_export_file, drill_export_file, film_export_file
	global inkjet_export_file, ldi_export_file, panel_export_file
	global backup_sub_folder, backup_main_folder, backup_drill_folder

	FileSelectFolder, full_name, *C:\1\, 3
	SplitPath, full_name, model_name, folder_name, ext_name,, drive_name

	read_press_info_file()

	if (company = "hwanduk")
	{
		aoi_export_folder    := full_name . "\AOI\*.*"
		bbt_export_folder    := full_name . "\BBT\*.*"
		drill_export_folder  := full_name . "\DRILL_ROUTER\*.*"
		film_export_folder   := full_name . "\FILM\*.*"
		pnl_export_folder    := full_name . "\PNL\*.*"
		inkjet_export_folder := full_name . "\INK\*.*"
		ldi_export_folder    := full_name . "\LDI\*.*"

		aoi_export_file    := full_name . "\AOI\" . model_name . "(AOI).ZIP"
		bbt_export_file    := full_name . "\BBT\" . model_name . "(BBT).ZIP"
		film_export_file   := full_name . "\FILM\" . model_name . "(FILM).zip"
		inkjet_export_file := full_name . "\INK\" . model_name . ".zip"
		ldi_export_file    := full_name . "\LDI\" . model_name . ".zip"
		drill_export_file  := full_name . "\" . model_name . ".ZIP"
		panel_export_file  := full_name . "\" . model_name . ".LZH"

		backup_sub_folder  := "\\Workserver\d\CAM\WORK-DATA\"
		backup_main_folder := "\\camserver\E\WORK-DATA\"
		backup_drill_folder := "\\Hwanduk\nc\EDIT\"

		if !FileExist(backup_sub_folder) {
			MsgBox, Not connected to server. (Backup Server)
			return
		}
		if !FileExist(backup_main_folder) {
			MsgBox, Not connected to server. (Main Server)
			return
		}

		file_copy(drill_export_file, backup_drill_folder)

		backup_router_folder := backup_sub_folder . "ROUTER\"
		if !FileExist(backup_router_folder)
			FileCreateDir, %backup_router_folder%
		FormatTime, currentDate, , MMdd
		backup_router_folder := backup_router_folder . currentDate . "\"
		if !FileExist(backup_router_folder)
			FileCreateDir, %backup_router_folder%
		file_copy(drill_export_file, backup_router_folder)

		backup_sub_folder := EnsureDateFolder(backup_sub_folder, customer, model_name)
		if (backup_sub_folder = "")
			return
		file_copy(folder_name . "\" . model_name . "\", backup_sub_folder)

		backup_main_folder := EnsureDateFolder(backup_main_folder, customer, model_name)
		if (backup_main_folder = "")
			return
		file_copy(folder_name . "\" . model_name . "\", backup_main_folder)
	}
}

Task_CreateWorkingPaper()
{
	global full_name, model_name, folder_name, ext_name, drive_name
	global master_working_paper, working_paper, working_paper_txt
	global cam_info_file

	FileSelectFolder, full_name, *C:\1\, 3
	SplitPath, full_name, model_name, folder_name, ext_name,, drive_name

	master_working_paper := A_Desktop . "\" . "MASTER_Working_Paper.xls"
	working_paper        := full_name . "\" . model_name . "(Working_Paper).xls"
	working_paper_txt    := model_name . "(Working_Paper).xls"
	cam_info_file        := "C:\ACT_60\Scr(main)\scrtemp\" . model_name . "_cam.info"
	create_working_paper()
}



; Utility: Wait for file creation (10sec timeout)
WaitForFile(filePath, timeout_ms = 10000)
{
	start := A_TickCount
	Loop {
		if FileExist(filePath)
			return true
		if (A_TickCount - start > timeout_ms) {
			MsgBox, File not found: %filePath%
			return false
		}
		Sleep, 100
	}
}

; Utility: Ensure Year/Month/Day/Customer/Model folders
EnsureDateFolder(base, customer_name, model)
{
	FormatTime, yr,  , yyyy
	FormatTime, mon, , MM
	FormatTime, day, , MMdd
	path := base . yr . "\" . mon . "Month\" . day . "\" . customer_name . "\" . model . "\"
	Loop, Parse, path, \
	{
		partial := SubStr(path, 1, InStr(path, A_LoopField) + StrLen(A_LoopField) - 1)
		if !FileExist(partial)
			FileCreateDir, %partial%
	}
	return path
}

; Keyword -> Standard Color Name mapping (Dictionary based)
; Return: "GREEN" / "WHITE" / "BLUE" / "RED" / "BLACK" / "BLACK MATTE" / "BLACK GLOSSY" / ""
ResolveColor(text)
{
	; Simple color mapping (Keyword -> Standard Name)
	color_map := { "GREEN":  "GREEN"
	             , "GREEN":   "GREEN"
	             , "WHITE":  "WHITE"
	             , "WHITE":   "WHITE"
	             , "WHITE":   "WHITE"
	             , "BLUE":   "BLUE"
	             , "BLUE":   "BLUE"
	             , "RED":    "RED"
	             , "RED":   "RED"
	             , "BLACK":  "BLACK"
	             , "BLACK":   "BLACK"
	             , "BLACK":   "BLACK" }

	found := ""
	for keyword, color_name in color_map {
		if InStr(text, keyword) {
			found := color_name
			break
		}
	}

	; BLACK group: Add Matte/Glossy suffix
	if (found = "BLACK") {
		if InStr(text, " Matte")
			return "BLACK  Matte"
		if InStr(text, " Glossy")
			return "BLACK  Glossy"
	}

	return found
}

CompressFolder(srcFolder, destFile) {
    srcFolder := """" . srcFolder . "*.*" . """"
    destFile := """" . destFile . """"

    run ALZipCon.exe -a -d %srcFolder% %destFile%

    if ErrorLevel {
        MsgBox, Error occurred during compression: %srcFolder%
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
	global press_file, model_name, pcb_area_xsize, pcb_area_ysize, pnl_xsize, pnl_ysize, stack_dist, delevery
	global working_pnl_ea, thickness, surface_treat, psr_color, silk_color, customer, delevery_ea, adding_text
	global outer_copper_1, inner_copper_1, append_spec_2

	press_file := "C:\ACT_60\Scr(main)\scrtemp\" . model_name . "_press"
	if (FileExist(press_file) = "")
	{
		msgbox, "Model_press file not found."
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
	global cam_info_file, layer_max, layer_min, inn_layer_min, inn_layer_max, build_up, core_exist, ivh_comp
	global ivh_sold, hot_press, via_type, large_window, core_comp, core_sold

	if (FileExist(cam_info_file) = "")
	{
		msgbox, "Model_cam.info file not found."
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
	global array_file, pnl_xsize, pnl_ysize, pnl_array_xea, pnl_array_yea
	global pnl_array_xea2, pnl_array_yea2, array_xea, array_yea, array_ea, pnl_array_ea

	array_file := "C:\ACT_60\Scr(main)\scrtemp\" . model_name . "_array.kac"

	if (FileExist(array_file) = "")
	{
		msgbox, "Model_array.kac file not found."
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
	filePath := A_Desktop . "\master_paper\Company_Spec.xlsx"
	sheetName := "Hole_Plating_Company"

	connectionString := "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" filePath ";Extended Properties=""Excel 12.0 Xml;HDR=NO"";"
	query := "SELECT [F1], [F2] FROM [Hole_Plating_Company$]"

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



create_working_paper()
{
	global master_working_paper, working_paper, working_paper_txt, master_etc_paper, etc_paper, etc_paper_txt
	global model_name, pnl_xsize, pnl_ysize, pnl_array_xea, pnl_array_yea, pnl_array_ea, array_ea, layer_max, build_up, ivh_comp, hot_press, via_type
	global delevery, thickness, psr_color, silk_color, product_type, adding_text, customer, append_spec_2

	read_cam_info_file()
	read_array_info_file()
	file_copy(master_working_paper, working_paper)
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
		xl.Sheets("Press").Delete()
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

		if (instr(temp_str, "Delivery") <> 0)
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
						psr_color := ResolveColor(temp_str)
					}

				if (psr_color <> "")
				{
					silk_color := ResolveColor(temp_str)
				}
			}
		}
	}

	If ((psr_color = "BLACK") and (InStr(model_name, "BT", StartingPos := 1) <> 0) and (psr_color = "BLACK"))
	{
		psr_color := "BLACK  Matte"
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
		xl.Range("K" . psr_remark_cell).Value := psr_color . "  Caution!"
		xl.ActiveSheet.range("K" . psr_remark_cell).Interior.ColorIndex := 0
	}
	if (silk_color <> "")
	{
		xl.Range("E" . silk_cell).Value := silk_color
		xl.ActiveSheet.range("E" . silk_cell).Interior.ColorIndex := 0
		xl.Range("K" . silk_remark_cell).Value := silk_color . "  Caution!"
		xl.ActiveSheet.range("K" . silk_remark_cell).Interior.ColorIndex := 0
	}
}


^Numpad9::
{
	Settimer, ClosePopups, Delete
	exitapp
}
return