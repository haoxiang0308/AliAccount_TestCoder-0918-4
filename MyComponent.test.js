import React from 'react';
import { render, screen } from '@testing-library/react';
import '@testing-library/jest-dom';
import MyComponent from './MyComponent'; // Adjust the import path as needed

describe('MyComponent', () => {
  test('renders component correctly', () => {
    render(<MyComponent />);
    
    // Example test - adjust based on your component
    expect(screen.getByText(/hello/i)).toBeInTheDocument();
  });

  test('matches snapshot', () => {
    const { container } = render(<MyComponent />);
    expect(container).toMatchSnapshot();
  });

  test('handles props correctly', () => {
    const testProps = {
      title: 'Test Title',
      description: 'Test Description'
    };
    
    render(<MyComponent title={testProps.title} description={testProps.description} />);
    
    expect(screen.getByText(testProps.title)).toBeInTheDocument();
    expect(screen.getByText(testProps.description)).toBeInTheDocument();
  });
});