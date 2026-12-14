// UnrealCompiler: an executor for Unreal Build Tool that hands every action of a build to
// ucc-build, which compiles C++ files with our frontend (docs/packaging.md and
// docs/ubt-executor.md in https://github.com/EricLeeFriedman/UnrealCompiler).
//
// This file is not part of the engine. install-ucc-executor.ps1 copies it to
// Engine/Restricted/UnrealCompiler/Source/Programs/UnrealBuildTool/, a folder UnrealBuildTool's
// project compiles as its own, and adds a line to the start of ExecutorFactory.GetExecutor and
// PrecreateExecutor that returns this executor when TryCreate gives one.
//
// The compiler itself is not here: it is a package folder, UnrealCompiler, in a ThirdParty
// folder of the project or the engine. TryCreate looks for it each time UBT runs and uses it
// only when it is there and complete; otherwise UBT uses its own executor as if this file were
// not installed. Either way UBT's log says which, and why.
//
// Where it looks, first match wins:
//   UCC_ROOT                                   (an environment variable naming the package)
//   <project>/ThirdParty/UnrealCompiler
//   <project>/Source/ThirdParty/UnrealCompiler
//   <root>/ThirdParty/UnrealCompiler           (the folder that holds Engine/)
//   <root>/Engine/Source/ThirdParty/UnrealCompiler
//
// Environment: UCC_BUILD_DISABLE=1 turns it off for a build, UCC_FRONTEND=0 keeps the executor
// but runs every compile as UBT wrote it, UCC_BUILD_ARGS adds options to ucc-build's command line.

using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Threading.Tasks;
using EpicGames.Core;
using Microsoft.Extensions.Logging;
using UnrealBuildBase;

namespace UnrealBuildTool
{
	sealed class UccBuildExecutor : ActionExecutor
	{
		public const string ExecutorName = "ucc-build";

		/// <summary>The package format this executor understands (ucc-package.txt's "format").</summary>
		const int PackageFormat = 1;

		/// <summary>UBT asks twice per build (PrecreateExecutor, then GetExecutor); say it once.</summary>
		static bool Reported;

		readonly DirectoryReference Package;
		readonly DirectoryReference WorkDirectory;
		readonly bool UseFrontend;
		readonly string ExtraArguments;

		UccBuildExecutor(DirectoryReference package, DirectoryReference workDirectory, bool useFrontend, string extraArguments, ILogger logger) : base(logger)
		{
			Package = package;
			WorkDirectory = workDirectory;
			UseFrontend = useFrontend;
			ExtraArguments = extraArguments;
		}

		public override string Name => ExecutorName;

		FileReference Tool(string name) => FileReference.Combine(Package, "Win64", name);

		/// <summary>
		/// The executor, when an UnrealCompiler package is found and complete; otherwise null, and
		/// UBT picks one of its own as usual.
		/// </summary>
		public static ActionExecutor? TryCreate(IEnumerable<TargetDescriptor> targetDescriptors, ILogger logger)
		{
			DirectoryReference? project = targetDescriptors.Select(t => t.ProjectFile?.Directory).FirstOrDefault(d => d != null);
			DirectoryReference? package = FindPackage(project, out string why);
			if (package == null)
			{
				Report(logger, $"UnrealCompiler: not used, {why}");
				return null;
			}
			bool useFrontend = Environment.GetEnvironmentVariable("UCC_FRONTEND") != "0";
			DirectoryReference workDirectory = DirectoryReference.Combine(project ?? Unreal.EngineDirectory, "Intermediate", "UccBuild");
			Report(logger, $"UnrealCompiler: using {package} ({why}), " +
				(useFrontend ? "our frontend compiles C++ files and clang-cl the rest" : "every compile as UBT wrote it (UCC_FRONTEND=0)"));
			return new UccBuildExecutor(package, workDirectory, useFrontend, Environment.GetEnvironmentVariable("UCC_BUILD_ARGS") ?? "", logger);
		}

		static void Report(ILogger logger, string message)
		{
			if (!Reported)
			{
				Reported = true;
				logger.LogInformation("{Message}", message);
			}
		}

