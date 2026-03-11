DriveGet, hard_id, serial, C:\
if (hard_id < 0)
    hard_id := hard_id * -1

superviser_ids := { "3969979307": 1, "2263884169": 1, "1747066555": 1, "1342919730": 1 }

val1 := superviser_ids["" . hard_id]
hard_id_str := Format("{:s}", hard_id)
val2 := superviser_ids[hard_id_str]

for key, val in superviser_ids
{
    if (key == hard_id)
        val3 := val
}

FileDelete, out.txt
FileAppend, % "Concat String: " (val1=="" ? "EMPTY" : val1) "`n", out.txt
FileAppend, % "Format String: " (val2=="" ? "EMPTY" : val2) "`n", out.txt
FileAppend, % "For-loop comparison: " (val3=="" ? "EMPTY" : val3) "`n", out.txt
