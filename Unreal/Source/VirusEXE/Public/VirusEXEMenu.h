#pragma once
#include "CoreMinimal.h"
#include "Blueprint/UserWidget.h"
#include "VirusEXEMenu.generated.h"

class UVerticalBox;
class USlider;
class AVirusEXEGameMode;

UCLASS()
class VIRUSEXE_API UVirusEXEMenu : public UUserWidget
{
    GENERATED_BODY()
protected:
    virtual void NativeConstruct() override;
    UFUNCTION() void OnNewGame();
    UFUNCTION() void OnLoadGame();
    UFUNCTION() void OnSettings();
    UFUNCTION() void OnBack();
    UFUNCTION() void OnQuit();
    UFUNCTION() void OnSensitivityChanged(float Value);
    UFUNCTION() void OnVolumeChanged(float Value);
private:
    UVerticalBox* RootMenu = nullptr;
    UVerticalBox* SettingsPanel = nullptr;
    AVirusEXEGameMode* GetGameMode() const;
    void AddMenuButton(UVerticalBox* Box, const FText& Label, FName FunctionName);
    void ShowMain();
    void ShowSettings();
};