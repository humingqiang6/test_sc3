// Fill out your copyright notice in the Description page of Project Settings.

#include "PlayerInputController_525010.h"

APlayerInputController::APlayerInputController()
{
	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
 PrimaryActorTick.bCanEverTick = true;
}

void APlayerInputController::BeginPlay()
{
	Super::BeginPlay();
	
}

void APlayerInputController::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

}

void APlayerInputController::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Bind movement actions
	InputComponent->BindAxis("MoveForward", this, &APlayerInputController::MoveForward);
	InputComponent->BindAxis("MoveRight", this, &APlayerInputController::MoveRight);

	// Bind look actions
	InputComponent->BindAxis("LookUp", this, &APlayerInputController::LookUp);
	InputComponent->BindAxis("Turn", this, &APlayerInputController::Turn);

	// Bind action inputs
	InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputController::Jump);
	InputComponent->BindAction("Fire", IE_Pressed, this, &APlayerInputController::Fire);
}

void APlayerInputController::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Add forward movement logic here
		MoveForwardValue = Value;
		// Example: AddMovementInput(GetActorForwardVector(), Value);
	}
}

void APlayerInputController::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		// Add right movement logic here
		MoveRightValue = Value;
		// Example: AddMovementInput(GetActorRightVector(), Value);
	}
}

void APlayerInputController::LookUp(float Value)
{
	if (Value != 0.0f)
	{
		// Add look up/down logic here
		AddControllerPitchInput(Value);
	}
}

void APlayerInputController::Turn(float Value)
{
	if (Value != 0.0f)
	{
		// Add turn logic here
		AddControllerYawInput(Value);
	}
}

void APlayerInputController::Jump()
{
	// Add jump logic here
	// Example: GetCharacter()->Jump();
}

void APlayerInputController::Fire()
{
	// Add fire logic here
	// Example: Implement shooting functionality
}