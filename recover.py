import os
import codecs

# C:\PROG\AHK\closewindow+num0\closewindow+num0.ahk.bak has the original CP949 data but PowerShell `Type` might have corrupted it when saving to utf-8.
# Actually, the original file from the user was c:\PROG\AHK\closewindow+num0\closewindow+num0.ahk which I copied to closewindow+num0.ahk.bak. 
# Oh wait, the initial powershell command `Get-Content ... -Encoding Default | Set-Content ... -Encoding UTF8` corrupted the ahk file because `Default` encoding in PS could be wrong.
# Let's restore from the older file if possible, or just read the current one as CP949 and hope it's not permanently lost.
# Wait, user said `always run 이 선택 되어 있는데 왜 자꾸 물어보나?` - this is feedback about the workflow or standard AHK running, but also `한글 여전히 다 깨져 있다.` (Korean is still broken).

BAK_PATH = r"c:\PROG\AHK\closewindow+num0\closewindow+num0.ahk.bak"
AHK_PATH = r"c:\PROG\AHK\closewindow+num0\closewindow+num0.ahk"

def main():
    # The file we have in .bak is already corrupted from the first step because we copied the ALREADY CORRUPTED .ahk over to .bak 
    # WAIT: I did `Copy-Item closewindow+num0.ahk closewindow+num0.ahk.bak` at step 45, which was AFTER I corrupted it.
    # Where is the original? Is there a previous backup?
    
    # If the user has a `closewindow+num0_bak.ahk` (which the user mentioned in a previous conversation), we should check if it exists in the folder.
    print("Checking for _bak.ahk...")
    orig_bak = r"c:\PROG\AHK\closewindow+num0\closewindow+num0_bak.ahk"
    
    try:
        if os.path.exists(orig_bak):
            print("Found _bak.ahk!")
            with open(orig_bak, 'r', encoding='euc-kr') as f:
                content = f.read()
            print("Loaded original EUC-KR backup.")
        else:
            print("Trying to read CP949 from the .bak file just in case it's not corrupted...")
            with open(BAK_PATH, 'rb') as f:
                raw = f.read()
            # Try to decode
            content = raw.decode('euc-kr')
            print("Loaded from .ahk.bak using euc-kr successfully.")
    except Exception as e:
        print("Failed to decode properly. Falling back to what we have.")
        with open(AHK_PATH, 'r', encoding='utf-8') as f:
            content = f.read()

    # If parsing succeeded, write it out to inspect
    with open(r"c:\PROG\AHK\closewindow+num0\debug_encoding.txt", "w", encoding="utf-8") as f:
        f.write(content[:1000])

if __name__ == "__main__":
    main()
