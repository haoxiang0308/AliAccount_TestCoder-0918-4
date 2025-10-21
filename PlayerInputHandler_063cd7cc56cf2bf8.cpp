// Fill out your copyright notice in the Description page of Project Settings.

#include "PlayerInputHandler_063cd7cc56cf2bf8.h"
#include "Engine/Engine.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/Character.h"

// Sets default values
APlayerInputHandler_063cd7cc56cf2bf8::APlayerInputHandler_063cd7cc56cf2bf8()
{
 	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void APlayerInputHandler_063cd7cc56cf2bf8::BeginPlay()
{
	Super::BeginPlay();
	
	SetupPlayerInputComponent();
}

// Called every frame
void APlayerInputHandler_063cd7cc56cf2bf8::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

	// Handle continuous input actions here
}

// Called to bind functionality to input
void APlayerInputHandler_063cd7cc56cf2bf8::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	Super::SetupPlayerInputComponent(PlayerInputComponent);

	// Bind movement input
	PlayerInputComponent->BindAxis(TEXT("MoveForward"), this, &APlayerInputHandler_063cd7cc56cf2bf8::MoveForward);
	PlayerInputComponent->BindAxis(TEXT("MoveRight"), this, &APlayerInputHandler_063cd7cc56cf2bf8::MoveRight);

	// Bind action input
	PlayerInputComponent->BindAction(TEXT("Jump"), IE_Pressed, this, &APlayerInputHandler_063cd7cc56cf2bf8::StartJump);
	PlayerInputComponent->BindAction(TEXT("Jump"), IE_Released, this, &APlayerInputHandler_063cd7cc56cf2bf8::StopJump);
	
	PlayerInputComponent->BindAction(TEXT("Fire"), IE_Pressed, this, &APlayerInputHandler_063cd7cc56cf2bf8::Fire);
}

void APlayerInputHandler_063cd7cc56cf2bf8::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the forward direction
		AddMovementInput(GetActorForwardVector(), Value);
	}
}

void APlayerInputHandler_063cd7cc56cf2bf8::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the right direction
		AddMovementInput(GetActorRightVector(), Value);
	}
}

void APlayerInputHandler_063cd7cc56cf2bf8::StartJump()
{
	bPressedJump = true;
}

void APlayerInputHandler_063cd7cc56cf2bf8::StopJump()
{
	bPressedJump = false;
}

void APlayerInputHandler_063cd7cc56cf2bf8::Fire()
{
	// Handle firing logic here
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.5f, FColor::Red, TEXT("Fired!"));
	}
}