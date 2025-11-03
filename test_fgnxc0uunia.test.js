import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders the component with correct name and age', () => {
    render(<MyComponent name="John" age={25} />);
    
    const nameElement = screen.getByText(/Hello, John!/i);
    const ageElement = screen.getByText(/You are 25 years old./i);
    
    expect(nameElement).toBeInTheDocument();
    expect(ageElement).toBeInTheDocument();
  });

  test('renders different name and age correctly', () => {
    render(<MyComponent name="Jane" age={30} />);
    
    const nameElement = screen.getByText(/Hello, Jane!/i);
    const ageElement = screen.getByText(/You are 30 years old./i);
    
    expect(nameElement).toBeInTheDocument();
    expect(ageElement).toBeInTheDocument();
  });
});