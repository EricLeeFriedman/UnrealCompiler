// UnrealCompiler: finding the package folder (docs/packaging.md in
// https://github.com/EricLeeFriedman/UnrealCompiler). Used by the Ucc compiler (Compiler=Ucc,
// whose toolchain is the package's Win64/toolchain folder) and by UccBuildExecutor, which hands
// builds to ucc-build.
//
// This file is not part of the engine. install_ucc.py copies it to
// Engine/Restricted/UnrealCompiler/Source/Programs/UnrealBuildTool/, a folder UnrealBuildTool's
// project compiles as its own.
//
// Where it looks, first match wins:
//   UCC_ROOT                                   (an environment variable naming the package)
//   <project>/ThirdParty/UnrealCompiler
//   <project>/Source/ThirdParty/UnrealCompiler
//   <root>/ThirdParty/UnrealCompiler           (the folder that holds Engine/)
//   <root>/Engine/Source/ThirdParty/UnrealCompiler
// The first folder that exists decides: one that is there but incomplete is reported, not
// skipped for the next, so what a build uses is never a surprise.

using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using EpicGames.Core;
using Microsoft.Extensions.Logging;
using UnrealBuildBase;

namespace UnrealBuildTool
{
	static class UccPackage
	{
		/// <summary>The package format this engine change reads (ucc-package.txt's "format").</summary>
		public const int Format = 5;

		/// <summary>
		/// The package to use, or null. `why` names the package and its version, or says why there is none.
		/// `project` is the project being built when the caller knows it; otherwise it comes from
		/// UBT's command line (-Project=, or a .uproject argument).
		/// </summary>
		public static DirectoryReference? Find(DirectoryReference? project, out string why)
		{
			if (!OperatingSystem.IsWindows())
			{
				why = "the package is for Windows hosts only";
				return null;
			}
			project ??= ProjectFromCommandLine();

			List<DirectoryReference> candidates = new List<DirectoryReference>();
			string? named = Environment.GetEnvironmentVariable("UCC_ROOT");
			if (!String.IsNullOrEmpty(named))
			{
				candidates.Add(new DirectoryReference(named));
			}
			else
			{
				if (project != null)
				{
					candidates.Add(DirectoryReference.Combine(project, "ThirdParty", "UnrealCompiler"));
					candidates.Add(DirectoryReference.Combine(project, "Source", "ThirdParty", "UnrealCompiler"));
				}
				candidates.Add(DirectoryReference.Combine(Unreal.RootDirectory, "ThirdParty", "UnrealCompiler"));
				candidates.Add(DirectoryReference.Combine(Unreal.EngineDirectory, "Source", "ThirdParty", "UnrealCompiler"));
			}

			foreach (DirectoryReference candidate in candidates.Distinct())
			{
				if (!DirectoryReference.Exists(candidate))
				{
					continue;
				}
				string? problem = Check(candidate, out string version);
				if (problem != null)
				{
					why = $"{candidate} is not a complete package: {problem}";
					return null;
				}
				why = $"version {version}";
				return candidate;
			}
			why = String.IsNullOrEmpty(named)
				? "no package found in " + String.Join(", ", candidates.Distinct())
				: $"UCC_ROOT names {named}, which does not exist";
			return null;
		}

		/// <summary>The Compiler=Ucc toolchain: a folder laid out as an LLVM install.</summary>
		public static DirectoryReference ToolChainDirectory(DirectoryReference package) => DirectoryReference.Combine(package, "Win64", "toolchain");

		/// <summary>
		/// Our frontend's file name. UBT runs it as the compiler; it compiles what it can and hands the
		/// rest to LLVM's clang-cl in the toolchain's llvm/bin. Live coding knows it by this name too.
		/// </summary>
		public const string CompilerFileName = "ucc.exe";

