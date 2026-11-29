#include "VirusEXEGameMode.h"
#include "VirusEXECharacter.h"
#include "DesktopTerminal.h"
#include "Engine/World.h"
#include "Engine/PlayerStart.h"

AVirusEXEGameMode::AVirusEXEGameMode()
{
    DefaultPawnClass=AVirusEXECharacter::StaticClass();
}
void AVirusEXEGameMode::StartPlay()
{
    if(GetWorld())
    {
        GetWorld()->SpawnActor<APlayerStart>(FVector(0,0,110),FRotator::ZeroRotator);
        GetWorld()->SpawnActor<ADesktopTerminal>(FVector(550,0,80),FRotator(0,180,0));
    }
    Super::StartPlay();
}