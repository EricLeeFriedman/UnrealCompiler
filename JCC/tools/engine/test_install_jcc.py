#!/usr/bin/env python3
"""Tests install_jcc.py on a stand-in UBT made of the lines its edits anchor to, as they read in
UE 5.8.4. A real engine check: python install_jcc.py --engine <engine> --check.

    python -m unittest discover -s tools/engine -p "test_*.py"
"""

import contextlib
import io
import os
import stat
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import install_jcc  # noqa: E402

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
		{ ActionExecutor? jccBuild = JccBuildExecutor.TryCreate(logger); if (jccBuild != null) { return jccBuild; } } // UnrealCompiler: ucc-build executor
		return null;
	}
	public ActionExecutor? PrecreateExecutor(BuildConfiguration buildConfiguration, IEnumerable<TargetDescriptor> targetDescriptors, ILogger logger)
	{
		return null;
	}
}
""",
}


EDITOR_SETTINGS = """UENUM()
enum class ECompilerVersion : uint8
{
	Default = 0,
	VisualStudio2022 = 4 UMETA(DisplayName = "Visual Studio 2022"),
	Intel = 7 UMETA(DisplayName = "Intel oneAPI"),
};

UENUM()
enum class EDefaultGraphicsRHI : uint8
{
	DefaultGraphicsRHI_Default = 0 UMETA(DisplayName = "Default"),
};
"""


USER_DIRS = ("PROGRAMDATA", "APPDATA", "LOCALAPPDATA", "USERPROFILE")


def run(*args, home=None):
    # The per-user BuildConfiguration.xml folders point into the test's own folder (or nowhere), so
    # the machine's own files never count.
    env = {k: v for k, v in os.environ.items() if k not in USER_DIRS}
    if home is not None:
        env.update({k: str(home / k) for k in USER_DIRS})
    return subprocess.run([sys.executable, str(HERE / "install_jcc.py"), *args], capture_output=True, text=True, timeout=60, env=env)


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


class InstallJcc(unittest.TestCase):
    def setUp(self):
        self._temp = tempfile.TemporaryDirectory(prefix="jcc engine ")
        self.engine = Path(self._temp.name)
        self.originals = {}
        for name, text in FILES.items():
            path = self.engine / install_jcc.UBT / name
            path.parent.mkdir(parents=True, exist_ok=True)
            data = text.replace("\n", "\r\n").encode("utf-8")  # as the engine has them
            path.write_bytes(data)
            self.originals[name] = data
        self.settings = self.engine / install_jcc.EDITOR_SETTINGS
        self.settings.parent.mkdir(parents=True)
        self.settings.write_bytes(EDITOR_SETTINGS.replace("\n", "\r\n").encode("utf-8"))

    def tearDown(self):
        self._temp.cleanup()

    def text(self, name):
        return (self.engine / install_jcc.UBT / name).read_bytes().decode("utf-8")

    def test_apply_check_uninstall(self):
        self.assertEqual(run("--engine", str(self.engine), "--check").returncode, 1)
        result = run("--engine", str(self.engine))
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertEqual(run("--engine", str(self.engine), "--check").returncode, 0)

        windows = self.text("Platform/Windows/UEBuildWindows.cs")
        self.assertTrue(windows.startswith("﻿"))  # the byte order mark is kept
        lines = windows.split("\r\n")
        self.assertIn("\t\tJcc, " + install_jcc.MARKER, lines)
        self.assertLess(lines.index("\t\tJcc, " + install_jcc.MARKER), lines.index("\t\tIntel,"))  # before IsMSVC's range
        self.assertEqual(lines[lines.index("\t\tpublic static bool IsClang(this WindowsCompiler Compiler)") + 2],
                         "\t\t\tif (Compiler == WindowsCompiler.Jcc) { return true; } " + install_jcc.MARKER)
        self.assertIn("\t\t\t\tcase WindowsCompiler.Jcc: " + install_jcc.MARKER, lines)
        self.assertNotIn("\n", windows.replace("\r\n", ""))  # line ends stay CRLF
        # A target's makefile keeps the package's version and the backend, so a change of either makes it again.
        at = next(i for i, l in enumerate(lines) if "JccPackage.BuildMetadata(ProjectFile)" in l)
        self.assertEqual(lines[at - 1].strip(), "base.GetExternalBuildMetadata(ProjectFile, Metadata);")

        sdk = self.text("Platform/Windows/MicrosoftPlatformSDK.cs").split("\r\n")
        at = next(i for i, l in enumerate(sdk) if "WindowsCompiler.Jcc" in l)
        self.assertIn("JccPackage.FindToolChainDirectory(Logger)", sdk[at])
        self.assertIn("else if (Compiler == WindowsCompiler.Intel)", sdk[at + 1])

        self.assertIn("JccPackage.CompilerFile(JccDir)", sdk[at])  # bin/jcc.exe, not bin/clang-cl.exe

        env = self.text("Platform/Windows/VCEnvironment.cs")
        self.assertEqual(env.count("WindowsCompiler.Jcc"), 2)
        self.assertIn("return JccPackage.CompilerFile(CompilerDir);", env)

        # Each compile records the package's version with clang's, so a new package recompiles.
        action = self.text("Platform/Windows/VCCompileAction.cs").split("\r\n")
        at = next(i for i, l in enumerate(action) if "JccPackage.CompileVersion(" in l)
        self.assertEqual(action[at - 1].strip(), "CompilerVersion = environment.CompilerVersion.ToString();")
        self.assertIn("if (CompilerType == WindowsCompiler.Jcc)", action[at])
        self.assertEqual(sum("JccPackage" in l for l in action), 1)  # not in the copy constructor

        # Live coding knows jcc.exe wherever it knows clang-cl.exe: the line after each one.
        reload = self.text("System/HotReload.cs").split("\r\n")
        clang = [i for i, l in enumerate(reload) if '"clang-cl.exe"' in l]
        self.assertEqual(len(clang), 3)
        for i in clang:
            self.assertIn("JccPackage.CompilerFileName", reload[i + 1])
            self.assertEqual(reload[i + 1].split("Action.")[0].strip(), reload[i].split("Action.")[0].strip())  # same || or && !
        # Its own intermediate folders: the environment, its folder name, and who picks it.
        target = self.text("Configuration/UEBuildTarget.cs").split("\r\n")
        self.assertLess(target.index("\t\tJcc, " + install_jcc.MARKER), target.index("\t}"))  # in the enum
        folder = next(i for i, l in enumerate(target) if "case UnrealIntermediateEnvironment.Jcc:" in l)
        self.assertIn('TargetFolderName += "Jcc"; break;', target[folder])
        self.assertIn("case UnrealIntermediateEnvironment.ProfilingCompile:", target[folder + 1])
        rules = self.text("Configuration/Rules/TargetRules.cs").split("\r\n")
        picks = next(i for i, l in enumerate(rules) if "IntermediateEnvironment = UnrealIntermediateEnvironment.Jcc;" in l)
        self.assertIn("WindowsCompiler.Jcc", rules[picks])
        self.assertEqual(rules[picks + 1].strip(), "if (bIWYU)")  # IWYU and non-unity still win
        descriptor = self.text("Configuration/Descriptors/TargetDescriptor.cs").split("\r\n")
        at = next(i for i, l in enumerate(descriptor) if "JccPackage.UsesJcc(this)" in l)
        self.assertEqual(descriptor[at + 1].strip(), "return UnrealIntermediateEnvironment.Default;")

        factory = self.text("Executors/ExecutorFactory.cs")
        self.assertEqual(factory.count("JccBuildExecutor.TryCreate(targetDescriptors, logger)"), 2)
        self.assertNotIn("TryCreate(logger)", factory)  # an older install's hook is replaced
        restricted = self.engine / install_jcc.RESTRICTED
        self.assertTrue((restricted / "JccPackage.cs").is_file() and (restricted / "JccBuildExecutor.cs").is_file())

        # Again: nothing doubles.
        self.assertEqual(run("--engine", str(self.engine)).returncode, 0)
        self.assertEqual(self.text("Executors/ExecutorFactory.cs").count("TryCreate("), 2)

        # Out again: every file as it was, less the old install's line.
        result = run("--engine", str(self.engine), "--uninstall")
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        for name, data in self.originals.items():
            expected = data if name != "Executors/ExecutorFactory.cs" else b"\r\n".join(
                line for line in data.split(b"\r\n") if b"ucc-build executor" not in line)
            self.assertEqual((self.engine / install_jcc.UBT / name).read_bytes(), expected, name)
        self.assertFalse((self.engine / "Engine/Restricted/JCC").exists())

    def test_the_editor_knows_the_compiler(self):
        """The editor's own list of compilers gets Jcc, once, and --check says when it is not there. One that
        someone added by hand is enough, and stays."""
        before = self.settings.read_bytes()
        self.assertEqual(run("--engine", str(self.engine)).returncode, 0)
        lines = self.settings.read_bytes().decode("utf-8").split("\r\n")
        ours = [i for i, l in enumerate(lines) if "Jcc" in l]
        self.assertEqual([lines[i] for i in ours], ["\tJcc = 200 UMETA(DisplayName = \"JCC\"), " + install_jcc.MARKER])
        self.assertEqual(lines[ours[0] - 1], "\tDefault = 0,")
        self.settings.write_bytes(before)
        check = run("--engine", str(self.engine), "--check")
        self.assertEqual(check.returncode, 1)
        self.assertIn("WindowsTargetSettings.h (the editor knows the project's compiler setting): not applied", check.stdout)
        by_hand = before.replace(b"\tIntel = 7", b"\tJcc = 9 UMETA(DisplayName = \"JCC (jcc)\"),\r\n\tIntel = 7")
        self.settings.write_bytes(by_hand)
        self.assertEqual(run("--engine", str(self.engine), "--check").returncode, 0)
        for argument in ([], ["--uninstall"]):
            self.assertEqual(run("--engine", str(self.engine), *argument).returncode, 0)
            self.assertEqual(self.settings.read_bytes(), by_hand)
        self.settings.write_bytes(before)
        for argument in ([], ["--uninstall"]):
            self.assertEqual(run("--engine", str(self.engine), *argument).returncode, 0)
        self.assertEqual(self.settings.read_bytes(), before)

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
        """--project sets Compiler=Jcc in the project's ini, keeping every other line and the line
        it replaced (as a comment); --uninstall --project puts the file back as it was."""
        uproject = self.project(EXISTING_INI)
        before = self.ini(uproject)
        home = self.engine / "home"
        result = run("--engine", str(self.engine), "--project", str(uproject), home=home)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        text = self.ini(uproject).decode("utf-8")
        self.assertIn("; JCC: was Compiler=Default\r\nCompiler=Jcc\r\n", text)
        self.assertIn("DefaultGraphicsRHI=DefaultGraphicsRHI_DX12", text)
        self.assertIn("r.Nanite=1", text)
        self.assertIn("compiler: Jcc, set in", result.stdout)
        self.assertEqual(run("--engine", str(self.engine), "--project", str(uproject), home=home).returncode, 0)
        self.assertEqual(self.ini(uproject).decode("utf-8").count("Compiler=Jcc"), 1)  # again: nothing doubles
        check = run("--engine", str(self.engine), "--check", "--project", str(uproject), home=home)
        self.assertEqual(check.returncode, 0, check.stdout)
        self.assertIn("compiler: Jcc, set in", check.stdout)
        self.assertIn("DefaultEngine.ini", check.stdout)
        self.assertEqual(run("--engine", str(self.engine), "--uninstall", "--project", str(uproject), home=home).returncode, 0)
        self.assertEqual(self.ini(uproject), before)

    def test_an_install_from_before_the_rename_is_replaced(self):
        """The old installer (tools/package/old-names), then ours: only our lines and files are left, and the
        project's Compiler=Ucc is Compiler=Jcc. Uninstalling puts back the compiler it had before both."""
        old = HERE.parent / "package" / "old-names" / "install_ucc.py"
        uproject = self.project(EXISTING_INI)
        before = self.ini(uproject)
        home = self.engine / "home"
        subprocess.run([sys.executable, str(old), "--engine", str(self.engine), "--project", str(uproject)], check=True, capture_output=True, timeout=60)
        self.assertIn(b"Compiler=Ucc", self.ini(uproject))
        self.assertTrue((self.engine / "Engine/Restricted/UnrealCompiler").exists())
        self.assertIn("compiler: Ucc", run("--engine", str(self.engine), "--check", "--project", str(uproject), home=home).stdout)

        result = run("--engine", str(self.engine), "--project", str(uproject), home=home)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertEqual(run("--engine", str(self.engine), "--check", home=home).returncode, 0)
        for name in FILES:
            self.assertNotIn("Ucc", self.text(name), name)
        self.assertFalse((self.engine / "Engine/Restricted/UnrealCompiler").exists())
        self.assertIn(b"; JCC: was Compiler=Default\r\nCompiler=Jcc\r\n", self.ini(uproject))
        self.assertNotIn(b"Ucc", self.ini(uproject))
        self.assertEqual(run("--engine", str(self.engine), "--uninstall", "--project", str(uproject), home=home).returncode, 0)
        self.assertEqual(self.ini(uproject), before)

    def test_read_only_files_are_removed(self):
        """Perforce leaves files read-only, and Windows does not delete those: the old install's files
        still go, and so do ours on --uninstall."""
        old = HERE.parent / "package" / "old-names" / "install_ucc.py"
        subprocess.run([sys.executable, str(old), "--engine", str(self.engine)], check=True, capture_output=True, timeout=60)
        for folder, names, argument in ((install_jcc.OLD_RESTRICTED, install_jcc.OLD_SOURCES, []),
                                        (install_jcc.RESTRICTED, install_jcc.SOURCES, ["--uninstall"])):
            for name in names:
                (self.engine / folder / name).chmod(stat.S_IREAD)
            result = run("--engine", str(self.engine), *argument)
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
            self.assertFalse((self.engine / "Engine/Restricted" / folder.parts[2]).exists(), folder)

    def test_only_the_old_installs_files_are_removed(self):
        """A file that no installer put in the old folder stays. --check names an old file that is back,
        as a sync brings it, and installing again removes it."""
        folder = self.engine / install_jcc.OLD_RESTRICTED
        folder.mkdir(parents=True)
        (folder / "UccPackage.cs").write_text("old")
        (folder / "Theirs.cs").write_text("theirs")
        self.assertEqual(run("--engine", str(self.engine)).returncode, 0)
        self.assertEqual([p.name for p in folder.iterdir()], ["Theirs.cs"])
        self.assertEqual(run("--engine", str(self.engine), "--check").returncode, 0)
        (folder / "UccPackage.cs").write_text("old")
        check = run("--engine", str(self.engine), "--check")
        self.assertEqual(check.returncode, 1)
        self.assertIn("UccPackage.cs: left from before the rename", check.stdout)
        self.assertEqual(run("--engine", str(self.engine)).returncode, 0)
        self.assertFalse((folder / "UccPackage.cs").exists())

    def test_a_file_that_cannot_be_deleted_is_an_error(self):
        """Not a silent success: UBT would fail to compile with the file still there."""
        with mock.patch.object(Path, "unlink", side_effect=PermissionError(13, "in use", "UccPackage.cs")), \
                mock.patch.object(sys, "argv", ["install_jcc.py", "--engine", str(self.engine)]), \
                contextlib.redirect_stderr(io.StringIO()) as errors:
            folder = self.engine / install_jcc.OLD_RESTRICTED
            folder.mkdir(parents=True)
            (folder / "UccPackage.cs").write_text("old")
            self.assertEqual(install_jcc.main(), 1)
        self.assertIn("UccPackage.cs", errors.getvalue())
        self.assertIn("not finished", errors.getvalue())

    def test_project_compiler_new_section(self):
        uproject = self.project()
        self.assertEqual(run("--engine", str(self.engine), "--project", str(uproject.parent), home=self.engine / "home").returncode, 0)
        self.assertEqual(self.ini(uproject).decode("utf-8").split("\r\n")[:2],
                         ["[/Script/WindowsTargetPlatform.WindowsTargetSettings]", "Compiler=Jcc"])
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
        path = self.engine / install_jcc.UBT / "Platform/Windows/VCEnvironment.cs"
        path.write_bytes(path.read_bytes().replace(b"ClangCustom) && bAllowClangLinker", b"Renamed) && bAllowClangLinker"))
        before = {p: p.read_bytes() for p in self.engine.rglob("*.cs")}
        result = run("--engine", str(self.engine))
        self.assertEqual(result.returncode, 1)
        self.assertIn("the linker's path", result.stderr)
        self.assertEqual({p: p.read_bytes() for p in self.engine.rglob("*.cs")}, before)


if __name__ == "__main__":
    unittest.main()
