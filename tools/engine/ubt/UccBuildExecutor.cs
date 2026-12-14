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
// When the build would be distributed through Horde (UBA remote execution: a Horde server is
// configured and enabled, and nothing turns UBA or its remote agents off), ucc-build runs as an
// Unreal Build Accelerator host (--uba --uba-horde): it schedules the build as always, and Horde
// agents take compiles this machine has no slot for. That needs UbaCoordinatorHorde.dll beside
// the engine's UbaHost.dll; without it, the executor steps aside and UBT's own UBA executor runs
// the build, Compiler=Ucc compiles included (docs/distributed-builds.md).
//
// Environment: UCC_BUILD_DISABLE=1 turns it off for a build, UCC_BUILD_ARGS adds options to
// ucc-build's command line, UCC_BUILD_LOCAL=1 builds on this machine only even when Horde would
// distribute the build.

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
			string? horde = Environment.GetEnvironmentVariable("UCC_BUILD_LOCAL") == "1" ? null : HordeDistribution(targetDescriptors, logger);
			string distribution = "";
			if (horde != null)
			{
				DirectoryReference uba = DirectoryReference.Combine(Unreal.EngineDirectory, "Binaries", "Win64", "UnrealBuildAccelerator", "x64");
				FileReference coordinator = FileReference.Combine(uba, "UbaCoordinatorHorde.dll");
				if (!FileReference.Exists(FileReference.Combine(uba, "UbaHost.dll")) || !FileReference.Exists(coordinator))
				{
					Report(logger, $"UnrealCompiler executor: not used, Unreal Build Accelerator distributes this build through Horde ({horde}) and ucc-build needs {coordinator} to do it (Engine\\Build\\BatchFiles\\Build.bat UbaCoordinatorHorde Win64 Development); set UCC_BUILD_LOCAL=1 to use ucc-build on this machine only");
					return null;
				}
				distribution = $"--uba \"{uba}\" --uba-horde";
			}
			DirectoryReference? project = targetDescriptors.Select(t => t.ProjectFile?.Directory).FirstOrDefault(d => d != null);
			DirectoryReference? package = UccPackage.Find(project, out string why);
			if (package == null)
			{
				Report(logger, $"UnrealCompiler executor: not used, {why}");
				return null;
			}
			DirectoryReference workDirectory = DirectoryReference.Combine(project ?? Unreal.EngineDirectory, "Intermediate", "UccBuild");
			string through = horde != null ? $", with Horde agents from {horde} through Unreal Build Accelerator" : "";
			Report(logger, $"UnrealCompiler executor: using {package} ({why}){through}");
			string extra = $"{distribution} {Environment.GetEnvironmentVariable("UCC_BUILD_ARGS") ?? ""}".Trim();
			return new UccBuildExecutor(package, workDirectory, extra, logger);
		}

		/// <summary>
		/// The Horde server UBT's UBA executor would distribute this build through, or null when it
		/// would build locally. Reads the settings as UBAExecutor and UBAAgentCoordinatorHorde.Init
		/// do: -NoUBA, -UBANoDetour and -UBADisableRemote keep a build local, and so does a Horde
		/// provider that is disabled (-UBADisableHorde, Enabled=False) or names no server.
		/// </summary>
		static string? HordeDistribution(IEnumerable<TargetDescriptor> targetDescriptors, ILogger logger)
		{
			BuildConfiguration build = new BuildConfiguration();
			XmlConfig.ApplyTo(build);
			CommandLine.ParseArguments(Environment.GetCommandLineArgs(), build, logger);
			if (!build.bAllowUBAExecutor)
			{
				return null;
			}
			UnrealBuildAcceleratorConfig uba = UBAExecutor.GetAppliedConfig(targetDescriptors);
			if (uba.bDisableRemote || !uba.bAllowDetour)
			{
				return null;
			}
			IEnumerable<string> providers = Unreal.IsBuildMachine()
				? [.. uba.BuildMachineProviders, .. uba.IniBuildMachineProviders]
				: [.. uba.Providers, .. uba.IniProviders];
			providers = providers.Distinct().Where(x => !String.IsNullOrEmpty(x) && x.StartsWith(UBAAgentCoordinatorHorde.ProviderPrefix, StringComparison.Ordinal));
			if (!providers.Any())
			{
				providers = [UBAAgentCoordinatorHorde.ProviderPrefix];
			}
			foreach (string provider in providers)
			{
				foreach (TargetDescriptor target in targetDescriptors)
				{
					UnrealBuildAcceleratorHordeConfig horde = UBAAgentCoordinatorHorde.CreateHordeConfig(provider, target.AdditionalArguments, target.ProjectFile?.Directory);
					if (!horde.bDisableHorde && !String.IsNullOrWhiteSpace(horde.HordeServer))
					{
						return horde.HordeServer;
					}
				}
			}
			return null;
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
