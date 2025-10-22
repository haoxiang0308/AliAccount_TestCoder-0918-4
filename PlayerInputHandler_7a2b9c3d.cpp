// Fill out your copyright notice in the Description page of Project Settings.

#include "PlayerInputHandler_7a2b9c3d.h"
#include "Engine/Engine.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/Character.h"

// Sets default values
APlayerInputHandler_7a2b9c3d::APlayerInputHandler_7a2b9c3d()
{
 	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void APlayerInputHandler_7a2b9c3d::BeginPlay()
{
	Super::BeginPlay();
	
	// Enable input for this character
	if (APlayerController* PC = Cast<APlayerController>(GetController()))
	{
		PC->Possess(this);
		SetupPlayerInputComponent(PC->InputComponent);
	}
}

// Called every frame
void APlayerInputHandler_7a2b9c3d::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

}

// Called to bind functionality to input
void APlayerInputHandler_7a2b9c3d::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	Super::SetupPlayerInputComponent(PlayerInputComponent);
	
	// Bind movement input
	PlayerInputComponent->BindAxis("MoveForward", this, &APlayerInputHandler_7a2b9c3d::MoveForward);
	PlayerInputComponent->BindAxis("MoveRight", this, &APlayerInputHandler_7a2b9c3d::MoveRight);
	
	// Bind action input
	PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler_7a2b9c3d::StartJump);
	PlayerInputComponent->BindAction("Jump", IE_Released, this, &APlayerInputHandler_7a2b9c3d::StopJump);
}

void APlayerInputHandler_7a2b9c3d::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the forward direction
		AddMovementInput(GetActorForwardVector(), Value);
	}
}

void APlayerInputHandler_7a2b9c3d::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the right direction
		AddMovementInput(GetActorRightVector(), Value);
	}
}

void APlayerInputHandler_7a2b9c3d::StartJump()
{
	bPressedJump = true;
}

void APlayerInputHandler_7a2b9c3d::StopJump()
{
	bPressedJump = false;
}