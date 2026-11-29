#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "VirusMissionTypes.h"
#include "VirusMissionDirector.generated.h"

class UStaticMesh;\nclass AVirusEXECharacter;

UCLASS()
class VIRUSEXE_API AVirusMissionDirector : public AActor
{
    GENERATED_BODY()
public:
    AVirusMissionDirector();
    void BeginMission(UVirusMissionData* Mission, class AVirusEXECharacter* Player);
    void AddObjectiveProgress(EVirusObjectiveType Type, int32 Amount=1);
protected:
    UPROPERTY() TObjectPtr<UVirusMissionData> ActiveMission;
    UPROPERTY() TObjectPtr<UStaticMesh> BasicCubeMesh;
    UPROPERTY() TObjectPtr<AVirusEXECharacter> ActivePlayer;
    UPROPERTY() TArray<int32> ObjectiveProgress;\n    UPROPERTY() TArray<int32> ObjectiveTargets;
    UPROPERTY() TArray<TObjectPtr<AActor>> GeneratedRoomActors;
    int32 CurrentObjective = 0;
    void GenerateMissionSpace();
    void UpdateObjectiveDisplay();
    void SpawnCurrentObjectiveNode();
    void CompleteMission();
};