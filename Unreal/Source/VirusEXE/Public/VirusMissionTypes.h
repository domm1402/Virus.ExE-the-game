#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "VirusMissionTypes.generated.h"

UENUM(BlueprintType)
enum class EVirusObjectiveType : uint8
{
    Escape UMETA(DisplayName="Escape"),
    Investigate UMETA(DisplayName="Investigate"),
    RestoreSystems UMETA(DisplayName="Restore systems"),
    Survive UMETA(DisplayName="Survive"),
    Contain UMETA(DisplayName="Contain the anomaly")
};

USTRUCT(BlueprintType)
struct FVirusObjective
{
    GENERATED_BODY()
    UPROPERTY(EditAnywhere, BlueprintReadOnly) FText Description;
    UPROPERTY(EditAnywhere, BlueprintReadOnly) EVirusObjectiveType Type = EVirusObjectiveType::Investigate;
    UPROPERTY(EditAnywhere, BlueprintReadOnly) int32 RequiredProgress = 1;
};

UCLASS(BlueprintType)
class VIRUSEXE_API UVirusMissionData : public UDataAsset
{
    GENERATED_BODY()
public:
    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category="Program") FName ProgramId;
    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category="Program") FText ProgramName;
    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category="Program", meta=(MultiLine=true)) FText DesktopDescription;
    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category="Horror") FText WorldTitle;
    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category="Horror") TArray<FVirusObjective> Objectives;
    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category="Horror") FLinearColor WorldTint = FLinearColor(0.025f,0.035f,0.055f);
    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category="Horror") float ThreatIntensity = 0.5f;
    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category="Horror") int32 RoomCount = 8;
};