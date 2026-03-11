# AutoHotkey (v1) Development Notes & Quirks

This document serves as a developer log to record AHK v1-specific quirks, bugs encountered, and their workarounds. Since AI models and standard developers are usually more accustomed to modern, strictly-typed languages (like Python, TypeScript, etc.), AHK v1's loose typing and legacy design choices can cause unexpected behaviors. This file will prevent repeating the same mistakes in the future.

---

## 1. Associative Arrays (Objects) and Numeric vs. String Keys

### The Problem
During the refactoring of the `CheckAuth()` logic, hardware IDs were used as keys in an associative array (e.g., `auth_db` and `superviser_ids`). 

Example:
```autohotkey
superviser_ids := { "1747066555": 1 }
```

When fetching the serial via `DriveGet, hard_id, serial, C:\`, `hard_id` originally behaves like a string (`"1747066555"`). 
However, applying mathematical operations such as checking if it's negative (`if (hard_id < 0)`) or multiplying by -1 (`hard_id := hard_id * -1`) forces AutoHotkey to silently cache the variable as a **numeric integer** (`1747066555`) in memory.

When doing a lookup like:
```autohotkey
if (superviser_ids[hard_id] != "")
```
AHK strictly searches the object for the *Integer* key `1747066555`. Since the object was declared with *String* keys (`"1747066555"`), it fails to find the entry and returns empty, causing valid users to be rejected with "Can Not Accepted!!!".

**Attempted Fix that Failed:**
Appended an empty string to force casting back to a string variable:
```autohotkey
hard_id := hard_id . ""
```
This failed because AHK evaluating variables inside `[]` brackets still heavily prefers numbers if the string content looks purely numeric, dynamically treating it as an integer during the object key lookup despite the string cast.

### The Solution
To successfully bypass this dynamic typing flaw, the string concatenation must happen **directly inside the lookup brackets**. This forces the AHK parser to execute a string concatenation operation and pass the purely String result straight to the array indexer.

```autohotkey
; Correct method for enforcing string-key lookup for number-like strings
if (superviser_ids["" . hard_id] != "") {
    ; ...
}
```

---

## 2. Variable Scope and the `local` Keyword

### The Problem
In modern languages, you typically define variables as local to block scopes. AutoHotkey v1 handles this differently. 

If you put an assume-global definition or declare specific globals at the top of a function:
```autohotkey
CheckAuth() {
    global version, company, expire_date
    ; ...
}
```
*All* other variables in that function default to being local automatically. 

Writing `local hard_id, user_accept, current_date` to explicitly declare them throws a runtime Syntax Error (`Local variables must not be declared in this function`). AHK v1 strictly forbids using the `local` keyword explicitly to declare variables if the function is not in "assume-global" mode.

### The Solution
Do not specify `local` when explicitly pulling in global variables with `global var1, var2`. Just assign the variables normally (`user_accept := 0`) and they will be safely scoped locally to the function.

---

## 3. String Quotes and Translation Scripts

### The Problem
When performing mass string replacements, AHK v1 string construction rules were broken. A string like:
```autohotkey
special_chars := "_`;,!@#$%^&*()-+=[]{}|\,;'`"<>?/~ .,"
```
uses backticks (`` ` ``) to escape characters, specifically the quotation mark (`` `" ``).
During string replacement scripts, this was corrupted, causing a `Missing close-quote` syntax error at compile time because the regex/python parser stripped the backtick.

### The Solution
In modern AHK implementations (and AHK v1 standard expressions), it is universally safer to escape double quotes natively by doubling them up rather than relying on backticks inside expression strings.
```autohotkey
special_chars := "_`;,!@#$%^&*()-+=[]{}|\,;'""""<>?/~ .,"
```

---

*End of Notes. Update this document when new AutoHotkey edge cases are discovered.*
