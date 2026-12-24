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

# Visual Studio refuses a call while it is busy: then COM is to ask again.
Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;
[ComImport, Guid("00000016-0000-0000-C000-000000000046"), InterfaceType(ComInterfaceType.InterfaceIsIUnknown)]
public interface IMessageFilter {
    [PreserveSig] int HandleInComingCall(int type, IntPtr task, int ticks, IntPtr info);
    [PreserveSig] int RetryRejectedCall(IntPtr task, int ticks, int reject);
    [PreserveSig] int MessagePending(IntPtr task, int ticks, int pending);
}
public class AskAgain : IMessageFilter {
    public int HandleInComingCall(int type, IntPtr task, int ticks, IntPtr info) { return 0; }
    public int RetryRejectedCall(IntPtr task, int ticks, int reject) { return ticks < 180000 ? 250 : -1; }
    public int MessagePending(IntPtr task, int ticks, int pending) { return 2; }
    [DllImport("ole32.dll")] static extern int CoRegisterMessageFilter(IMessageFilter filter, out IMessageFilter old);
    public static int Register() { IMessageFilter old; return CoRegisterMessageFilter(new AskAgain(), out old); }
}
"@

# (PowerShell gives nothing for a property that could not be read.)
function Wait-For([string]$what, [scriptblock]$value) {
    for ($i = 0; $i -lt 240; $i++) {
        $found = & $value
        if ($null -ne $found) { return $found }
        Start-Sleep -Milliseconds 500
    }
    throw "Visual Studio does not give $what"
}

$result = [AskAgain]::Register()
if ($result) { throw "CoRegisterMessageFilter: $result" }
$type = @("VisualStudio.DTE.18.0", "VisualStudio.DTE.17.0", "VisualStudio.DTE") | Where-Object { [type]::GetTypeFromProgID($_) } | Select-Object -First 1
if (-not $type) { throw "Visual Studio is not installed" }
$before = @(Get-Process devenv -ErrorAction SilentlyContinue | ForEach-Object { $_.Id })
$dte = New-Object -ComObject $type
try {
    $process = Get-Process devenv | Where-Object { $before -notcontains $_.Id } | Select-Object -First 1
    Say @("process", "$($process.Id)", $type)
    Say @("version", (Wait-For "its version" { $dte.Version }))
    $dte.SuppressUI = $true
    $debugger = Wait-For "its debugger" { $dte.Debugger }
    foreach ($folder in $Folders.Split(",")) {
        $name = Split-Path $folder -Leaf
        # (A program is opened as a project of its own; Solution.Open takes only a solution.)
        [void]$dte.Solution.AddFromFile("$folder\prog.exe")
        foreach ($stop in $Stops.Split(";")) {
            $stopName, $line, $rest = $stop.Split(":", 3)
            [void]$debugger.Breakpoints.Add("", "$folder\prog.cpp", [int]$line)
            $debugger.Go($true)
            $mode = Wait-For "its state" { $debugger.CurrentMode }
            if ($mode -ne 2) { Say @($name, $stopName, "stopped", "", "no: $mode"); break }
            $stack = Wait-For "the call stack" { @($debugger.CurrentThread.StackFrames | ForEach-Object { $_.FunctionName }) -join " < " }
            Say @($name, $stopName, "stack", "", $stack)
            foreach ($expression in $rest.Split("|")) {
                foreach ($rules in @($false, $true, $false)) {
                    $seen = $debugger.GetExpression($expression, $rules, 10000)
                    $inside = @($seen.DataMembers | ForEach-Object { "$($_.Name)=$($_.Value)" }) -join "; "
                    Say @($name, $stopName, "$expression rules=$rules", "$($seen.Type)", "$($seen.Value)", $inside)
                }
            }
            foreach ($frame in @($debugger.CurrentStackFrame)) { foreach ($l in $frame.Locals) { Say @($name, $stopName, "local $($l.Name)", $l.Type, $l.Value) } }
            try { foreach ($pane in $dte.ToolWindows.OutputWindow.OutputWindowPanes) { $sel = $pane.TextDocument.Selection; $sel.SelectAll(); Say @($name, "pane $($pane.Name)", $sel.Text) } } catch { Say @("no panes", "$_") }
            while ($debugger.Breakpoints.Count) { $debugger.Breakpoints.Item(1).Delete() }
        }
        if ($debugger.CurrentMode -ne 1) { $debugger.TerminateAll() }
        while ($debugger.CurrentMode -ne 1) { Start-Sleep -Milliseconds 200 }
        $dte.Solution.Close($false)
    }
} finally {
    $dte.Quit()
}
