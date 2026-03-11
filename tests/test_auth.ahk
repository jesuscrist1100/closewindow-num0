DriveGet, hard_id, serial, C:\
hard_id_raw := hard_id
if (hard_id < 0)
{
    hard_id := hard_id * -1
}
hard_id := hard_id . ""

superviser_ids := { "3969979307": 1, "2263884169": 1, "1747066555": 1, "1342919730": 1 }

val1 := superviser_ids[hard_id_raw]
val2 := superviser_ids[hard_id]
val3 := superviser_ids["1747066555"]
val4 := superviser_ids[1747066555]

FileDelete, out.txt
FileAppend, % "Raw DriveGet: " hard_id_raw "`n", out.txt
FileAppend, % "After processing: " hard_id "`n", out.txt
FileAppend, % "Lookup with raw: " (val1=="" ? "EMPTY" : val1) "`n", out.txt
FileAppend, % "Lookup with processed: " (val2=="" ? "EMPTY" : val2) "`n", out.txt
FileAppend, % "Lookup with String literal: " (val3=="" ? "EMPTY" : val3) "`n", out.txt
FileAppend, % "Lookup with Int literal: " (val4=="" ? "EMPTY" : val4) "`n", out.txt
