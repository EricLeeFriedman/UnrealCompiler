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
// Unreal Build Accelerator host: it schedules the build as always, and Horde agents take
// compiles this machine has no slot for. This executor asks Horde for the agents the way UBT's
// own UBA executor does (UBAHordeSession, with UBT's login, pool and limits) and passes each one
// to ucc-build as it comes; ucc-build reports how much remote work waits
// (docs/distributed-builds.md).
//
// Environment: UCC_BUILD_DISABLE=1 turns it off for a build, UCC_BUILD_ARGS adds options to
// ucc-build's command line, UCC_BUILD_LOCAL=1 builds on this machine only even when Horde would
// distribute the build.

using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;
using EpicGames.Core;
using EpicGames.Horde;
using EpicGames.Horde.Compute;
using EpicGames.Horde.Compute.Clients;
using Microsoft.Extensions.DependencyInjection;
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
		readonly UnrealBuildAcceleratorConfig? Uba;  // with Horde, else null
		readonly UnrealBuildAcceleratorHordeConfig? Horde;

		UccBuildExecutor(DirectoryReference package, DirectoryReference workDirectory, string extraArguments,
			UnrealBuildAcceleratorConfig? uba, UnrealBuildAcceleratorHordeConfig? horde, ILogger logger) : base(logger)
		{
			Package = package;
			WorkDirectory = workDirectory;
			ExtraArguments = extraArguments;
			Uba = uba;
			Horde = horde;
		}

		static DirectoryReference UbaBinaries => DirectoryReference.Combine(Unreal.EngineDirectory, "Binaries", "Win64", "UnrealBuildAccelerator", "x64");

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
			UnrealBuildAcceleratorConfig? uba = null;
			UnrealBuildAcceleratorHordeConfig? horde = Environment.GetEnvironmentVariable("UCC_BUILD_LOCAL") == "1" ? null : HordeDistribution(targetDescriptors, logger, out uba);
			if (horde != null && !FileReference.Exists(FileReference.Combine(UbaBinaries, "UbaHost.dll")))
			{
				Report(logger, $"UnrealCompiler executor: not used, Unreal Build Accelerator distributes this build through Horde ({horde.HordeServer}) and {UbaBinaries} has no UbaHost.dll; set UCC_BUILD_LOCAL=1 to use ucc-build on this machine only");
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
			string through = horde != null ? $", with Horde agents from {horde.HordeServer} (pool {horde.HordePool ?? "default"}) through Unreal Build Accelerator" : "";
			Report(logger, $"UnrealCompiler executor: using {package} ({why}){through}");
			return new UccBuildExecutor(package, workDirectory, Environment.GetEnvironmentVariable("UCC_BUILD_ARGS") ?? "", uba, horde, logger);
		}

		/// <summary>
		/// The Horde settings UBT's UBA executor would distribute this build with, or null when it
		/// would build locally. Reads the settings as UBAExecutor and UBAAgentCoordinatorHorde.Init
		/// do: -NoUBA, -UBANoDetour and -UBADisableRemote keep a build local, and so does a Horde
		/// provider that is disabled (-UBADisableHorde, Enabled=False) or names no server.
		/// </summary>
		static UnrealBuildAcceleratorHordeConfig? HordeDistribution(IEnumerable<TargetDescriptor> targetDescriptors, ILogger logger, out UnrealBuildAcceleratorConfig? ubaConfig)
		{
			ubaConfig = null;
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
			ubaConfig = uba;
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
						return horde;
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

			// With Horde, agents reach ucc-build on its standard input and connect with this key.
			string crypto = Uba != null && Uba.bUseCrypto ? UBAExecutor.CreateCrypto() : "";
			string uba = Horde == null ? "" : $"--uba \"{UbaBinaries}\" --uba-control {(crypto.Length != 0 ? $"--uba-crypto {crypto} " : "")}";
			ProcessStartInfo startInfo = new ProcessStartInfo(Tool("ucc-build.exe").FullName)
			{
				Arguments = $"run --parent {Environment.ProcessId} --history \"{historyFile}\" {uba}{ExtraArguments} \"{actionFile}\"",
				UseShellExecute = false,
				RedirectStandardInput = Horde != null,
				RedirectStandardOutput = true,
				RedirectStandardError = true,
				CreateNoWindow = true,
			};
			logger.LogInformation("Running {Executable} {Arguments}", startInfo.FileName, startInfo.Arguments);

			using Process process = new Process { StartInfo = startInfo };
			// Its output goes through UBT's log parser, so errors and warnings are reported as
			// they are for UBT's own executors.
			UccHordeAgents? agents = null;
			process.OutputDataReceived += (sender, line) =>
			{
				if (line.Data == null)
				{
					return;
				}
				if (agents != null && agents.Report(line.Data))
				{
					return;
				}
				WriteToolOutput(line.Data);
			};
			process.ErrorDataReceived += (sender, line) => { if (line.Data != null) { WriteToolOutput(line.Data); } };
			// If UBT goes away, ucc-build goes too (--parent, where it had no time for this); what it started ends with it.
			EventHandler stop = (sender, args) => { try { process.Kill(true); } catch (Exception) { } };
			process.Start();
			AppDomain.CurrentDomain.ProcessExit += stop;
			try
			{
				if (Horde != null && Uba != null)
				{
					agents = new UccHordeAgents(Uba, Horde, crypto, process.StandardInput, logger);
				}
				process.BeginOutputReadLine();
				process.BeginErrorReadLine();
				if (agents != null)
				{
					await agents.StartAsync();
				}
				await process.WaitForExitAsync();
			}
			finally
			{
				AppDomain.CurrentDomain.ProcessExit -= stop;
				if (agents != null)
				{
					await agents.DisposeAsync();
				}
				FlushToolOutput();
			}
			FileReference.Delete(actionFile);
			return process.ExitCode == 0;
		}

		public override TelemetryExecutorEvent? GetTelemetryEvent() => null;
	}

	/// <summary>
	/// Horde agents for a ucc-build run, asked for as UBAAgentCoordinatorHorde asks for them for
	/// UBT's own UBA executor: the same session class, login, pool, limits and pacing. Each agent
	/// that is ready goes to ucc-build as an "agent &lt;ip&gt; &lt;port&gt; &lt;crypto&gt;" line on its standard
	/// input; ucc-build reports the remote work waiting as "@ucc-uba demand &lt;n&gt;" lines.
	/// </summary>
	sealed class UccHordeAgents : IUbaAgentCoordinatorScheduler, IAsyncDisposable
	{
		const string DemandPrefix = "@ucc-uba demand ";
		const string DonePrefix = "@ucc-uba done";

		readonly UnrealBuildAcceleratorConfig Uba;
		readonly UnrealBuildAcceleratorHordeConfig Horde;
		readonly string Crypto;
		readonly StreamWriter Input;
		readonly ILogger Logger;
		readonly Lock InputLock = new();
		readonly CancellationTokenSource Cancel = new();
		volatile int Demand;
		volatile bool Done;
		ServiceProvider? Services;
		UBAHordeSession? Session;
		Timer? Timer;
		bool ShownNoAgents;

		public UccHordeAgents(UnrealBuildAcceleratorConfig uba, UnrealBuildAcceleratorHordeConfig horde, string crypto, StreamWriter input, ILogger logger)
		{
			Uba = uba;
			Horde = horde;
			Crypto = crypto;
			Input = input;
			Logger = logger;
		}

		/// <summary>Takes a line of ucc-build's output meant for this class; false for any other.</summary>
		public bool Report(string line)
		{
			if (line.StartsWith(DemandPrefix, StringComparison.Ordinal))
			{
				if (Int32.TryParse(line.AsSpan(DemandPrefix.Length), out int demand))
				{
					Demand = demand;
				}
				return true;
			}
			if (line.StartsWith(DonePrefix, StringComparison.Ordinal))
			{
				Done = true;
				return true;
			}
			return false;
		}

		public async Task StartAsync()
		{
			try
			{
				ServiceCollection services = new();
				services.AddLogging(builder => builder.AddEpicDefault());
				services.AddHorde(options =>
				{
					options.ServerUrl = new Uri(Horde.HordeServer!);
					options.AccessToken = Horde.HordeToken;
				});
				Services = services.BuildServiceProvider();
				IHordeClient hordeClient = Services.GetRequiredService<IHordeClient>();
				(UBAHordeSession? session, string status) = await UBAHordeSession.TryCreateHordeSessionAsync(Uba, Horde, hordeClient.Compute, Crypto, Uba.bStrict, Logger, Cancel.Token);
				if (session == null)
				{
					Logger.LogWarning("UnrealCompiler executor: no Horde session ({Status}); building on this machine only", status);
					return;
				}
				session._scheduler = this;
				session._updateStatus = (row, column, text, type, link) => { };
				Session = session;
				Logger.LogInformation("UnrealCompiler executor: Horde session open ({Status})", status);
				Timer = new Timer(_ => _ = RequestAgentsAsync(), null, Horde.HordeDelay * 1000, Timeout.Infinite);
			}
			catch (Exception ex) when (ex is not OperationCanceledException)
			{
				Logger.LogWarning(ex, "UnrealCompiler executor: could not reach Horde ({Message}); building on this machine only", ex.Message);
			}
		}

		// The loop of UBAAgentCoordinatorHorde.StartTimer: ask for agents while more work waits than
		// the agents asked for can take, up to HordeMaxCores; then look again in five seconds.
		async Task RequestAgentsAsync()
		{
			UBAHordeSession? session = Session;
			if (session == null || Done || Cancel.IsCancellationRequested)
			{
				return;
			}
			double queueThreshold = Uba.bForceBuildAllRemote ? 0 : 5;
			try
			{
				while (!Done && !Cancel.IsCancellationRequested)
				{
					session.RemoveCompleteWorkersAsync();
					session.GetCoreCount(out int activeCores, out int queuedCores, out _, out _);
					double queueWeight = Demand - queuedCores;
					if (queueWeight <= queueThreshold || activeCores + queuedCores >= Horde.HordeMaxCores)
					{
						break;
					}
					if (!await session.AddWorkerAsync(activeCores, Cancel.Token))
					{
						break;
					}
				}
			}
			catch (NoComputeAgentsFoundException ex)
			{
				if (!ShownNoAgents)
				{
					ShownNoAgents = true;
					Logger.LogInformation("UnrealCompiler executor: no Horde agents match (cluster {ClusterId}, requirements {Requirements})", ex.ClusterId, ex.Requirements);
				}
			}
			catch (Exception ex) when (!Cancel.IsCancellationRequested)
			{
				Logger.LogInformation(ex, "UnrealCompiler executor: could not get a Horde agent: {Message}", ex.Message);
			}
			catch (Exception) when (Cancel.IsCancellationRequested)
			{
			}
			if (!Done && !Cancel.IsCancellationRequested)
			{
				Timer?.Change(5000, Timeout.Infinite);
			}
		}

		public bool IsEmpty => Done;

		public void GetProcessWeightThatCanRunRemotelyNow(out double totalWeight, out double crossArchitecture, out double crossPlatform)
		{
			totalWeight = Demand;
			crossArchitecture = 0;
			crossPlatform = 0;
		}

		public bool AddClient(string ip, int port, string crypto = "")
		{
			lock (InputLock)
			{
				try
				{
					Input.WriteLine($"agent {ip} {port} {crypto}".TrimEnd());
					Input.Flush();
					return true;
				}
				catch (Exception ex) when (ex is IOException || ex is ObjectDisposedException)
				{
					return false;  // ucc-build has finished
				}
			}
		}

		public bool DisableRemoteExecutionOnAgent(string agentName) => false;

		public async ValueTask DisposeAsync()
		{
			Done = true;
			await Cancel.CancelAsync();
			if (Timer != null)
			{
				await Timer.DisposeAsync();
			}
			if (Session != null)
			{
				await Session.DisposeAsync();
			}
			if (Services != null)
			{
				await Services.DisposeAsync();
			}
			Cancel.Dispose();
		}
	}
}
