Set WshShell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)
WshShell.CurrentDirectory = scriptDir
WshShell.Run "pythonw """ & scriptDir & "\serve.py""", 0, False
WScript.Sleep 500
WshShell.Run "http://localhost:8080"
