#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Character.h"
#include "VirusEXECharacter.generated.h"

UCLASS()
class VIRUSEXE_API AVirusEXECharacter : public ACharacter
{
    GENERATED_BODY()
public:
    AVirusEXECharacter();
    virtual void SetupPlayerInputComponent(UInputComponent* PlayerInputComponent) override;
    void SetInteractionEnabled(bool bEnabled);
    void SetMouseSensitivity(float NewSensitivity) { MouseSensitivity = FMath::Clamp(NewSensitivity,0.1f,4.0f); }
protected:
    virtual void BeginPlay() override;
    void MoveForward(float Value);
    void MoveRight(float Value);
    void LookUp(float Value);
    void Turn(float Value);
    void Interact();
    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category="Camera") class UCameraComponent* FirstPersonCamera;
    UPROPERTY(EditDefaultsOnly, Category="Interaction") float InteractionDistance = 350.0f;
    UPROPERTY(EditAnywhere, Category="Controls") float MouseSensitivity = 1.0f;
    bool bCanInteract = true;
};