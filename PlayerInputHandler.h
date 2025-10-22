#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "PlayerInputHandler.generated.h"

UCLASS()
class APlayerInputHandler : public AActor
{
	GENERATED_BODY()

public:
	// Sets default values for this actor's properties
	APlayerInputHandler();

protected:
	// Called when the game starts or when spawned
	virtual void BeginPlay() override;

public:
	// Called every frame
	virtual void Tick(float DeltaTime) override;

	// Input handling functions
	UFUNCTION(BlueprintCallable, Category = "Input")
	void HandleMoveForward(float Value);

	UFUNCTION(BlueprintCallable, Category = "Input")
	void HandleMoveRight(float Value);

	UFUNCTION(BlueprintCallable, Category = "Input")
	void HandleJump();

	UFUNCTION(BlueprintCallable, Category = "Input")
	void HandleFire();

	// Variables to store input values
	UPROPERTY(BlueprintReadOnly, Category = "Input")
	float MoveForwardInput;

	UPROPERTY(BlueprintReadOnly, Category = "Input")
	float MoveRightInput;

	UPROPERTY(BlueprintReadOnly, Category = "Input")
	bool bIsJumpPressed;

	UPROPERTY(BlueprintReadOnly, Category = "Input")
	bool bIsFirePressed;
};