		/// <summary>
		/// The package to use, or null. `why` says which package and its version, or why there is none.
		/// </summary>
		static DirectoryReference? FindPackage(DirectoryReference? project, out string why)
		{
			if (Environment.GetEnvironmentVariable("UCC_BUILD_DISABLE") == "1")
			{
				why = "UCC_BUILD_DISABLE is 1";
				return null;
			}
			if (!OperatingSystem.IsWindows())
			{
				why = "the package is for Windows hosts only";
				return null;
			}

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
				// The first folder that exists decides: one that is there but broken is reported,
				// not skipped for another, so what a build uses is never a surprise.
				string? problem = CheckPackage(candidate, out string version);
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

		/// <summary>Null when `package` has everything the executor runs, else what is wrong.</summary>
		static string? CheckPackage(DirectoryReference package, out string version)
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
			if (!fields.TryGetValue("format", out string? format) || format != PackageFormat.ToString())
			{
				return $"ucc-package.txt has format {format ?? "(none)"}, this executor reads format {PackageFormat}; install the executor from the same package";
			}
			if (fields.TryGetValue("version", out string? named))
			{
				version = named;
			}
			foreach (string file in new[] { "ucc-build.exe", "ucc-shim.exe", "ucc.cfg" })
			{
				if (!FileReference.Exists(FileReference.Combine(package, "Win64", file)))
				{
					return $"Win64\\{file} is missing";
				}
			}
			return null;
		}

		public override async Task<bool> ExecuteActionsAsync(IEnumerable<LinkedAction> actionsToExecute, ILogger logger)
		{
			List<LinkedAction> actions = actionsToExecute.ToList();
			if (actions.Count == 0)
			{
				return true;
			}

			// The same file -WriteOutdatedActions writes, which is what ucc-build reads. The times
			// of each build are kept beside it, so the next one schedules by them.
			DirectoryReference.CreateDirectory(WorkDirectory);
			FileReference actionFile = FileReference.Combine(WorkDirectory, $"actions-{Environment.ProcessId}.json");
			FileReference historyFile = FileReference.Combine(WorkDirectory, "history.txt");
			ActionGraph.ExportJson(actions, actionFile);

			string frontend = UseFrontend ? $"--frontend \"{Tool("ucc-shim.exe")}\" " : "";
			ProcessStartInfo startInfo = new ProcessStartInfo(Tool("ucc-build.exe").FullName)
			{
				Arguments = $"run --history \"{historyFile}\" {frontend}{ExtraArguments} \"{actionFile}\"",
				UseShellExecute = false,
				RedirectStandardOutput = true,
				RedirectStandardError = true,
				CreateNoWindow = true,
			};
			// What the frontend keeps between compiles (predefined macros per set of flags) and its
			// log of who compiled each file, out of the package folder, which may be read-only.
			startInfo.Environment["UCC_CACHE_DIR"] = DirectoryReference.Combine(WorkDirectory, "cache").FullName;
			startInfo.Environment["UCC_FRONTEND_LOG"] = FileReference.Combine(WorkDirectory, "frontend.log").FullName;
			logger.LogInformation("Running {Executable} {Arguments}", startInfo.FileName, startInfo.Arguments);

			using Process process = new Process { StartInfo = startInfo };
			// Its output goes through UBT's log parser, so errors and warnings are reported as
			// they are for UBT's own executors.
			process.OutputDataReceived += (sender, line) => { if (line.Data != null) { WriteToolOutput(line.Data); } };
			process.ErrorDataReceived += (sender, line) => { if (line.Data != null) { WriteToolOutput(line.Data); } };
			// If UBT goes away, ucc-build goes too; its own compilers end with it.
			EventHandler stop = (sender, args) => { try { process.Kill(true); } catch (Exception) { } };
			process.Start();
			AppDomain.CurrentDomain.ProcessExit += stop;
			try
			{
				process.BeginOutputReadLine();
				process.BeginErrorReadLine();
				await process.WaitForExitAsync();
			}
			finally
			{
				AppDomain.CurrentDomain.ProcessExit -= stop;
				FlushToolOutput();
			}
			FileReference.Delete(actionFile);
			return process.ExitCode == 0;
		}

		public override TelemetryExecutorEvent? GetTelemetryEvent() => null;
	}
}
