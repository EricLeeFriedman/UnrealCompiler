#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "BlankCppActor.generated.h"

UCLASS()
class BLANKCPP_API ABlankCppActor : public AActor
{
	GENERATED_BODY()

public:
	ABlankCppActor();

	virtual void Tick(float DeltaSeconds) override;

	UPROPERTY(EditAnywhere, Category = "BlankCpp")
	float Speed = 100.0f;
};
