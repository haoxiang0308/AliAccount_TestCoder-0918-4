// Fill out your copyright notice in the Description page of Project Settings.

#include "PlayerInputHandler.h"
#include "Components/StaticMeshComponent.h"
#include "Engine/Engine.h"

// Sets default values
APlayerInputHandler::APlayerInputHandler()
{
 	// Set this actor to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;

	// Initialize input variables
	MoveForwardInput = 0.0f;
	MoveRightInput = 0.0f;
	bIsJumpPressed = false;
	bIsFirePressed = false;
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

// Input handling functions
void APlayerInputHandler::HandleMoveForward(float Value)
{
	MoveForwardInput = Value;
	
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Green, FString::Printf(TEXT("Move Forward: %f"), Value));
	}
}

void APlayerInputHandler::HandleMoveRight(float Value)
{
	MoveRightInput = Value;
	
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Green, FString::Printf(TEXT("Move Right: %f"), Value));
	}
}

void APlayerInputHandler::HandleJump()
{
	bIsJumpPressed = true;
	
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Blue, TEXT("Jump pressed"));
	}
}

void APlayerInputHandler::HandleFire()
{
	bIsFirePressed = true;
	
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Red, TEXT("Fire pressed"));
	}
}