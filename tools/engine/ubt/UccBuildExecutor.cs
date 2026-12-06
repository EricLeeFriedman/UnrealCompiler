// UnrealCompiler: an executor for Unreal Build Tool that hands every action of a build to
// ucc-build (docs/ubt-executor.md in https://github.com/EricLeeFriedman/UnrealCompiler).
//
// This file is not part of the engine. tools/engine/install-ucc-executor.ps1 copies it to
// Engine/Restricted/UnrealCompiler/Source/Programs/UnrealBuildTool/, a folder UnrealBuildTool's
// project compiles as its own, and adds a check to the start of ExecutorFactory.GetExecutor and
// PrecreateExecutor that returns this executor when TryCreate gives one.
//
// It is used when ucc-build.exe exists, at UCC_BUILD_EXE or else at
// Engine/Binaries/Win64/UnrealCompiler/ucc-build.exe, and UCC_BUILD_DISABLE is not 1.
// UCC_BUILD_ARGS adds options to ucc-build's command line, such as "--server <ucc-server.exe>".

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

		readonly string Executable;
		readonly string ExtraArguments;

		UccBuildExecutor(string executable, string extraArguments, ILogger logger) : base(logger)
		{
			Executable = executable;
			ExtraArguments = extraArguments;
		}

		public override string Name => ExecutorName;

		/// <summary>
		/// The executor, when ucc-build is installed and not turned off; otherwise null, and UBT
		/// picks one of its own as usual.
		/// </summary>
		public static ActionExecutor? TryCreate(ILogger logger)
		{
			if (Environment.GetEnvironmentVariable("UCC_BUILD_DISABLE") == "1")
			{
				return null;
			}
			string? executable = Environment.GetEnvironmentVariable("UCC_BUILD_EXE");
			if (String.IsNullOrEmpty(executable))
			{
				executable = Path.Combine(Unreal.EngineDirectory.FullName, "Binaries", "Win64", "UnrealCompiler", "ucc-build.exe");
			}
			if (!File.Exists(executable))
			{
				return null;
			}
			return new UccBuildExecutor(executable, Environment.GetEnvironmentVariable("UCC_BUILD_ARGS") ?? "", logger);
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
			DirectoryReference directory = DirectoryReference.Combine(Unreal.EngineDirectory, "Intermediate", "UccBuild");
			FileReference actionFile = FileReference.Combine(directory, $"actions-{Environment.ProcessId}.json");
			FileReference historyFile = FileReference.Combine(directory, "history.txt");
			ActionGraph.ExportJson(actions, actionFile);

			ProcessStartInfo startInfo = new ProcessStartInfo(Executable)
			{
				Arguments = $"run --history \"{historyFile}\" {ExtraArguments} \"{actionFile}\"",
				UseShellExecute = false,
				RedirectStandardOutput = true,
				RedirectStandardError = true,
				CreateNoWindow = true,
			};
			logger.LogInformation("Running {Executable} {Arguments}", Executable, startInfo.Arguments);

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
