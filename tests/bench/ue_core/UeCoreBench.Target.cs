// The `ue-core` speed benchmark: a console program that links Unreal's Core module.
// See docs/backend/speed-benchmarks.md in the UnrealCompiler repository.

using UnrealBuildTool;
using System.Collections.Generic;

[SupportedPlatforms(UnrealPlatformClass.Desktop)]
public class UeCoreBenchTarget : TargetRules
{
	public UeCoreBenchTarget(TargetInfo Target) : base(Target)
	{
		Type = TargetType.Program;
		IncludeOrderVersion = EngineIncludeOrderVersion.Latest;
		DefaultBuildSettings = BuildSettingsVersion.Latest;

		// Monolithic: the compiler under test compiles Core too, which is where most of a kernel's time goes.
		LinkType = TargetLinkType.Monolithic;
		LaunchModuleName = "UeCoreBench";

		bBuildDeveloperTools = false;
		bBuildWithEditorOnlyData = false;
		bCompileAgainstEngine = false;
		bCompileAgainstCoreUObject = false;
		bCompileAgainstApplicationCore = false;
		bCompileICU = false;
		bIsBuildingConsoleApplication = true;
	}
}
