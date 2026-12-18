// The `ue-core` speed benchmark: the program. It times each kernel in UeCoreKernels.cpp and prints
// and records the result the same way the `data` benchmark does, so tools/backend/speed_bench.py
// in the UnrealCompiler repository reads both.
//
//     UeCoreBench [--scale <percent>] [--reps <n>] [--only <text>] [--json <path>] [--checksums]

#include "UeCoreBench.h"

#include "HAL/PlatformProcess.h"
#include "HAL/PlatformTime.h"
#include "Misc/FileHelper.h"
#include "RequiredProgramMainCPPInclude.h"

DEFINE_LOG_CATEGORY_STATIC(LogUeCoreBench, Log, All);

IMPLEMENT_APPLICATION(UeCoreBench, "UeCoreBench");

namespace
{
	struct FBenchOptions
	{
		uint32 Scale = 100;
		int32 Reps = 7;
		FString Only;
		FString JsonPath;
		bool bChecksumsOnly = false;
		bool bValid = true;
	};

	FBenchOptions ReadOptions(int32 ArgC, TCHAR* ArgV[])
	{
		FBenchOptions Options;
		for (int32 Index = 1; Index < ArgC; ++Index)
		{
			const TCHAR* Arg = ArgV[Index];
			const bool bHasValue = Index + 1 < ArgC;
			if (FCString::Strcmp(Arg, TEXT("--scale")) == 0 && bHasValue)
			{
				Options.Scale = (uint32)FCString::Atoi(ArgV[++Index]);
			}
			else if (FCString::Strcmp(Arg, TEXT("--reps")) == 0 && bHasValue)
			{
				Options.Reps = FCString::Atoi(ArgV[++Index]);
			}
			else if (FCString::Strcmp(Arg, TEXT("--only")) == 0 && bHasValue)
			{
				Options.Only = ArgV[++Index];
			}
			else if (FCString::Strcmp(Arg, TEXT("--json")) == 0 && bHasValue)
			{
				Options.JsonPath = ArgV[++Index];
			}
			else if (FCString::Strcmp(Arg, TEXT("--checksums")) == 0)
			{
				Options.bChecksumsOnly = true;
			}
			else if (Arg[0] == TEXT('-') && Arg[1] == TEXT('-'))
			{
				Options.bValid = false; // (A single dash is an engine option, read by the engine.)
			}
		}
		Options.bValid = Options.bValid && Options.Scale >= 1 && Options.Scale <= 1000 && Options.Reps >= 1 && Options.Reps <= 64;
		return Options;
	}

	int32 RunBenchmarks(const FBenchOptions& Options)
	{
		// One core, so the scheduler moves the run as little as it can. The task kernel uses the engine's workers.
		FPlatformProcess::SetThreadAffinityMask(4);

		FString Json = FString::Printf(TEXT("{\"benchmark\": \"ue-core\", \"scale\": %u, \"kernels\": ["), Options.Scale);
		int32 Written = 0;
		for (const FBenchKernelEntry& Entry : GetBenchKernels())
		{
			if (!Options.Only.IsEmpty() && !FCString::Strstr(Entry.Name, *Options.Only))
			{
				continue;
			}
			TUniquePtr<IBenchKernel> Kernel(Entry.Make());
			Kernel->Setup(Options.Scale);
			Kernel->Run(); // Warm-up: memory is touched and the caches are as a later run finds them.

			TArray<uint64> Times;
			uint64 Best = MAX_uint64;
			for (int32 Rep = 0; Rep < Options.Reps; ++Rep)
			{
				const uint64 Start = FPlatformTime::Cycles64();
				Kernel->Run();
				const uint64 Nanoseconds = (uint64)(FPlatformTime::ToSeconds64(FPlatformTime::Cycles64() - Start) * 1.0e9);
				Times.Add(Nanoseconds);
				Best = FMath::Min(Best, Nanoseconds);
			}

			const FString Answer = Entry.bExact ? FString::Printf(TEXT("%016llx"), Kernel->Check()) : FString::Printf(TEXT("~%.9e"), Kernel->Value());
			if (Options.bChecksumsOnly)
			{
				UE_LOG(LogUeCoreBench, Display, TEXT("%-16s %s"), Entry.Name, *Answer);
			}
			else
			{
				UE_LOG(LogUeCoreBench, Display, TEXT("%-16s %s %9.3f ms"), Entry.Name, *Answer, (double)Best / 1.0e6);
			}

			Json += FString::Printf(TEXT("%s\n {\"name\": \"%s\", "), Written ? TEXT(",") : TEXT(""), Entry.Name);
			if (Entry.bExact)
			{
				Json += FString::Printf(TEXT("\"checksum\": \"%s\", "), *Answer);
			}
			else
			{
				Json += FString::Printf(TEXT("\"checksum\": \"\", \"value\": %.17g, "), Kernel->Value());
			}
			Json += FString::Printf(TEXT("\"threaded\": %s, \"ns\": ["), Entry.bThreaded ? TEXT("true") : TEXT("false"));
			for (int32 Rep = 0; Rep < Times.Num(); ++Rep)
			{
				Json += FString::Printf(TEXT("%s%llu"), Rep ? TEXT(", ") : TEXT(""), Times[Rep]);
			}
			Json += TEXT("]}");
			++Written;
		}
		Json += TEXT("\n]}\n");

		if (Written == 0)
		{
			UE_LOG(LogUeCoreBench, Error, TEXT("no kernel named like %s"), *Options.Only);
			return 2;
		}
		if (!Options.JsonPath.IsEmpty() && !FFileHelper::SaveStringToFile(Json, *Options.JsonPath, FFileHelper::EEncodingOptions::ForceUTF8WithoutBOM))
		{
			UE_LOG(LogUeCoreBench, Error, TEXT("cannot write %s"), *Options.JsonPath);
			return 2;
		}
		return 0;
	}
}

INT32_MAIN_INT32_ARGC_TCHAR_ARGV()
{
	FTaskTagScope Scope(ETaskTag::EGameThread);
	ON_SCOPE_EXIT
	{
		RequestEngineExit(TEXT("Exiting"));
		FEngineLoop::AppPreExit();
		FModuleManager::Get().UnloadModulesAtShutdown();
		FEngineLoop::AppExit();
	};

	if (int32 Ret = GEngineLoop.PreInit(ArgC, ArgV))
	{
		return Ret;
	}

	const FBenchOptions Options = ReadOptions(ArgC, ArgV);
	if (!Options.bValid)
	{
		UE_LOG(LogUeCoreBench, Error, TEXT("usage: UeCoreBench [--scale <percent, 1 to 1000>] [--reps <n, 1 to 64>] [--only <text>] [--json <path>] [--checksums]"));
		return 2;
	}
	return RunBenchmarks(Options);
}
