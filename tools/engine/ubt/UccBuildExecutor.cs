// UnrealCompiler: an executor for Unreal Build Tool that hands every action of a build to
// ucc-build (docs/packaging.md and docs/build-scheduler.md in
// https://github.com/EricLeeFriedman/UnrealCompiler).
//
// This file is not part of the engine. install_ucc.py copies it to
// Engine/Restricted/UnrealCompiler/Source/Programs/UnrealBuildTool/, a folder UnrealBuildTool's
// project compiles as its own, and adds a line to the start of ExecutorFactory.GetExecutor and
// PrecreateExecutor that returns this executor when TryCreate gives one.
//
// ucc-build schedules the build and runs every action as UBT wrote it: the compiler is chosen by
// UBT's Compiler setting (Compiler=Ucc for ours). TryCreate looks for the package
// (UccPackage.Find) each time UBT runs and uses it only when it is there and complete; otherwise
// UBT uses its own executor as if this file were not installed. Either way UBT's log says which,
// and why.
//
// Environment: UCC_BUILD_DISABLE=1 turns it off for a build, UCC_BUILD_ARGS adds options to
// ucc-build's command line.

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

		/// <summary>UBT asks twice per build (PrecreateExecutor, then GetExecutor); say it once.</summary>
		static bool Reported;

		readonly DirectoryReference Package;
		readonly DirectoryReference WorkDirectory;
		readonly string ExtraArguments;

		UccBuildExecutor(DirectoryReference package, DirectoryReference workDirectory, string extraArguments, ILogger logger) : base(logger)
		{
			Package = package;
			WorkDirectory = workDirectory;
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
			if (Environment.GetEnvironmentVariable("UCC_BUILD_DISABLE") == "1")
			{
				Report(logger, "UnrealCompiler executor: not used, UCC_BUILD_DISABLE is 1");
				return null;
			}
			DirectoryReference? project = targetDescriptors.Select(t => t.ProjectFile?.Directory).FirstOrDefault(d => d != null);
			DirectoryReference? package = UccPackage.Find(project, out string why);
			if (package == null)
			{
				Report(logger, $"UnrealCompiler executor: not used, {why}");
				return null;
			}
			DirectoryReference workDirectory = DirectoryReference.Combine(project ?? Unreal.EngineDirectory, "Intermediate", "UccBuild");
			Report(logger, $"UnrealCompiler executor: using {package} ({why})");
			return new UccBuildExecutor(package, workDirectory, Environment.GetEnvironmentVariable("UCC_BUILD_ARGS") ?? "", logger);
		}

		static void Report(ILogger logger, string message)
		{
			if (!Reported)
			{
				Reported = true;
				logger.LogInformation("{Message}", message);
			}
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

			ProcessStartInfo startInfo = new ProcessStartInfo(Tool("ucc-build.exe").FullName)
			{
				Arguments = $"run --history \"{historyFile}\" {ExtraArguments} \"{actionFile}\"",
				UseShellExecute = false,
				RedirectStandardOutput = true,
				RedirectStandardError = true,
				CreateNoWindow = true,
			};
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
