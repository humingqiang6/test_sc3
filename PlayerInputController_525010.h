#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "PlayerInputController_525010.generated.h"

/**
 * A PlayerController class that handles player input in Unreal Engine
 */
UCLASS()
class UNREALINPUT_API APlayerInputController : public APlayerController
{
	GENERATED_BODY()

public:
	// Sets default values for this character's properties
	APlayerInputController();

protected:
	// Called when the game starts or when spawned
	virtual void BeginPlay() override;

public:	
	// Called every frame
	virtual void Tick(float DeltaTime) override;

	// Called to bind functionality to input
	virtual void SetupInputComponent() override;

	// Movement input functions
	void MoveForward(float Value);
	void MoveRight(float Value);

	// Look input functions
	void LookUp(float Value);
	void Turn(float Value);

	// Action input functions
	void Jump();
	void Fire();

private:
	// Variables to store input values
	float MoveForwardValue;
	float MoveRightValue;
};