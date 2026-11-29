#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "DesktopTerminal.generated.h"

UCLASS()
class VIRUSEXE_API ADesktopTerminal : public AActor
{
    GENERATED_BODY()
public:
    ADesktopTerminal();
    virtual void BeginPlay() override;
    void UseTerminal(class AVirusEXECharacter* User);
    void SetStatus(const FText& NewStatus);
protected:
    UPROPERTY(VisibleAnywhere) class UStaticMeshComponent* Screen;
    UPROPERTY(VisibleAnywhere) class UTextRenderComponent* ScreenText;
    UPROPERTY(VisibleAnywhere) class UTextRenderComponent* HintText;
    UPROPERTY(EditAnywhere, Category="Programs") TArray<class UVirusMissionData*> Programs;
    UPROPERTY() TSet<FName> InstalledPrograms;
    UPROPERTY() int32 NextProgramIndex = 0;
    UPROPERTY() bool bInsideProgram = false;
    void InstallNextProgram();
    void LaunchProgram(class AVirusEXECharacter* User, class UVirusMissionData* Program);
    void ReturnToDesktop(class AVirusEXECharacter* User);
};