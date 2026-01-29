import React from 'react';
import { render, screen } from '@testing-library/react';
import '@testing-library/jest-dom';
import MyButton from './MyButton';

describe('MyButton', () => {
  test('renders button with default label', () => {
    render(<MyButton />);
    const buttonElement = screen.getByRole('button');
    expect(buttonElement).toHaveTextContent('Click me');
  });

  test('renders button with custom label', () => {
    render(<MyButton label="Submit" />);
    const buttonElement = screen.getByRole('button');
    expect(buttonElement).toHaveTextContent('Submit');
  });

  test('calls onClick handler when clicked', () => {
    const handleClick = jest.fn();
    render(<MyButton onClick={handleClick} />);
    const buttonElement = screen.getByRole('button');
    buttonElement.click();
    expect(handleClick).toHaveBeenCalledTimes(1);
  });

  test('disables button when disabled prop is true', () => {
    render(<MyButton disabled />);
    const buttonElement = screen.getByRole('button');
    expect(buttonElement).toBeDisabled();
  });
});
