#pragma once

#include "CoreMinimal.h"
#include "GameFramework/SaveGame.h"
#include "VirusEXESaveGame.generated.h"

UCLASS()
class VIRUSEXE_API UVirusEXESaveGame : public USaveGame
{
    GENERATED_BODY()

public:
    UPROPERTY()
    int32 SaveVersion = 1;

    UPROPERTY()
    bool bHasStarted = true;

    UPROPERTY()
    int32 CompletedPrograms = 0;

    UPROPERTY()
    int32 Difficulty = 1;
};
