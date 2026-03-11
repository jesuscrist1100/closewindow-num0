import os

SCRIPT_PATH = r"c:\PROG\AHK\closewindow+num0\closewindow+num0.ahk"

def main():
    # Attempt to read the AHK file using CP949 or UTF-8
    try:
        with open(SCRIPT_PATH, 'r', encoding='utf-8') as f:
            content = f.read()
            if ';;' in content[:500] and '' in content[:500]:  # Detection of broken korean characters
                raise Exception("Corrupted utf-8 reading")
    except Exception as e:
        with open(SCRIPT_PATH, 'r', encoding='cp949') as f:
            content = f.read()

    # 1. Add InitAuthentication() and GroupAdd to the top of the file
    init_code = """
InitAuthentication() {
    global is_user_accepted := 0
    global current_version := "demo"
    global company, expire_date
    
    DriveGet, hard_id, serial, C:\\
    FormatTime, current_date,, yyyyMMdd
    
    ; O(1) Hash Map for authentication
    auth_db := { "hwanduk": { "1208923514": "patch"         
                            , "1858142459": "patch"         
                            , "2249897886": "superviser"    
                            , "3636125264": "patch" }       
               , "intime":  { "2431246768": "patch"         
                            , "1924319332": "patch"         
                            , "839048326":  "patch" }       
               , "gaon":    { "1848525959": "patch"         
                            , "1655483434": "patch"         
                            , "2386537473": "patch"         
                            , "214920957":  "patch"         
                            , "3325423290": "patch" }       
               , "mjt":     { "953103225":  "patch" }       
               , "superviser": { "3969979307": "superviser"
                               , "2263884169": "superviser"
                               , "1747066555": "superviser"
                               , "1342919730": "superviser" 
                               , "1960262689": "superviser" 
                               , "1220323359": "superviser" 
                               }
               }
               
    company_file := "C:\\ACT_60\\Tools\\company.info"
    if FileExist(company_file) {
        FileReadLine, company_name, %company_file%, 1
        company := LTrim(company_name)
        StringLower, company, company
    } else {
        company := ""
    }
    
    if (auth_db["superviser"][hard_id] != "") {
        is_user_accepted := 1
        current_version := "superviser"
    } 
    else if (auth_db[company] != "") {
        if (auth_db[company][hard_id] != "") {
            is_user_accepted := 1
            current_version := auth_db[company][hard_id]
        }
    }
    
    if ((current_date > expire_date) and (current_version == "demo") and (current_version != "superviser")) {
        is_user_accepted := 0
        MsgBox, "Your DEMO Over!!!"
        ExitApp
    }
    
    if (is_user_accepted == 0) {
        MsgBox, "Can Not Accepted!!!"
        ExitApp
    }
}

GroupAdd, AnnoyingWindows, Composite to Layer
GroupAdd, AnnoyingWindows, Move Tooling Origin
GroupAdd, AnnoyingWindows, Tooling Origin
GroupAdd, AnnoyingWindows, Raster Polygon to Vector Filled
GroupAdd, AnnoyingWindows, No Action Taken
GroupAdd, AnnoyingWindows, Segment->Arcs
GroupAdd, AnnoyingWindows, Import Netlist
GroupAdd, AnnoyingWindows, Net Extract
GroupAdd, AnnoyingWindows, DRC
GroupAdd, AnnoyingWindows, Export Aperture
GroupAdd, AnnoyingWindows, teardrop.err
"""

    watcher_code = """
close_window:
{
    IfWinExist, ahk_group AnnoyingWindows
    {
        WinGetTitle, active_title, A
        if (active_title == "Composite to Layer") {
            WinKill, Composite to Layer
        } else if (active_title == "Move Tooling Origin") {
            ControlClick, 예(&Y), Move Tooling Origin,,,,NA
            WinKill, Move Tooling Origin
        } else if (InStr(active_title, "Tooling Origin")) {
            ControlClick, 확인, Tooling Origin,,,,NA
            WinKill, %active_title%
        } else if (InStr(active_title, "Convert this data into a Vector Filled Polygon?")) {
            ControlClick, 확인, Tooling Origin,,,,NA
            WinKill, %active_title%
        } else if (InStr(active_title, "No Action Taken")) {
            ControlClick, 확인, No Action Taken,,,,NA
            WinKill, %active_title%
        } else if (InStr(active_title, "Segment->Arcs")) {
            ControlClick, 확인, Segment->Arcs,,,,NA
        } else if (InStr(active_title, "Import Netlist")) {
            ControlClick, 확인, Import Netlist,,,,NA
            WinKill, %active_title%
        } else if (InStr(active_title, "Net Extract")) {
            ControlClick, 예(&Y), Net Extract,,,,NA
            WinKill, %active_title%
        } else if (InStr(active_title, "DRC")) {
            ControlClick, 아니오(&N), DRC,,,,NA
        } else if (InStr(active_title, "Export Aperture")) {
            ControlClick, Button4, Export Aperture, Show this message again
            ControlClick, Button1, Export Aperture, OK,,, NA
        } else if (InStr(active_title, "teardrop.err")) {
            WinKill, teardrop.err
        } else if (InStr(active_title, "External Netlist Import Completed.")) {
            ControlClick, Button2, External Netlist Import Completed., Do not show this message again.,,,NA
            ControlClick, Button1, External Netlist Import Completed., OK,,,NA
            WinKill, External Netlist Import Completed.
        } else if (InStr(active_title, "CAMNT95.EXE")) {
            ControlClick, Button1,, OK,,, NA
        }
    }
}
return
"""

    ok_dispatcher_code = """
Ok:
{
    Gui, Submit, NoHide
    Gui, Destroy
    SendMessage, 0x184, , , ListBox

    task_map := { "파일이름변경후압축풀기": "Task_RenameAndExtract"
                , "캐드종류": "Task_CadType"
                , "자동화스크립트": "Task_AutoScript"
                , "마스터생성": "Task_MasterCreate"
                , "60데이터": "Task_Export60Data"
                , "배열좌표저장": "Task_ArraySave"
                , "라우팅및테이터압축": "Task_RoutingExtract"
                , "멀티작업지시서": "Task_MultiWorkPaper"
                , "작업지시서생성": "Task_CreateWorkPaper"
                , "마스터지시서": "Task_MasterWorkPaper"
                , "멀티작업지시서생성": "Task_MultiWorkPaper"
                , "멀티마스터지시서": "Task_MultiMasterWorkPaper"
                , "작업지시서정리": "Task_WorkPaper"
                , "마스터지시서정리": "Task_MasterPaper"
                , "작업지시서": "Task_WorkPaper"
                , "마스터지시서": "Task_MasterPaper" }

    target_func := task_map[work]
    
    if (target_func != "") {
        %target_func%()
    } else {
        MsgBox, 48, 오류, 등록되지 않은 작업입니다: %work%
    }
}
return
"""

    # First replace null checks in the entire content
    content = content.replace(' = ""', ' == ""')
    content = content.replace(' <> ""', ' != ""')
    content = content.replace('if (work = "', 'if (work == "')
    content = content.replace('if (work="', 'if (work=="')

    lines = content.split('\n')
    out_lines = []
    
    funcs = {}
    
    i = 0
    while i < len(lines):
        line = lines[i]
        
        if line.strip() == "global work := 0":
            out_lines.append(line)
            out_lines.append("\nInitAuthentication()")
            out_lines.append(init_code)
            i += 1
            continue
            
        if line.strip() == "close_window:":
            out_lines.append(watcher_code.strip())
            # Skip the old block
            while True:
                i += 1
                if i >= len(lines): break
                if lines[i].strip() == "return":
                    # Check if the previous line is `}`
                    # close_window ends with `}` \n `return` \n
                    if i > 0 and "}" in lines[i-1]:
                        break
            i += 1
            continue
            
        if line.strip() == "Ok:":
            out_lines.append(ok_dispatcher_code.strip())
            
            # Now we are inside Ok:
            i += 1
            brace_count = 0
            if i < len(lines) and lines[i].strip() == "{":
                brace_count = 1
                i += 1
                
            while brace_count > 0 and i < len(lines):
                line = lines[i]
                stripped = line.strip()
                
                if stripped.startswith("if (work ==") or stripped.startswith("if(work=="):
                    # Start func extraction
                    val = line.split('"')[1]
                    task_name = "Task_" + val.replace(" ", "")
                
                    i += 1
                    block_brace = 0
                    if lines[i].strip() == "{":
                        block_brace = 1
                        i += 1
                        
                    task_body = []
                    while block_brace > 0 and i < len(lines):
                        if '{' in lines[i]: block_brace += lines[i].count('{')
                        if '}' in lines[i]: block_brace -= lines[i].count('}')
                        
                        if block_brace > 0:
                            task_body.append(lines[i])
                        elif lines[i].strip() != "}":
                            pass # skip isolated closing brace
                            
                        i += 1
                        
                    funcs[task_name] = "\n" + task_name + "() {\n    global\n" + "\n".join(task_body) + "\n}\n"
                    
                    continue

                if '{' in line: brace_count += line.count('{')
                if '}' in line: brace_count -= line.count('}')
                i += 1
                
            # Add all the extracted functions
            for fname, fbody in funcs.items():
                out_lines.append(fbody)
                
            continue

        out_lines.append(line)
        i += 1
        
    final_output = "\n".join(out_lines)
    
    with open(SCRIPT_PATH, 'w', encoding='utf-8-sig') as f:
        f.write(final_output)

    print("Refactoring complete.")

if __name__ == "__main__":
    main()
