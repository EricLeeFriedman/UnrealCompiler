# Runs prog.exe of each folder in Visual Studio's debugger, stopping at lines of prog.cpp, and writes what the
# debugger shows there: "folder<TAB>stop<TAB>expression<TAB>type<TAB>value", with "stack" for the functions of the
# call stack. debugger_test.py says where to stop, and judges.
#
#     visual_studio.ps1 -Folders A,B -Stops "name:line:expression|expression;name:line:..." -Out FILE
#
# The first line written is the id of the Visual Studio that was started, for whoever has to end it.
param([string]$Folders, [string]$Stops, [string]$Out)
$ErrorActionPreference = "Stop"

function Say([string[]]$parts) { ($parts -join "`t") | Out-File -FilePath $Out -Append -Encoding utf8 }

# Visual Studio refuses a call while it is busy: then it is asked again.
function Ask([scriptblock]$what) {
    for ($i = 0; ; $i++) {
        try { return & $what } catch {
            $busy = $_.Exception.ToString() -match "0x8001010A|0x80010001|RPC_E_"
            if (-not $busy -or $i -ge 240) { throw }
            Start-Sleep -Milliseconds 500
        }
    }
}

Add-Type -Namespace Win -Name Window -MemberDefinition '[DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(System.IntPtr window, out uint process);'
$type = @("VisualStudio.DTE.18.0", "VisualStudio.DTE.17.0", "VisualStudio.DTE") | Where-Object { [type]::GetTypeFromProgID($_) } | Select-Object -First 1
if (-not $type) { throw "Visual Studio is not installed" }
$dte = New-Object -ComObject $type
try {
    $process = [uint32]0
    $window = Ask { $dte.MainWindow.HWnd }
    [void][Win.Window]::GetWindowThreadProcessId([IntPtr]$window, [ref]$process)
    Say @("process", "$process", (Ask { $dte.Version }))
    Ask { $dte.SuppressUI = $true }
    foreach ($folder in $Folders.Split(",")) {
        $name = Split-Path $folder -Leaf
        Ask { $dte.Solution.Open("$folder\prog.exe") }
        foreach ($stop in $Stops.Split(";")) {
            $stopName, $line, $rest = $stop.Split(":", 3)
            [void](Ask { $dte.Debugger.Breakpoints.Add("", "$folder\prog.cpp", [int]$line) })
            Ask { $dte.Debugger.Go($true) }
            $mode = Ask { $dte.Debugger.CurrentMode }
            if ($mode -ne 2) { Say @($name, $stopName, "stopped", "", "no: $mode"); break }
            $stack = Ask { @($dte.Debugger.CurrentThread.StackFrames | ForEach-Object { $_.FunctionName }) -join " < " }
            Say @($name, $stopName, "stack", "", $stack)
            foreach ($expression in $rest.Split("|")) {
                $seen = Ask { $dte.Debugger.GetExpression($expression, $false, 10000) }
                Say @($name, $stopName, $expression, (Ask { $seen.Type }), (Ask { $seen.Value }))
            }
            Ask { $dte.Debugger.Breakpoints | ForEach-Object { $_.Delete() } }
        }
        if ((Ask { $dte.Debugger.CurrentMode }) -ne 1) { Ask { $dte.Debugger.TerminateAll() } }
        while ((Ask { $dte.Debugger.CurrentMode }) -ne 1) { Start-Sleep -Milliseconds 200 }
        Ask { $dte.Solution.Close($false) }
    }
} finally {
    try { Ask { $dte.Quit() } } catch { }
}
