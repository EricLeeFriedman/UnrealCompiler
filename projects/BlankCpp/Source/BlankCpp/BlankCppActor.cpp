#include "BlankCppActor.h"
#include "BlankCppTypes.h"

ABlankCppActor::ABlankCppActor()
{
	PrimaryActorTick.bCanEverTick = true;
}

void ABlankCppActor::Tick(float DeltaSeconds)
{
	Super::Tick(DeltaSeconds);
	AddActorWorldOffset(FVector(Speed * DeltaSeconds, 0.0, 0.0));
	UE_LOG(LogBlankCpp, VeryVerbose, TEXT("BlankCpp v%d tick"), BlankCpp::Version);
}
