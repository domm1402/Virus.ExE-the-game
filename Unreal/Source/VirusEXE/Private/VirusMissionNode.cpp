#include "VirusMissionNode.h"
#include "VirusMissionDirector.h"
#include "Components/StaticMeshComponent.h"
#include "Components/TextRenderComponent.h"
#include "UObject/ConstructorHelpers.h"

AVirusMissionNode::AVirusMissionNode()
{
    PrimaryActorTick.bCanEverTick=false;
    Marker=CreateDefaultSubobject<UStaticMeshComponent>(TEXT("ObjectiveMarker"));
    RootComponent=Marker;
    static ConstructorHelpers::FObjectFinder<UStaticMesh> Cube(TEXT("/Engine/BasicShapes/Cube.Cube"));
    if(Cube.Succeeded()) Marker->SetStaticMesh(Cube.Object);
    Marker->SetRelativeScale3D(FVector(0.45f));
    Marker->SetCollisionProfileName(TEXT("BlockAll"));
    LabelText=CreateDefaultSubobject<UTextRenderComponent>(TEXT("ObjectiveLabel"));
    LabelText->SetupAttachment(RootComponent);
    LabelText->SetRelativeLocation(FVector(0,0,90));
    LabelText->SetWorldSize(36);
    LabelText->SetHorizontalAlignment(EHTA_Center);
}
void AVirusMissionNode::Initialise(AVirusMissionDirector* InDirector, EVirusObjectiveType InType, const FText& Label)
{
    Director=InDirector;
    ObjectiveType=InType;
    if(LabelText) LabelText->SetText(Label);
}
void AVirusMissionNode::Activate()
{
    if(Director) { Director->AddObjectiveProgress(ObjectiveType); Destroy(); }
}