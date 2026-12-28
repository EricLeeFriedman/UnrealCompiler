// The `ue-core` speed benchmark: what a kernel is.

#pragma once

#include "CoreMinimal.h"

// One timed piece of work on Core's types. Setup builds the inputs from a fixed seed, Run does the
// timed work and writes the same results every time, Check folds what Run wrote into a checksum.
class IBenchKernel
{
public:
	virtual ~IBenchKernel() = default;
	virtual void Setup(uint32 ScalePercent) = 0;
	virtual void Run() = 0;
	virtual uint64 Check() = 0;
	// For a kernel whose answer is floating point: builds are compared on this number, to a
	// tolerance, because Core is built with fast floating-point rules and compilers may differ in the last bits.
	virtual double Value() { return 0.0; }
};

struct FBenchKernelEntry
{
	const TCHAR* Name;
	bool bExact;    // The checksum must be the same in every build.
	bool bThreaded; // Uses the task system: reported apart from the rest.
	IBenchKernel* (*Make)();
};

TConstArrayView<FBenchKernelEntry> GetBenchKernels();
