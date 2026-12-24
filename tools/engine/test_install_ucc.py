#!/usr/bin/env python3
"""Tests install_ucc.py on a stand-in UBT made of the lines its edits anchor to, as they read in
UE 5.8.4. A real engine check: python install_ucc.py --engine <engine> --check.

    python -m unittest discover -s tools/engine -p "test_*.py"
"""

import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import install_ucc  # noqa: E402

FILES = {
    "Platform/Windows/UEBuildWindows.cs": """﻿namespace UnrealBuildTool
{
	public enum WindowsCompiler
	{
		Default,
		Clang,
		ClangCustom,
		Intel,
		VisualStudio2022,
	}
	public static class WindowsCompilerExtensions
	{
		public static bool IsClang(this WindowsCompiler Compiler)
		{
			return Compiler == WindowsCompiler.Clang || Compiler == WindowsCompiler.ClangCustom;
		}
	}
	class WindowsPlatform
	{
		public string GetVisualStudioCompilerVersionName()
		{
			switch (Compiler)
			{
				case WindowsCompiler.Clang:
				case WindowsCompiler.ClangCustom:
				case WindowsCompiler.VisualStudio2022:
					return "2015";
			}
		}
		public override void GetExternalBuildMetadata(FileReference? ProjectFile, StringBuilder Metadata)
		{
			base.GetExternalBuildMetadata(ProjectFile, Metadata);
		}
	}
}
""",
    "Platform/Windows/MicrosoftPlatformSDK.cs": """class MicrosoftPlatformSDK
{
		static List<ToolChainInstallation> FindToolChainInstallations(WindowsCompiler Compiler, ILogger Logger)
		{
					if (Compiler == WindowsCompiler.Clang)
					{
					}
					else if (Compiler == WindowsCompiler.Intel)
					{
					}
		}
}
""",
    "Platform/Windows/VCEnvironment.cs": """class VCEnvironment
{
		static FileReference GetCompilerToolPath(WindowsCompiler Compiler, UnrealArch Architecture, DirectoryReference CompilerDir)
		{
			if (Compiler == WindowsCompiler.Clang)
			{
			}
			else if (Compiler == WindowsCompiler.ClangCustom)
			{
			}
		}
		FileReference GetLinkerToolPath(WindowsCompiler Compiler, UnrealArch Architecture, DirectoryReference CompilerDir, DirectoryReference ToochainDir)
		{
			if (bAllowRadLinker)
			{
			}
			else if ((Compiler == WindowsCompiler.Clang || Compiler == WindowsCompiler.ClangCustom) && bAllowClangLinker)
			{
			}
		}
}
""",
    "Platform/Windows/VCCompileAction.cs": """class VCCompileAction
{
		public VCCompileAction(VCEnvironment environment)
		{
			CompilerExe = FileItem.GetItemByFileReference(environment.CompilerPath);
			CompilerType = environment.Compiler;
			CompilerVersion = environment.CompilerVersion.ToString();
			ToolChainVersion = environment.ToolChainVersion.ToString();
		}
		public VCCompileAction(VCCompileAction inAction)
		{
			CompilerVersion = inAction.CompilerVersion;
		}
}
""",
    "System/HotReload.cs": """class HotReload
{
		static bool IsLiveCodingAction(LinkedAction Action)
		{
			return Action.ActionType == ActionType.Compile &&
				(Action.CommandPath.GetFileName().Equals("cl-filter.exe", StringComparison.OrdinalIgnoreCase)
					|| Action.CommandPath.GetFileName().Equals("cl.exe", StringComparison.OrdinalIgnoreCase)
					|| Action.CommandPath.GetFileName().Equals("clang-cl.exe", StringComparison.OrdinalIgnoreCase)
					|| Action.CommandPath.GetFileName().Equals("verse-clang-cl.exe", StringComparison.OrdinalIgnoreCase)
				);
		}
		public static void PatchActionGraphForLiveCoding(IEnumerable<LinkedAction> Actions, Dictionary<FileReference, FileReference> OriginalFileToPatchedFile, HotReloadMode hotReloadMode, ILogger Logger)
		{
					if (!Action.CommandPath.GetFileName().Equals("cl-filter.exe", StringComparison.OrdinalIgnoreCase)
						&& !Action.CommandPath.GetFileName().Equals("cl.exe", StringComparison.OrdinalIgnoreCase)
						&& !Action.CommandPath.GetFileName().Equals("clang-cl.exe", StringComparison.OrdinalIgnoreCase)
						&& !Action.CommandPath.GetFileName().Equals("verse-clang-cl.exe", StringComparison.OrdinalIgnoreCase)
						)
					{
					}
					// Update dependency file path for cl or clang-cl which is in the response file
					if (Action.CommandPath.GetFileName().Equals("cl.exe", StringComparison.OrdinalIgnoreCase)
					    || Action.CommandPath.GetFileName().Equals("clang-cl.exe", StringComparison.OrdinalIgnoreCase)
						|| Action.CommandPath.GetFileName().Equals("verse-clang-cl.exe", StringComparison.OrdinalIgnoreCase))
					{
					}
		}
}
""",
    "Configuration/UEBuildTarget.cs": """namespace UnrealBuildTool
{
	public enum UnrealIntermediateEnvironment
	{
		Default,
		IWYU,
		NonUnity,
		ProfilingCompile,
	}
	class UEBuildTarget
	{
		public static string GetTargetIntermediateFolderName(string TargetName, UnrealIntermediateEnvironment IntermediateEnvironment)
		{
			string TargetFolderName = TargetName;
			switch (IntermediateEnvironment)
			{
				case UnrealIntermediateEnvironment.NonUnity:
					TargetFolderName += "NU";
					break;
				case UnrealIntermediateEnvironment.ProfilingCompile:
					TargetFolderName += "Prof";
					break;
			}
			return TargetFolderName;
		}
	}
}
""",
    "Configuration/Rules/TargetRules.cs": """class TargetRules
{
	TargetRules()
	{
			if (StaticAnalyzer != StaticAnalyzer.None)
			{
				IntermediateEnvironment = UnrealIntermediateEnvironment.Analyze;
			}
			else if (IntermediateEnvironment == UnrealIntermediateEnvironment.Default)
			{
				if (bIWYU)
				{
					IntermediateEnvironment = UnrealIntermediateEnvironment.IWYU;
				}
			}
	}
}
""",
    "Configuration/Descriptors/TargetDescriptor.cs": """class TargetDescriptor
{
		public UnrealIntermediateEnvironment IntermediateEnvironment
		{
			get
			{
				if (bProfilingCompile)
				{
					return UnrealIntermediateEnvironment.ProfilingCompile;
				}
				return UnrealIntermediateEnvironment.Default;
			}
		}
}
""",
    "Executors/ExecutorFactory.cs": """internal class ExecutorFactory : IExecutorFactory
{
	public ActionExecutor GetExecutor(BuildConfiguration buildConfiguration, int actionCount, IEnumerable<TargetDescriptor> targetDescriptors, ILogger logger)
	{
		{ ActionExecutor? uccBuild = UccBuildExecutor.TryCreate(logger); if (uccBuild != null) { return uccBuild; } } // UnrealCompiler: ucc-build executor
		return null;
	}
	public ActionExecutor? PrecreateExecutor(BuildConfiguration buildConfiguration, IEnumerable<TargetDescriptor> targetDescriptors, ILogger logger)
	{
		return null;
	}
}
""",
}


