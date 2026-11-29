#include "VirusEXECharacter.h"
#include "Camera/CameraComponent.h"
#include "Components/CapsuleComponent.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "Engine/World.h"
#include "DesktopTerminal.h"
#include "VirusMissionNode.h"

AVirusEXECharacter::AVirusEXECharacter()
{
    PrimaryActorTick.bCanEverTick = false;
    FirstPersonCamera = CreateDefaultSubobject<UCameraComponent>(TEXT("FirstPersonCamera"));
    FirstPersonCamera->SetupAttachment(GetCapsuleComponent());
    FirstPersonCamera->SetRelativeLocation(FVector(0,0,64));
    FirstPersonCamera->bUsePawnControlRotation = true;
    GetCharacterMovement()->MaxWalkSpeed = 340.0f;
    bUseControllerRotationYaw = true;
}
void AVirusEXECharacter::BeginPlay() { Super::BeginPlay(); }
void AVirusEXECharacter::SetupPlayerInputComponent(UInputComponent* Input)
{
    Super::SetupPlayerInputComponent(Input);
    Input->BindAxis("MoveForward", this, &AVirusEXECharacter::MoveForward);
    Input->BindAxis("MoveRight", this, &AVirusEXECharacter::MoveRight);
    Input->BindAxis("LookUp", this, &AVirusEXECharacter::LookUp);
    Input->BindAxis("Turn", this, &AVirusEXECharacter::Turn);
    Input->BindAction("Interact", IE_Pressed, this, &AVirusEXECharacter::Interact);
}
void AVirusEXECharacter::MoveForward(float V) { if (Controller && FMath::Abs(V)>KINDA_SMALL_NUMBER) AddMovementInput(GetActorForwardVector(),V); }
void AVirusEXECharacter::MoveRight(float V) { if (Controller && FMath::Abs(V)>KINDA_SMALL_NUMBER) AddMovementInput(GetActorRightVector(),V); }
void AVirusEXECharacter::LookUp(float V) { AddControllerPitchInput(V*MouseSensitivity); }
void AVirusEXECharacter::Turn(float V) { AddControllerYawInput(V*MouseSensitivity); }
void AVirusEXECharacter::SetInteractionEnabled(bool bEnabled) { bCanInteract = bEnabled; }
void AVirusEXECharacter::Interact()
{
    if (!bCanInteract || !FirstPersonCamera || !GetWorld()) return;
    const FVector Start = FirstPersonCamera->GetComponentLocation();
    const FVector End = Start + FirstPersonCamera->GetForwardVector()*InteractionDistance;
    FHitResult Hit;
    FCollisionQueryParams Params(SCENE_QUERY_STAT(VirusInteract), false, this);
    if (GetWorld()->LineTraceSingleByChannel(Hit,Start,End,ECC_Visibility,Params))
    {
        if (ADesktopTerminal* Terminal = Cast<ADesktopTerminal>(Hit.GetActor())) Terminal->UseTerminal(this);
        else if (AVirusMissionNode* Node = Cast<AVirusMissionNode>(Hit.GetActor())) Node->Activate();
    }
}