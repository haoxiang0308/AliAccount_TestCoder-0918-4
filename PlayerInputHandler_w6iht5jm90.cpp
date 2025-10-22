#include "PlayerInputHandler.h"
#include "GameFramework/Character.h"
#include "GameFramework/PlayerController.h"
#include "Components/InputComponent.h"
#include "Engine/World.h"

// Constructor
APlayerInputHandler::APlayerInputHandler()
{
	// APlayerController doesn't have PrimaryActorTick by default
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);
}

// Called to bind functionality to input
void APlayerInputHandler::SetupInputComponent()
{
	Super::SetupInputComponent();

	if (InputComponent)
	{
		// Bind axis mappings
		InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
		InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
		InputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);
		InputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);

		// Bind action mappings
		InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
	}
}

void APlayerInputHandler::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Get the possessed character and pass the input to it
		ACharacter* PossessedCharacter = GetCharacter();
		if (PossessedCharacter)
		{
			PossessedCharacter->AddMovementInput(PossessedCharacter->GetActorForwardVector(), Value);
		}
	}
}

void APlayerInputHandler::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		// Get the possessed character and pass the input to it
		ACharacter* PossessedCharacter = GetCharacter();
		if (PossessedCharacter)
		{
			PossessedCharacter->AddMovementInput(PossessedCharacter->GetActorRightVector(), Value);
		}
	}
}

void APlayerInputHandler::LookUp(float Value)
{
	if (Value != 0.0f)
	{
		// Add look up/down input to the controller
		AddPitchInput(Value);
	}
}

void APlayerInputHandler::Turn(float Value)
{
	if (Value != 0.0f)
	{
		// Add turn input to the controller
		AddYawInput(Value);
	}
}

void APlayerInputHandler::Jump()
{
	// Handle jump functionality by getting the possessed character
	ACharacter* PossessedCharacter = GetCharacter();
	if (PossessedCharacter)
	{
		PossessedCharacter->Jump();
	}
}