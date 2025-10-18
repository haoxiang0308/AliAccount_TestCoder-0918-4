#include "PlayerInputComponent_rv3rs07slbxgks7r.h"

// Sets default values for this character's properties
APlayerInputComponent_rv3rs07slbxgks7r::APlayerInputComponent_rv3rs07slbxgks7r()
{
    // Set this character to call Tick() every frame. You can turn this off to improve performance if you don't need it.
    PrimaryActorTick.bCanEverTick = true;

    // Create the Spring Arm component for camera control
    SpringArm = CreateDefaultSubobject<USpringArmComponent>(TEXT("SpringArm"));
    SpringArm->SetupAttachment(RootComponent);
    SpringArm->bUsePawnControlRotation = true;

    // Create the Camera component
    Camera = CreateDefaultSubobject<UCameraComponent>(TEXT("Camera"));
    Camera->SetupAttachment(SpringArm);

    // Enable character to receive push from physics
    GetCharacterMovement()->bOrientRotationToMovement = true;
    GetCharacterMovement()->RotationRate = FRotator(0.0f, 640.0f, 0.0f);
}

// Called when the game starts or when spawned
void APlayerInputComponent_rv3rs07slbxgks7r::BeginPlay()
{
    Super::BeginPlay();
}

// Called every frame
void APlayerInputComponent_rv3rs07slbxgks7r::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
}

// Called to bind functionality to input
void APlayerInputComponent_rv3rs07slbxgks7r::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
    Super::SetupPlayerInputComponent(PlayerInputComponent);

    if (PlayerInputComponent)
    {
        // Bind axis mappings
        PlayerInputComponent->BindAxis("MoveForward", this, &APlayerInputComponent_rv3rs07slbxgks7r::MoveForward);
        PlayerInputComponent->BindAxis("MoveRight", this, &APlayerInputComponent_rv3rs07slbxgks7r::MoveRight);
        PlayerInputComponent->BindAxis("LookUp", this, &APlayerInputComponent_rv3rs07slbxgks7r::LookUp);
        PlayerInputComponent->BindAxis("Turn", this, &APlayerInputComponent_rv3rs07slbxgks7r::Turn);

        // Bind action mappings
        PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &ACharacter::Jump);
        PlayerInputComponent->BindAction("Jump", IE_Released, this, &ACharacter::StopJumping);
        PlayerInputComponent->BindAction("Crouch", IE_Pressed, this, &APlayerInputComponent_rv3rs07slbxgks7r::BeginCrouch);
        PlayerInputComponent->BindAction("Crouch", IE_Released, this, &APlayerInputComponent_rv3rs07slbxgks7r::EndCrouch);
        PlayerInputComponent->BindAction("Sprint", IE_Pressed, this, &APlayerInputComponent_rv3rs07slbxgks7r::StartSprint);
        PlayerInputComponent->BindAction("Sprint", IE_Released, this, &APlayerInputComponent_rv3rs07slbxgks7r::StopSprint);
    }
}

void APlayerInputComponent_rv3rs07slbxgks7r::MoveForward(float Value)
{
    if (Value != 0.0f)
    {
        // Add movement in the forward direction
        AddMovementInput(GetActorForwardVector(), Value);
    }
}

void APlayerInputComponent_rv3rs07slbxgks7r::MoveRight(float Value)
{
    if (Value != 0.0f)
    {
        // Add movement in the right direction
        AddMovementInput(GetActorRightVector(), Value);
    }
}

void APlayerInputComponent_rv3rs07slbxgks7r::LookUp(float Value)
{
    if (Value != 0.0f)
    {
        // Add look up/down input to the controller
        AddControllerPitchInput(Value);
    }
}

void APlayerInputComponent_rv3rs07slbxgks7r::Turn(float Value)
{
    if (Value != 0.0f)
    {
        // Add turn input to the controller
        AddControllerYawInput(Value);
    }
}

void APlayerInputComponent_rv3rs07slbxgks7r::StartSprint()
{
    GetCharacterMovement()->MaxWalkSpeed = 1200.0f; // Increase speed when sprinting
}

void APlayerInputComponent_rv3rs07slbxgks7r::StopSprint()
{
    GetCharacterMovement()->MaxWalkSpeed = 600.0f; // Return to normal speed
}

void APlayerInputComponent_rv3rs07slbxgks7r::BeginCrouch()
{
    Crouch();
}

void APlayerInputComponent_rv3rs07slbxgks7r::EndCrouch()
{
    UnCrouch();
}