		/// <summary>The compiler UBT runs for Compiler=Ucc: bin/ucc.exe in the toolchain folder.</summary>
		public static FileReference CompilerFile(DirectoryReference toolChain) => FileReference.Combine(toolChain, "bin", CompilerFileName);

		static readonly ConcurrentDictionary<DirectoryReference, string> PackageVersions = new ConcurrentDictionary<DirectoryReference, string>();

		/// <summary>
		/// The compiler version UBT records for each Compiler=Ucc compile (VCCompileAction.CompilerVersion,
		/// part of the action's CommandVersion): `clangVersion`, the version ucc.exe's file reports, which is
		/// clang's whatever the package, then the version of the package `compiler` (its bin/ucc.exe) is in.
		/// UBT recompiles an object whose recorded version differs, so moving to another package recompiles
		/// what the old one compiled, as moving to another MSVC does. So does choosing another backend
		/// (`backend` in the package's ucc.cfg, or UCC_BACKEND and UCC_BACKEND_OPT for one build).
		/// </summary>
		public static string CompileVersion(string clangVersion, FileReference compiler)
		{
			// <package>/Win64/toolchain/bin/ucc.exe
			DirectoryReference? package = compiler.Directory.ParentDirectory?.ParentDirectory?.ParentDirectory;
			if (package == null)
			{
				return clangVersion;
			}
			string version = PackageVersions.GetOrAdd(package, folder => { Check(folder, out string named); return named; });
			string backend = Backends.GetOrAdd(compiler.Directory, ReadBackend);
			return $"{clangVersion} ucc {version}{backend}";
		}

		/// <summary>
		/// What decides the version above, for the text a target's makefile keeps (GetExternalBuildMetadata):
		/// UBT makes the makefile again when the text differs, and only then does it look at the versions of
		/// the compiles. Nothing without a package, so the makefiles of other compilers stay as they are.
		/// </summary>
		public static string BuildMetadata(FileReference? projectFile)
		{
			DirectoryReference? package = Find(projectFile?.Directory, out string _);
			return package == null ? "" : "UCC:" + CompileVersion("", CompilerFile(ToolChainDirectory(package))) + "\n";
		}

		static readonly ConcurrentDictionary<DirectoryReference, string> Backends = new ConcurrentDictionary<DirectoryReference, string>();

		/// <summary>
		/// Who makes the objects, as ucc.exe in `folder` decides it (src/server/cc_compile.h), or nothing
		/// where that is LLVM: " backend auto".
		/// </summary>
		static string ReadBackend(DirectoryReference folder)
		{
			string? backend = Environment.GetEnvironmentVariable("UCC_BACKEND");
			FileReference config = FileReference.Combine(folder, "ucc.cfg");
			if (String.IsNullOrEmpty(backend) && FileReference.Exists(config))
			{
				backend = FileReference.ReadAllLines(config).Select(line => line.Split('=', 2)).LastOrDefault(pair => pair.Length == 2 && pair[0].Trim() == "backend")?[1].Trim();
			}
			if (String.IsNullOrEmpty(backend) || backend == "llvm" || backend == "0")
			{
				return "";
			}
			string? optimizer = Environment.GetEnvironmentVariable("UCC_BACKEND_OPT");
			return String.IsNullOrEmpty(optimizer) ? $" backend {backend}" : $" backend {backend} {optimizer}";
		}