USER_DIRS = ("PROGRAMDATA", "APPDATA", "LOCALAPPDATA", "USERPROFILE")


def run(*args, home=None):
    # The per-user BuildConfiguration.xml folders point into the test's own folder (or nowhere), so
    # the machine's own files never count.
    env = {k: v for k, v in os.environ.items() if k not in USER_DIRS}
    if home is not None:
        env.update({k: str(home / k) for k in USER_DIRS})
    return subprocess.run([sys.executable, str(HERE / "install_ucc.py"), *args], capture_output=True, text=True, timeout=60, env=env)


EXISTING_INI = """[/Script/EngineSettings.GameMapsSettings]
GameDefaultMap=/Game/Main

[/Script/WindowsTargetPlatform.WindowsTargetSettings]
DefaultGraphicsRHI=DefaultGraphicsRHI_DX12
Compiler=Default

[/Script/Engine.RendererSettings]
r.Nanite=1
"""
USER_XML = """<?xml version="1.0" encoding="utf-8" ?>
<Configuration xmlns="https://www.unrealengine.com/BuildConfiguration">
  <WindowsPlatform>
    <Compiler>VisualStudio2022</Compiler>
  </WindowsPlatform>
</Configuration>
"""


class InstallUcc(unittest.TestCase):
    def setUp(self):
        self._temp = tempfile.TemporaryDirectory(prefix="ucc engine ")
        self.engine = Path(self._temp.name)
        self.originals = {}
        for name, text in FILES.items():
            path = self.engine / install_ucc.UBT / name
            path.parent.mkdir(parents=True, exist_ok=True)
            data = text.replace("\n", "\r\n").encode("utf-8")  # as the engine has them
            path.write_bytes(data)
            self.originals[name] = data

    def tearDown(self):
        self._temp.cleanup()

    def text(self, name):
        return (self.engine / install_ucc.UBT / name).read_bytes().decode("utf-8")

    def test_apply_check_uninstall(self):
        self.assertEqual(run("--engine", str(self.engine), "--check").returncode, 1)
        result = run("--engine", str(self.engine))
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertEqual(run("--engine", str(self.engine), "--check").returncode, 0)

        windows = self.text("Platform/Windows/UEBuildWindows.cs")
        self.assertTrue(windows.startswith("﻿"))  # the byte order mark is kept
        lines = windows.split("\r\n")
        self.assertIn("\t\tUcc, " + install_ucc.MARKER, lines)
        self.assertLess(lines.index("\t\tUcc, " + install_ucc.MARKER), lines.index("\t\tIntel,"))  # before IsMSVC's range
        self.assertEqual(lines[lines.index("\t\tpublic static bool IsClang(this WindowsCompiler Compiler)") + 2],
                         "\t\t\tif (Compiler == WindowsCompiler.Ucc) { return true; } " + install_ucc.MARKER)
        self.assertIn("\t\t\t\tcase WindowsCompiler.Ucc: " + install_ucc.MARKER, lines)
        self.assertNotIn("\n", windows.replace("\r\n", ""))  # line ends stay CRLF
        # A target's makefile keeps the package's version and the backend, so a change of either makes it again.
        at = next(i for i, l in enumerate(lines) if "UccPackage.BuildMetadata(ProjectFile)" in l)
        self.assertEqual(lines[at - 1].strip(), "base.GetExternalBuildMetadata(ProjectFile, Metadata);")

        sdk = self.text("Platform/Windows/MicrosoftPlatformSDK.cs").split("\r\n")
        at = next(i for i, l in enumerate(sdk) if "WindowsCompiler.Ucc" in l)
        self.assertIn("UccPackage.FindToolChainDirectory(Logger)", sdk[at])
        self.assertIn("else if (Compiler == WindowsCompiler.Intel)", sdk[at + 1])

        self.assertIn("UccPackage.CompilerFile(UccDir)", sdk[at])  # bin/ucc.exe, not bin/clang-cl.exe

        env = self.text("Platform/Windows/VCEnvironment.cs")
        self.assertEqual(env.count("WindowsCompiler.Ucc"), 2)
        self.assertIn("return UccPackage.CompilerFile(CompilerDir);", env)

        # Each compile records the package's version with clang's, so a new package recompiles.
        action = self.text("Platform/Windows/VCCompileAction.cs").split("\r\n")
        at = next(i for i, l in enumerate(action) if "UccPackage.CompileVersion(" in l)
        self.assertEqual(action[at - 1].strip(), "CompilerVersion = environment.CompilerVersion.ToString();")
        self.assertIn("if (CompilerType == WindowsCompiler.Ucc)", action[at])
        self.assertEqual(sum("UccPackage" in l for l in action), 1)  # not in the copy constructor

        # Live coding knows ucc.exe wherever it knows clang-cl.exe: the line after each one.
        reload = self.text("System/HotReload.cs").split("\r\n")
        clang = [i for i, l in enumerate(reload) if '"clang-cl.exe"' in l]
        self.assertEqual(len(clang), 3)
        for i in clang:
            self.assertIn("UccPackage.CompilerFileName", reload[i + 1])
            self.assertEqual(reload[i + 1].split("Action.")[0].strip(), reload[i].split("Action.")[0].strip())  # same || or && !
        # Its own intermediate folders: the environment, its folder name, and who picks it.
        target = self.text("Configuration/UEBuildTarget.cs").split("\r\n")
        self.assertLess(target.index("\t\tUcc, " + install_ucc.MARKER), target.index("\t}"))  # in the enum
        folder = next(i for i, l in enumerate(target) if "case UnrealIntermediateEnvironment.Ucc:" in l)
        self.assertIn('TargetFolderName += "Ucc"; break;', target[folder])
        self.assertIn("case UnrealIntermediateEnvironment.ProfilingCompile:", target[folder + 1])
        rules = self.text("Configuration/Rules/TargetRules.cs").split("\r\n")
        picks = next(i for i, l in enumerate(rules) if "IntermediateEnvironment = UnrealIntermediateEnvironment.Ucc;" in l)
        self.assertIn("WindowsCompiler.Ucc", rules[picks])
        self.assertEqual(rules[picks + 1].strip(), "if (bIWYU)")  # IWYU and non-unity still win
        descriptor = self.text("Configuration/Descriptors/TargetDescriptor.cs").split("\r\n")
        at = next(i for i, l in enumerate(descriptor) if "UccPackage.UsesUcc(this)" in l)
        self.assertEqual(descriptor[at + 1].strip(), "return UnrealIntermediateEnvironment.Default;")

        factory = self.text("Executors/ExecutorFactory.cs")
        self.assertEqual(factory.count("UccBuildExecutor.TryCreate(targetDescriptors, logger)"), 2)
        self.assertNotIn("TryCreate(logger)", factory)  # an older install's hook is replaced
        restricted = self.engine / install_ucc.RESTRICTED
        self.assertTrue((restricted / "UccPackage.cs").is_file() and (restricted / "UccBuildExecutor.cs").is_file())

        # Again: nothing doubles.
        self.assertEqual(run("--engine", str(self.engine)).returncode, 0)
        self.assertEqual(self.text("Executors/ExecutorFactory.cs").count("TryCreate("), 2)

        # Out again: every file as it was, less the old install's line.
        result = run("--engine", str(self.engine), "--uninstall")
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        for name, data in self.originals.items():
            expected = data if name != "Executors/ExecutorFactory.cs" else b"\r\n".join(
                line for line in data.split(b"\r\n") if b"ucc-build executor" not in line)
            self.assertEqual((self.engine / install_ucc.UBT / name).read_bytes(), expected, name)
        self.assertFalse((self.engine / "Engine/Restricted/UnrealCompiler").exists())

    def project(self, ini=None):
        project = self.engine / "MyGame"
        (project / "Config").mkdir(parents=True)
        (project / "MyGame.uproject").write_text("{}")
        if ini is not None:
            (project / "Config" / "DefaultEngine.ini").write_bytes(ini.replace("\n", "\r\n").encode("utf-8"))
        return project / "MyGame.uproject"

    def ini(self, uproject):
        return (uproject.parent / "Config" / "DefaultEngine.ini").read_bytes()

    def test_project_compiler_replaces_and_restores(self):
        """--project sets Compiler=Ucc in the project's ini, keeping every other line and the line
        it replaced (as a comment); --uninstall --project puts the file back as it was."""
        uproject = self.project(EXISTING_INI)
        before = self.ini(uproject)
        home = self.engine / "home"
        result = run("--engine", str(self.engine), "--project", str(uproject), home=home)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        text = self.ini(uproject).decode("utf-8")
        self.assertIn("; UnrealCompiler: was Compiler=Default\r\nCompiler=Ucc\r\n", text)
        self.assertIn("DefaultGraphicsRHI=DefaultGraphicsRHI_DX12", text)
        self.assertIn("r.Nanite=1", text)
        self.assertIn("compiler: Ucc, set in", result.stdout)
        self.assertEqual(run("--engine", str(self.engine), "--project", str(uproject), home=home).returncode, 0)
        self.assertEqual(self.ini(uproject).decode("utf-8").count("Compiler=Ucc"), 1)  # again: nothing doubles
        check = run("--engine", str(self.engine), "--check", "--project", str(uproject), home=home)
        self.assertEqual(check.returncode, 0, check.stdout)
        self.assertIn("compiler: Ucc, set in", check.stdout)
        self.assertIn("DefaultEngine.ini", check.stdout)
        self.assertEqual(run("--engine", str(self.engine), "--uninstall", "--project", str(uproject), home=home).returncode, 0)
        self.assertEqual(self.ini(uproject), before)

    def test_project_compiler_new_section(self):
        uproject = self.project()
        self.assertEqual(run("--engine", str(self.engine), "--project", str(uproject.parent), home=self.engine / "home").returncode, 0)
        self.assertEqual(self.ini(uproject).decode("utf-8").split("\r\n")[:2],
                         ["[/Script/WindowsTargetPlatform.WindowsTargetSettings]", "Compiler=Ucc"])
        self.assertEqual(run("--engine", str(self.engine), "--uninstall", "--project", str(uproject), home=self.engine / "home").returncode, 0)
        self.assertNotIn("Compiler", self.ini(uproject).decode("utf-8"))

    def test_without_project_no_config_changes(self):
        uproject = self.project(EXISTING_INI)
        before = self.ini(uproject)
        home = self.engine / "home"
        self.assertEqual(run("--engine", str(self.engine), home=home).returncode, 0)
        self.assertEqual(self.ini(uproject), before)
        self.assertFalse((self.engine / "Engine" / "Saved").exists())
        check = run("--engine", str(self.engine), "--check", "--project", str(uproject), home=home)
        self.assertIn("compiler: Default, set in", check.stdout)

    def test_check_names_an_overriding_file(self):
        """A BuildConfiguration.xml outranks the project's ini: -Check names it."""
        uproject = self.project(EXISTING_INI)
        home = self.engine / "home"
        self.assertEqual(run("--engine", str(self.engine), "--project", str(uproject), home=home).returncode, 0)
        user = home / "APPDATA" / "Unreal Engine" / "UnrealBuildTool" / "BuildConfiguration.xml"
        user.parent.mkdir(parents=True)
        user.write_text(USER_XML, encoding="utf-8")
        check = run("--engine", str(self.engine), "--check", "--project", str(uproject), home=home)
        self.assertIn("compiler: VisualStudio2022, set in", check.stdout)
        self.assertIn("APPDATA", check.stdout)

    def test_missing_anchor_changes_nothing(self):
        path = self.engine / install_ucc.UBT / "Platform/Windows/VCEnvironment.cs"
        path.write_bytes(path.read_bytes().replace(b"ClangCustom) && bAllowClangLinker", b"Renamed) && bAllowClangLinker"))
        before = {p: p.read_bytes() for p in self.engine.rglob("*.cs")}
        result = run("--engine", str(self.engine))
        self.assertEqual(result.returncode, 1)
        self.assertIn("the linker's path", result.stderr)
        self.assertEqual({p: p.read_bytes() for p in self.engine.rglob("*.cs")}, before)


if __name__ == "__main__":
    unittest.main()
