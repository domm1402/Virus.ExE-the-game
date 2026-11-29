#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "VirusMissionTypes.h"
#include "VirusMissionNode.generated.h"

UCLASS()
class VIRUSEXE_API AVirusMissionNode : public AActor
{
    GENERATED_BODY()
public:
    AVirusMissionNode();
    void Initialise(class AVirusMissionDirector* InDirector, EVirusObjectiveType InType, const FText& Label);
    void Activate();
private:
    UPROPERTY(VisibleAnywhere) class UStaticMeshComponent* Marker;
    UPROPERTY(VisibleAnywhere) class UTextRenderComponent* LabelText;
    UPROPERTY() class AVirusMissionDirector* Director;
    EVirusObjectiveType ObjectiveType = EVirusObjectiveType::Investigate;
};