		/// <summary>
		/// Whether `target` builds with Compiler=Ucc, decided the way WindowsTargetRules.Compiler is
		/// set: the command line, else BuildConfiguration.xml, else the project's Engine ini. The
		/// target descriptor needs this before the target's rules exist, to find the target's
		/// intermediate folder (Ucc builds have their own, such as UnrealEditorUcc) and its makefile in it.
		/// </summary>
		public static bool UsesUcc(TargetDescriptor target)
		{
			if (target.Platform != UnrealTargetPlatform.Win64)
			{
				return false;
			}
			string? named = target.AdditionalArguments.GetStringOrDefault("-Compiler=", null);
			if (named != null)
			{
				return IsUcc(named);
			}
			if (target.AdditionalArguments.HasOption("-2022") || target.AdditionalArguments.HasOption("-2026"))
			{
				return false;
			}
			try
			{
				if (XmlConfig.TryGetValue(typeof(WindowsTargetRules), nameof(WindowsTargetRules.Compiler), out object? fromXml))
				{
					return IsUcc(fromXml.ToString() ?? "");
				}
			}
			catch (NullReferenceException)
			{
				// BuildConfiguration.xml not read yet: the ini decides.
			}
			ConfigHierarchy ini = ConfigCache.ReadHierarchy(ConfigHierarchyType.Engine, target.ProjectFile?.Directory, UnrealTargetPlatform.Win64);
			return ini.TryGetValue("/Script/WindowsTargetPlatform.WindowsTargetSettings", "Compiler", out string? fromIni) && IsUcc(fromIni);
		}

		static bool IsUcc(string compiler) => compiler.Trim().Equals(nameof(WindowsCompiler.Ucc), StringComparison.OrdinalIgnoreCase);

		/// <summary>The files a package must have; paths below the package folder.</summary>
		public static readonly string[] RequiredFiles =
		{
			"Win64/ucc-build.exe",
			"Win64/toolchain/bin/ucc.exe", // CompilerFileName
			"Win64/toolchain/bin/ucc.cfg",
			"Win64/toolchain/bin/lld-link.exe",
			"Win64/toolchain/llvm/bin/clang-cl.exe",
		};

		/// <summary>Null when `package` is complete, else what is wrong.</summary>
		static string? Check(DirectoryReference package, out string version)
		{
			version = "unknown";
			FileReference manifest = FileReference.Combine(package, "ucc-package.txt");
			if (!FileReference.Exists(manifest))
			{
				return "no ucc-package.txt";
			}
			Dictionary<string, string> fields = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);
			foreach (string line in FileReference.ReadAllLines(manifest))
			{
				int equals = line.IndexOf('=');
				if (equals > 0 && !line.TrimStart().StartsWith('#'))
				{
					fields[line.Substring(0, equals).Trim()] = line.Substring(equals + 1).Trim();
				}
			}
			if (!fields.TryGetValue("format", out string? format) || format != Format.ToString())
			{
				return $"ucc-package.txt has format {format ?? "(none)"}, this engine reads format {Format}; install the engine change from the same package (Engine/install-ucc.ps1)";
			}
			if (fields.TryGetValue("version", out string? named))
			{
				version = named;
			}
			foreach (string file in RequiredFiles)
			{
				if (!FileReference.Exists(FileReference.Combine(package, file)))
				{
					return $"{file} is missing";
				}
			}
			return null;
		}

		/// <summary>The project named on UBT's command line, if any.</summary>
		static DirectoryReference? ProjectFromCommandLine()
		{
			foreach (string arg in Environment.GetCommandLineArgs())
			{
				string path = arg.StartsWith("-Project=", StringComparison.OrdinalIgnoreCase) ? arg.Substring("-Project=".Length).Trim('"') : arg;
				if (path.EndsWith(".uproject", StringComparison.OrdinalIgnoreCase))
				{
					return new FileReference(Path.GetFullPath(path)).Directory;
				}
			}
			return null;
		}

		/// <summary>
		/// For MicrosoftPlatformSDK.FindToolChainInstallations: the Compiler=Ucc toolchain folder,
		/// or null (and a warning saying why) when there is no usable package.
		/// </summary>
		public static DirectoryReference? FindToolChainDirectory(ILogger logger)
		{
			DirectoryReference? package = Find(null, out string why);
			if (package == null)
			{
				logger.LogWarning("Compiler=Ucc: {Why}", why);
				return null;
			}
			logger.LogInformation("Compiler=Ucc: using {Package} ({Why})", package, why);
			return ToolChainDirectory(package);
		}
	}
}
