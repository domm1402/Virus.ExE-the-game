#include "VirusEXEGameMode.h"
#include "VirusEXECharacter.h"
#include "DesktopTerminal.h"
#include "VirusEXEMenu.h"
#include "VirusEXESaveGame.h"
#include "Engine/World.h"
#include "Engine/PlayerStart.h"
#include "Engine/StaticMeshActor.h"
#include "Engine/PointLight.h"
#include "Components/StaticMeshComponent.h"
#include "Components/PointLightComponent.h"
#include "Engine/StaticMesh.h"
#include "GameFramework/PlayerController.h"
#include "Kismet/GameplayStatics.h"

AVirusEXEGameMode::AVirusEXEGameMode()
{
    DefaultPawnClass=AVirusEXECharacter::StaticClass();
}
void AVirusEXEGameMode::StartPlay()
{
    Super::StartPlay();
    if(GetWorld())
    {
        UStaticMesh* CubeMesh=LoadObject<UStaticMesh>(nullptr,TEXT("/Engine/BasicShapes/Cube.Cube"));
        if(CubeMesh)
        {
            AStaticMeshActor* Floor=GetWorld()->SpawnActor<AStaticMeshActor>(FVector(0,0,-25),FRotator::ZeroRotator);
            if(Floor) { Floor->GetStaticMeshComponent()->SetStaticMesh(CubeMesh); Floor->SetActorScale3D(FVector(24,18,0.5f)); }
            AStaticMeshActor* BackWall=GetWorld()->SpawnActor<AStaticMeshActor>(FVector(900,0,260),FRotator::ZeroRotator);
            if(BackWall) { BackWall->GetStaticMeshComponent()->SetStaticMesh(CubeMesh); BackWall->SetActorScale3D(FVector(0.5f,18,5)); }
        }
        APointLight* RoomLight=GetWorld()->SpawnActor<APointLight>(FVector(250,0,330),FRotator::ZeroRotator);
        if(RoomLight) { RoomLight->GetLightComponent()->SetIntensity(5200.0f); RoomLight->GetLightComponent()->SetAttenuationRadius(1800.0f); }
    }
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
void AVirusEXEGameMode::StartGame() { BeginDesktopSession(); }
void AVirusEXEGameMode::StartNewGame()
{
    UVirusEXESaveGame* Save=Cast<UVirusEXESaveGame>(UGameplayStatics::CreateSaveGameObject(UVirusEXESaveGame::StaticClass()));
    if(Save) { Save->Difficulty=Difficulty; UGameplayStatics::SaveGameToSlot(Save,TEXT("VirusEXE_Save"),0); }
    BeginDesktopSession();
}
void AVirusEXEGameMode::LoadGame()
{
    if(!UGameplayStatics::DoesSaveGameExist(TEXT("VirusEXE_Save"),0)) { StartNewGame(); return; }
    if(UVirusEXESaveGame* Save=Cast<UVirusEXESaveGame>(UGameplayStatics::LoadGameFromSlot(TEXT("VirusEXE_Save"),0))) Difficulty=FMath::Clamp(Save->Difficulty,0,3);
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