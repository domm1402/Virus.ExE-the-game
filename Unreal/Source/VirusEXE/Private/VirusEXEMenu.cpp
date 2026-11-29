#include "VirusEXEMenu.h"
#include "VirusEXEGameMode.h"
#include "Blueprint/WidgetTree.h"
#include "Components/VerticalBox.h"
#include "Components/VerticalBoxSlot.h"
#include "Components/Button.h"
#include "Components/TextBlock.h"
#include "Components/Slider.h"
#include "Components/Spacer.h"
#include "GameFramework/PlayerController.h"
#include "Kismet/GameplayStatics.h"
#include "GameFramework/GameUserSettings.h"

void UVirusEXEMenu::NativeConstruct()
{
    Super::NativeConstruct();
    if (!WidgetTree) return;
    UVerticalBox* Root = WidgetTree->ConstructWidget<UVerticalBox>(UVerticalBox::StaticClass(), TEXT("MenuRoot"));
    WidgetTree->RootWidget = Root;
    RootMenu = Root;
    ShowMain();
}
AVirusEXEGameMode* UVirusEXEMenu::GetGameMode() const
{
    return GetWorld() ? Cast<AVirusEXEGameMode>(GetWorld()->GetAuthGameMode()) : nullptr;
}
void UVirusEXEMenu::AddMenuButton(UVerticalBox* Box, const FText& Label, FName FunctionName)
{
    if (!Box || !WidgetTree) return;
    UButton* Button = WidgetTree->ConstructWidget<UButton>();
    UTextBlock* Text = WidgetTree->ConstructWidget<UTextBlock>();
    Text->SetText(Label);
    Text->SetJustification(ETextJustify::Center);
    Button->AddChild(Text);
    Box->AddChildToVerticalBox(Button);
    if (FunctionName == "New") Button->OnClicked.AddDynamic(this, &UVirusEXEMenu::OnNewGame);
    else if (FunctionName == "Load") Button->OnClicked.AddDynamic(this, &UVirusEXEMenu::OnLoadGame);
    else if (FunctionName == "Settings") Button->OnClicked.AddDynamic(this, &UVirusEXEMenu::OnSettings);
    else if (FunctionName == "Back") Button->OnClicked.AddDynamic(this, &UVirusEXEMenu::OnBack);
    else if (FunctionName == "Quit") Button->OnClicked.AddDynamic(this, &UVirusEXEMenu::OnQuit);
}
void UVirusEXEMenu::ShowMain()
{
    if (!RootMenu) return;
    RootMenu->ClearChildren();
    UTextBlock* Title = WidgetTree->ConstructWidget<UTextBlock>();
    Title->SetText(FText::FromString(TEXT("V I R U S . E X E")));
    Title->SetJustification(ETextJustify::Center);
    RootMenu->AddChildToVerticalBox(Title);
    AddMenuButton(RootMenu, FText::FromString(TEXT("START GAME  /  NEW GAME")), "New");
    AddMenuButton(RootMenu, FText::FromString(TEXT("LOAD GAME")), "Load");
    AddMenuButton(RootMenu, FText::FromString(TEXT("SETTINGS")), "Settings");
    AddMenuButton(RootMenu, FText::FromString(TEXT("DISCORD  (COMING SOON)")), "Discord");
    AddMenuButton(RootMenu, FText::FromString(TEXT("QUIT")), "Quit");
}
void UVirusEXEMenu::ShowSettings()
{
    if (!RootMenu) return;
    RootMenu->ClearChildren();
    UTextBlock* Heading = WidgetTree->ConstructWidget<UTextBlock>();
    Heading->SetText(FText::FromString(TEXT("SETTINGS")));
    RootMenu->AddChildToVerticalBox(Heading);
    UTextBlock* SensLabel = WidgetTree->ConstructWidget<UTextBlock>();
    SensLabel->SetText(FText::FromString(TEXT("Mouse sensitivity")));
    RootMenu->AddChildToVerticalBox(SensLabel);
    USlider* Sens = WidgetTree->ConstructWidget<USlider>();
    Sens->SetValue(0.5f);
    Sens->OnValueChanged.AddDynamic(this, &UVirusEXEMenu::OnSensitivityChanged);
    RootMenu->AddChildToVerticalBox(Sens);
    UTextBlock* VolumeLabel = WidgetTree->ConstructWidget<UTextBlock>();
    VolumeLabel->SetText(FText::FromString(TEXT("Master volume (UI preview)")));
    RootMenu->AddChildToVerticalBox(VolumeLabel);
    USlider* Volume = WidgetTree->ConstructWidget<USlider>();
    Volume->SetValue(1.0f);
    Volume->OnValueChanged.AddDynamic(this, &UVirusEXEMenu::OnVolumeChanged);
    RootMenu->AddChildToVerticalBox(Volume);
    UTextBlock* Display = WidgetTree->ConstructWidget<UTextBlock>();
    Display->SetText(FText::FromString(TEXT("Graphics: use Settings > Video in the next build\nControls: WASD move  |  Mouse look  |  E interact\nKey rebinding and full graphics presets are planned.")));
    RootMenu->AddChildToVerticalBox(Display);
    AddMenuButton(RootMenu, FText::FromString(TEXT("BACK")), "Back");
}
void UVirusEXEMenu::OnNewGame() { if (AVirusEXEGameMode* GM=GetGameMode()) GM->StartNewGame(); }
void UVirusEXEMenu::OnLoadGame() { if (AVirusEXEGameMode* GM=GetGameMode()) GM->LoadGame(); }
void UVirusEXEMenu::OnSettings() { ShowSettings(); }
void UVirusEXEMenu::OnBack() { ShowMain(); }
void UVirusEXEMenu::OnQuit() { if (APlayerController* PC=GetOwningPlayer()) UKismetSystemLibrary::QuitGame(this,PC,EQuitPreference::Quit,false); }
void UVirusEXEMenu::OnSensitivityChanged(float Value)
{
    if (APlayerController* PC=GetOwningPlayer()) if (APawn* Pawn=PC->GetPawn())
        if (class AVirusEXECharacter* Character=Cast<AVirusEXECharacter>(Pawn)) Character->SetMouseSensitivity(FMath::Lerp(0.2f,2.5f,Value));
}
void UVirusEXEMenu::OnVolumeChanged(float Value) { if (GEngine) GEngine->AddOnScreenDebugMessage(-1,0.5f,FColor::White,FString::Printf(TEXT("Volume: %d%%"),FMath::RoundToInt(Value*100))); }