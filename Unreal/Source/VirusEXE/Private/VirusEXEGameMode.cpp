#include "VirusEXEGameMode.h"
#include "VirusEXECharacter.h"
#include "DesktopTerminal.h"
#include "VirusEXEMenu.h"
#include "VirusEXESaveGame.h"
#include "Engine/World.h"
#include "Engine/PlayerStart.h"
#include "GameFramework/PlayerController.h"
#include "Kismet/GameplayStatics.h"

AVirusEXEGameMode::AVirusEXEGameMode()
{
    DefaultPawnClass=AVirusEXECharacter::StaticClass();
}
void AVirusEXEGameMode::StartPlay()
{
    Super::StartPlay();
    if(GetWorld()) GetWorld()->SpawnActor<APlayerStart>(FVector(0,0,110),FRotator::ZeroRotator);
    ShowMainMenu();
}
void AVirusEXEGameMode::ShowMainMenu()
{
    APlayerController* PC=UGameplayStatics::GetPlayerController(this,0);
    if(!PC) return;
    if(!MainMenuWidget) MainMenuWidget=CreateWidget<UVirusEXEMenu>(PC,UVirusEXEMenu::StaticClass());
    if(MainMenuWidget) MainMenuWidget->AddToViewport(100);
    PC->bShowMouseCursor=true;
    PC->SetInputMode(FInputModeUIOnly());
}
void AVirusEXEGameMode::StartNewGame()
{
    UVirusEXESaveGame* Save=Cast<UVirusEXESaveGame>(UGameplayStatics::CreateSaveGameObject(UVirusEXESaveGame::StaticClass()));
    if(Save) UGameplayStatics::SaveGameToSlot(Save,TEXT("VirusEXE_Save"),0);
    BeginDesktopSession();
}
void AVirusEXEGameMode::LoadGame()
{
    if(!UGameplayStatics::DoesSaveGameExist(TEXT("VirusEXE_Save"),0)) { StartNewGame(); return; }
    BeginDesktopSession();
}
void AVirusEXEGameMode::BeginDesktopSession()
{
    APlayerController* PC=UGameplayStatics::GetPlayerController(this,0);
    if(!PC) return;
    if(MainMenuWidget) { MainMenuWidget->RemoveFromParent(); MainMenuWidget=nullptr; }
    PC->bShowMouseCursor=false;
    PC->SetInputMode(FInputModeGameOnly());
    if(APawn* Pawn=PC->GetPawn()) Pawn->SetActorLocation(FVector(0,0,110));
    TArray<AActor*> Existing;
    UGameplayStatics::GetAllActorsOfClass(this,ADesktopTerminal::StaticClass(),Existing);
    if(Existing.IsEmpty() && GetWorld()) GetWorld()->SpawnActor<ADesktopTerminal>(FVector(550,0,80),FRotator(0,180,0));
}