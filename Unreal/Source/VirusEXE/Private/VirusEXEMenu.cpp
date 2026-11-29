#include "VirusEXEMenu.h"
#include "VirusEXEGameMode.h"
#include "VirusEXECharacter.h"
#include "Blueprint/WidgetTree.h"
#include "Components/VerticalBox.h"
#include "Components/CanvasPanel.h"
#include "Components/CanvasPanelSlot.h"
#include "Components/Button.h"
#include "Components/TextBlock.h"
#include "Components/Slider.h"
#include "Components/ComboBoxString.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/GameUserSettings.h"
#include "Kismet/GameplayStatics.h"
#include "Engine/Engine.h"
#include "Kismet/KismetSystemLibrary.h"

void UVirusEXEMenu::NativeConstruct()
{
    Super::NativeConstruct();
    if (!WidgetTree) return;
    UCanvasPanel* Canvas = WidgetTree->ConstructWidget<UCanvasPanel>(UCanvasPanel::StaticClass(), TEXT("MenuCanvas"));
    UVerticalBox* Root = WidgetTree->ConstructWidget<UVerticalBox>(UVerticalBox::StaticClass(), TEXT("MenuRoot"));
    UCanvasPanelSlot* MenuSlot = Canvas->AddChildToCanvas(Root);
    MenuSlot->SetAnchors(FAnchors(0.5f,0.5f));
    MenuSlot->SetAlignment(FVector2D(0.5f,0.5f));
    MenuSlot->SetPosition(FVector2D(0,0));
    MenuSlot->SetSize(FVector2D(640,620));
    WidgetTree->RootWidget = Canvas;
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
    if (FunctionName == "Start") Button->OnClicked.AddDynamic(this, &UVirusEXEMenu::OnStartGame);
    else if (FunctionName == "New") Button->OnClicked.AddDynamic(this, &UVirusEXEMenu::OnNewGame);
    else if (FunctionName == "Load") Button->OnClicked.AddDynamic(this, &UVirusEXEMenu::OnLoadGame);
    else if (FunctionName == "Settings") Button->OnClicked.AddDynamic(this, &UVirusEXEMenu::OnSettings);
    else if (FunctionName == "Back") Button->OnClicked.AddDynamic(this, &UVirusEXEMenu::OnBack);
    else if (FunctionName == "Quit") Button->OnClicked.AddDynamic(this, &UVirusEXEMenu::OnQuit);
    else if (FunctionName == "Discord") Button->SetIsEnabled(false);
}
void UVirusEXEMenu::ShowMain()
{
    if (!RootMenu) return;
    RootMenu->ClearChildren();
    UTextBlock* Title = WidgetTree->ConstructWidget<UTextBlock>();
    Title->SetText(FText::FromString(TEXT("V I R U S . E X E")));
    Title->SetJustification(ETextJustify::Center);
    RootMenu->AddChildToVerticalBox(Title);
    AddMenuButton(RootMenu, FText::FromString(TEXT("START GAME")), "Start");
    AddMenuButton(RootMenu, FText::FromString(TEXT("NEW GAME")), "New");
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
    UTextBlock* GraphicsLabel = WidgetTree->ConstructWidget<UTextBlock>();
    GraphicsLabel->SetText(FText::FromString(TEXT("Graphics quality")));
    RootMenu->AddChildToVerticalBox(GraphicsLabel);
    UComboBoxString* Graphics = WidgetTree->ConstructWidget<UComboBoxString>();
    Graphics->AddOption(TEXT("Low")); Graphics->AddOption(TEXT("Medium")); Graphics->AddOption(TEXT("High")); Graphics->AddOption(TEXT("Epic"));
    Graphics->SetSelectedOption(TEXT("High"));
    Graphics->OnSelectionChanged.AddDynamic(this,&UVirusEXEMenu::OnGraphicsChanged);
    RootMenu->AddChildToVerticalBox(Graphics);
    UTextBlock* DifficultyLabel = WidgetTree->ConstructWidget<UTextBlock>();
    DifficultyLabel->SetText(FText::FromString(TEXT("Difficulty")));
    RootMenu->AddChildToVerticalBox(DifficultyLabel);
    UComboBoxString* Difficulty = WidgetTree->ConstructWidget<UComboBoxString>();
    Difficulty->AddOption(TEXT("Easy")); Difficulty->AddOption(TEXT("Medium")); Difficulty->AddOption(TEXT("Hard")); Difficulty->AddOption(TEXT("Nightmare"));
    Difficulty->SetSelectedOption(TEXT("Medium"));
    Difficulty->OnSelectionChanged.AddDynamic(this,&UVirusEXEMenu::OnDifficultyChanged);
    RootMenu->AddChildToVerticalBox(Difficulty);
    UTextBlock* VolumeLabel = WidgetTree->ConstructWidget<UTextBlock>();
    VolumeLabel->SetText(FText::FromString(TEXT("Master volume (UI preview only)")));
    RootMenu->AddChildToVerticalBox(VolumeLabel);
    USlider* Volume = WidgetTree->ConstructWidget<USlider>();
    Volume->SetValue(1.0f);
    Volume->OnValueChanged.AddDynamic(this, &UVirusEXEMenu::OnVolumeChanged);
    RootMenu->AddChildToVerticalBox(Volume);
    UTextBlock* Controls = WidgetTree->ConstructWidget<UTextBlock>();
    Controls->SetText(FText::FromString(TEXT("Controls: WASD move | Mouse look | E interact\nCustom key rebinding is not implemented yet.")));
    RootMenu->AddChildToVerticalBox(Controls);
    AddMenuButton(RootMenu, FText::FromString(TEXT("BACK")), "Back");
}
void UVirusEXEMenu::OnStartGame() { if (AVirusEXEGameMode* GM=GetGameMode()) GM->StartGame(); }
void UVirusEXEMenu::OnNewGame() { if (AVirusEXEGameMode* GM=GetGameMode()) GM->StartNewGame(); }
void UVirusEXEMenu::OnLoadGame() { if (AVirusEXEGameMode* GM=GetGameMode()) GM->LoadGame(); }
void UVirusEXEMenu::OnSettings() { ShowSettings(); }
void UVirusEXEMenu::OnBack() { ShowMain(); }
void UVirusEXEMenu::OnQuit() { if (APlayerController* PC=GetOwningPlayer()) UKismetSystemLibrary::QuitGame(this,PC,EQuitPreference::Quit,false); }
void UVirusEXEMenu::OnSensitivityChanged(float Value)
{
    if (APlayerController* PC=GetOwningPlayer()) if (AVirusEXECharacter* Character=Cast<AVirusEXECharacter>(PC->GetPawn()))
        Character->SetMouseSensitivity(FMath::Lerp(0.2f,2.5f,Value));
}
void UVirusEXEMenu::OnVolumeChanged(float Value) { if (GEngine) GEngine->AddOnScreenDebugMessage(-1,0.5f,FColor::White,FString::Printf(TEXT("Volume: %d%%"),FMath::RoundToInt(Value*100))); }
void UVirusEXEMenu::OnGraphicsChanged(FString Value, ESelectInfo::Type SelectionType)
{
    if(UGameUserSettings* Settings=GEngine?GEngine->GetGameUserSettings():nullptr)
    {
        int32 Quality=Value==TEXT("Low")?0:(Value==TEXT("Medium")?1:(Value==TEXT("High")?2:3));
        Settings->SetOverallScalabilityLevel(Quality);
        Settings->ApplySettings(false);
        Settings->SaveSettings();
    }
}
void UVirusEXEMenu::OnDifficultyChanged(FString Value, ESelectInfo::Type SelectionType)
{
    if(AVirusEXEGameMode* GM=GetGameMode())
        GM->SetDifficulty(Value==TEXT("Easy")?0:(Value==TEXT("Medium")?1:(Value==TEXT("Hard")?2:3)));
}