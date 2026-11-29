#pragma once
#include "CoreMinimal.h"
#include "GameFramework/GameModeBase.h"
#include "VirusEXEGameMode.generated.h"

UCLASS()
class VIRUSEXE_API AVirusEXEGameMode : public AGameModeBase
{
    GENERATED_BODY()
public:
    AVirusEXEGameMode();
    virtual void StartPlay() override;
    void StartGame();
    void StartNewGame();
    void LoadGame();
    void ShowMainMenu();
    void SetDifficulty(int32 NewDifficulty) { Difficulty = FMath::Clamp(NewDifficulty,0,3); }
    float GetDifficultyScale() const { const float Scales[4]={0.75f,1.0f,1.5f,2.0f}; return Scales[Difficulty]; }
private:
    UPROPERTY() class UVirusEXEMenu* MainMenuWidget;
    int32 Difficulty = 1;
    void BeginDesktopSession();
};