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
    void StartNewGame();
    void LoadGame();
    void ShowMainMenu();
private:
    UPROPERTY() class UVirusEXEMenu* MainMenuWidget;
    void BeginDesktopSession();
};