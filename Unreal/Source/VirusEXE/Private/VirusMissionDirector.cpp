#include "VirusMissionDirector.h"
#include "VirusEXECharacter.h"
#include "VirusEXEGameMode.h"
#include "VirusMissionNode.h"
#include "Engine/StaticMeshActor.h"
#include "Components/StaticMeshComponent.h"
#include "Engine/StaticMesh.h"
#include "UObject/ConstructorHelpers.h"
#include "Engine/World.h"
#include "Kismet/GameplayStatics.h"
#include "GameFramework/PlayerController.h"

AVirusMissionDirector::AVirusMissionDirector()
{
    PrimaryActorTick.bCanEverTick=false;
    static ConstructorHelpers::FObjectFinder<UStaticMesh> CubeAsset(TEXT("/Engine/BasicShapes/Cube.Cube"));
    if (CubeAsset.Succeeded()) BasicCubeMesh=CubeAsset.Object;
}
void AVirusMissionDirector::BeginMission(UVirusMissionData* Mission, AVirusEXECharacter* Player)
{
    ActiveMission=Mission; ActivePlayer=Player; CurrentObjective=0;
    if (!Mission || !Player) return;
    ObjectiveProgress.Init(0,Mission->Objectives.Num());
    ObjectiveTargets.SetNum(Mission->Objectives.Num());
    float DifficultyScale=1.0f;
    if(AVirusEXEGameMode* GM=Cast<AVirusEXEGameMode>(GetWorld()->GetAuthGameMode())) DifficultyScale=GM->GetDifficultyScale();
    for(int32 I=0;I<Mission->Objectives.Num();++I) ObjectiveTargets[I]=FMath::Max(1,FMath::CeilToInt(Mission->Objectives[I].RequiredProgress*DifficultyScale));
    GenerateMissionSpace();
    UpdateObjectiveDisplay();
}
void AVirusMissionDirector::GenerateMissionSpace()
{
    if (!ActiveMission || !GetWorld() || !BasicCubeMesh) return;
    const int32 Count=FMath::Clamp(ActiveMission->RoomCount,3,24);
    for(int32 I=0;I<Count;I++)
    {
        const FVector Center=FVector((I+1)*850.0f,0,0);
        for(int32 Side=-1;Side<=1;Side+=2)
        {
            AStaticMeshActor* Wall=GetWorld()->SpawnActor<AStaticMeshActor>(Center+FVector(0,Side*420.0f,200),FRotator::ZeroRotator);
            if(Wall) { Wall->GetStaticMeshComponent()->SetStaticMesh(BasicCubeMesh); Wall->SetActorScale3D(FVector(8.6f,0.35f,4)); GeneratedRoomActors.Add(Wall); }
        }
        AStaticMeshActor* Floor=GetWorld()->SpawnActor<AStaticMeshActor>(Center+FVector(0,0,-10),FRotator::ZeroRotator);
        if(Floor) { Floor->GetStaticMeshComponent()->SetStaticMesh(BasicCubeMesh); Floor->SetActorScale3D(FVector(8.6f,4,0.2f)); GeneratedRoomActors.Add(Floor); }
    }
    ActivePlayer->SetActorLocation(FVector(900,0,100));
}
void AVirusMissionDirector::UpdateObjectiveDisplay()
{
    if(!ActiveMission || !ActiveMission->Objectives.IsValidIndex(CurrentObjective)) return;
    SpawnCurrentObjectiveNode();
}
void AVirusMissionDirector::SpawnCurrentObjectiveNode()
{
    if(!ActiveMission || !ActiveMission->Objectives.IsValidIndex(CurrentObjective) || !GetWorld()) return;
    const FVirusObjective& Objective=ActiveMission->Objectives[CurrentObjective];
    const FVector Location(1400.0f + CurrentObjective*650.0f,0,100);
    AVirusMissionNode* Node=GetWorld()->SpawnActor<AVirusMissionNode>(Location,FRotator::ZeroRotator);
    if(Node) { Node->Initialise(this,Objective.Type,Objective.Description.IsEmpty()?FText::FromString(TEXT("[E] INTERACT")):Objective.Description); GeneratedRoomActors.Add(Node); }
}
void AVirusMissionDirector::AddObjectiveProgress(EVirusObjectiveType Type,int32 Amount)
{
    if(!ActiveMission || !ActiveMission->Objectives.IsValidIndex(CurrentObjective)) return;
    const FVirusObjective& Objective=ActiveMission->Objectives[CurrentObjective];
    if(Objective.Type!=Type) return;
    ObjectiveProgress[CurrentObjective]=FMath::Min(ObjectiveTargets[CurrentObjective],ObjectiveProgress[CurrentObjective]+FMath::Max(1,Amount));
    if(ObjectiveProgress[CurrentObjective]>=ObjectiveTargets[CurrentObjective])
    {
        ++CurrentObjective;
        if(CurrentObjective>=ActiveMission->Objectives.Num()) CompleteMission();
        else UpdateObjectiveDisplay();
    }
    else SpawnCurrentObjectiveNode();
}
void AVirusMissionDirector::CompleteMission()
{
    for(AActor* Actor:GeneratedRoomActors) if(IsValid(Actor)) Actor->Destroy();
    GeneratedRoomActors.Empty();
    if(ActivePlayer) ActivePlayer->SetActorLocation(FVector(0,0,110));
    ActiveMission=nullptr;
}