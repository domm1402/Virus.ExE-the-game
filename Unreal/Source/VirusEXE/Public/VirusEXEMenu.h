#pragma once
#include "CoreMinimal.h"
#include "Blueprint/UserWidget.h"
#include "Components/ComboBoxString.h"
#include "VirusEXEMenu.generated.h"

class UVerticalBox;
class AVirusEXEGameMode;

UCLASS()
class VIRUSEXE_API UVirusEXEMenu : public UUserWidget
{
    GENERATED_BODY()
protected:
    virtual void NativeConstruct() override;
    UFUNCTION() void OnStartGame();
    UFUNCTION() void OnNewGame();
    UFUNCTION() void OnLoadGame();
    UFUNCTION() void OnSettings();
    UFUNCTION() void OnBack();
    UFUNCTION() void OnQuit();
    UFUNCTION() void OnSensitivityChanged(float Value);
    UFUNCTION() void OnVolumeChanged(float Value);
    UFUNCTION() void OnGraphicsChanged(FString Value, ESelectInfo::Type SelectionType);
    UFUNCTION() void OnDifficultyChanged(FString Value, ESelectInfo::Type SelectionType);
private:
    UVerticalBox* RootMenu = nullptr;
    AVirusEXEGameMode* GetGameMode() const;
    void AddMenuButton(UVerticalBox* Box, const FText& Label, FName FunctionName);
    void ShowMain();
    void ShowSettings();
};