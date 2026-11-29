#include "DesktopTerminal.h"
#include "VirusMissionTypes.h"
#include "VirusEXECharacter.h"
#include "VirusMissionDirector.h"
#include "Components/StaticMeshComponent.h"
#include "Components/TextRenderComponent.h"
#include "UObject/ConstructorHelpers.h"
#include "GameFramework/PlayerController.h"
#include "Camera/PlayerCameraManager.h"
#include "Engine/World.h"
#include "TimerManager.h"

ADesktopTerminal::ADesktopTerminal()
{
    PrimaryActorTick.bCanEverTick = false;
    Screen = CreateDefaultSubobject<UStaticMeshComponent>(TEXT("CRTScreen"));
    RootComponent = Screen;
    static ConstructorHelpers::FObjectFinder<UStaticMesh> CubeAsset(TEXT("/Engine/BasicShapes/Cube.Cube"));
    if (CubeAsset.Succeeded()) Screen->SetStaticMesh(CubeAsset.Object);
    Screen->SetRelativeScale3D(FVector(1.4f,0.12f,0.9f));
    Screen->SetCollisionProfileName(TEXT("BlockAll"));
    ScreenText = CreateDefaultSubobject<UTextRenderComponent>(TEXT("DesktopText"));
    ScreenText->SetupAttachment(RootComponent);
    ScreenText->SetRelativeLocation(FVector(0,-65,15));
    ScreenText->SetRelativeRotation(FRotator(0,90,0));
    ScreenText->SetHorizontalAlignment(EHTA_Center);
    ScreenText->SetWorldSize(12);
    HintText = CreateDefaultSubobject<UTextRenderComponent>(TEXT("InteractionHint"));
    HintText->SetupAttachment(RootComponent);
    HintText->SetRelativeLocation(FVector(0,-65,-45));
    HintText->SetRelativeRotation(FRotator(0,90,0));
    HintText->SetHorizontalAlignment(EHTA_Center);
    HintText->SetWorldSize(10);
}
void ADesktopTerminal::BeginPlay()
{
    Super::BeginPlay();
    if(Programs.IsEmpty())
    {
        UVirusMissionData* First=NewObject<UVirusMissionData>(this);
        First->ProgramId=TEXT("NULL_PROCESS");
        First->ProgramName=FText::FromString(TEXT("NULL_PROCESS.exe"));
        First->WorldTitle=FText::FromString(TEXT("THE NULL CORRIDOR"));
        First->RoomCount=7;
        FVirusObjective FirstObjective;
        FirstObjective.Description=FText::FromString(TEXT("Inspect the corrupted signal"));
        FirstObjective.Type=EVirusObjectiveType::Investigate;
        FirstObjective.RequiredProgress=1;
        First->Objectives.Add(FirstObjective);
        FVirusObjective SecondObjective;
        SecondObjective.Description=FText::FromString(TEXT("Restore the relay nodes"));
        SecondObjective.Type=EVirusObjectiveType::RestoreSystems;
        SecondObjective.RequiredProgress=2;
        First->Objectives.Add(SecondObjective);
        FVirusObjective ThirdObjective;
        ThirdObjective.Description=FText::FromString(TEXT("Find the exit"));
        ThirdObjective.Type=EVirusObjectiveType::Escape;
        ThirdObjective.RequiredProgress=1;
        First->Objectives.Add(ThirdObjective);
        Programs.Add(First);

        UVirusMissionData* Second=NewObject<UVirusMissionData>(this);
        Second->ProgramId=TEXT("LOST_ARCHIVE");
        Second->ProgramName=FText::FromString(TEXT("LOST_ARCHIVE.exe"));
        Second->WorldTitle=FText::FromString(TEXT("THE LOST ARCHIVE"));
        Second->RoomCount=10;
        FVirusObjective ArchiveObjective;
        ArchiveObjective.Description=FText::FromString(TEXT("Search the archive"));
        ArchiveObjective.Type=EVirusObjectiveType::Investigate;
        ArchiveObjective.RequiredProgress=1;
        Second->Objectives.Add(ArchiveObjective);
        FVirusObjective ContainObjective;
        ContainObjective.Description=FText::FromString(TEXT("Contain the anomaly"));
        ContainObjective.Type=EVirusObjectiveType::Contain;
        ContainObjective.RequiredProgress=1;
        Second->Objectives.Add(ContainObjective);
        Programs.Add(Second);
    }
    ScreenText->SetText(FText::FromString(TEXT("VIRUS.EXE  //  DESKTOP\n\nA new program is installing...")));
    HintText->SetText(FText::FromString(TEXT("[E] CHECK COMPUTER")));
    GetWorldTimerManager().SetTimerForNextTick(this,&ADesktopTerminal::InstallNextProgram);
}
void ADesktopTerminal::SetStatus(const FText& Text) { if (ScreenText) ScreenText->SetText(Text); }
void ADesktopTerminal::InstallNextProgram()
{
    if (Programs.IsEmpty()) return;
    UVirusMissionData* Program=Programs[NextProgramIndex % Programs.Num()];
    ++NextProgramIndex;
    if (!Program) return;
    InstalledPrograms.Add(Program->ProgramId);
    SetStatus(FText::Format(NSLOCTEXT("VirusExe","Installed","INSTALLATION COMPLETE\n\n{0}\n\nA program appeared without permission."),Program->ProgramName));
}
void ADesktopTerminal::UseTerminal(AVirusEXECharacter* User)
{
    if (!User || Programs.IsEmpty()) return;
    if (bInsideProgram) { ReturnToDesktop(User); return; }
    for (UVirusMissionData* Program : Programs)
        if (Program && InstalledPrograms.Contains(Program->ProgramId)) { LaunchProgram(User,Program); return; }
    InstallNextProgram();
}
void ADesktopTerminal::LaunchProgram(AVirusEXECharacter* User, UVirusMissionData* Program)
{
    if (!User || !Program) return;
    InstalledPrograms.Remove(Program->ProgramId);
    bInsideProgram=true;
    User->SetInteractionEnabled(false);
    APlayerController* PC=Cast<APlayerController>(User->GetController());
    if (!PC) { User->SetInteractionEnabled(true); bInsideProgram=false; return; }
    PC->PlayerCameraManager->StartCameraFade(0,1,0.65f,FLinearColor::Black,false,true);
    FTimerHandle FadeHandle;
    FTimerDelegate FadeDelegate=FTimerDelegate::CreateLambda([this,User,Program,PC]()
    {
        if (!IsValid(this) || !IsValid(User) || !IsValid(Program)) return;
        AVirusMissionDirector* Director=GetWorld()->SpawnActor<AVirusMissionDirector>();
        if (Director) Director->BeginMission(Program,User);
        PC->PlayerCameraManager->StartCameraFade(1,0,1.1f,FLinearColor::Black,false,true);
        User->SetInteractionEnabled(true);
    });
    GetWorldTimerManager().SetTimer(FadeHandle,FadeDelegate,0.7f,false);
}
void ADesktopTerminal::ReturnToDesktop(AVirusEXECharacter* User)
{
    if (!User) return;
    bInsideProgram=false;
    User->SetInteractionEnabled(true);
    SetStatus(FText::FromString(TEXT("VIRUS.EXE  //  DESKTOP\n\nThe program closed.\nSomething else is installing...")));
    InstallNextProgram();
}