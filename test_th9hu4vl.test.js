import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders title and description correctly', () => {
    const title = 'Test Title';
    const description = 'Test Description';
    
    render(<MyComponent title={title} description={description} />);
    
    expect(screen.getByText(title)).toBeInTheDocument();
    expect(screen.getByText(description)).toBeInTheDocument();
  });

  test('renders without crashing with empty props', () => {
    render(<MyComponent />);
    
    // Check that no errors occur when props are not provided
    expect(screen.getByRole('generic', { class: 'my-component' })).toBeInTheDocument();
  });

  test('displays correct heading level', () => {
    const title = 'Sample Title';
    render(<MyComponent title={title} description="Sample description" />);
    
    const heading = screen.getByText(title);
    expect(heading.tagName).toBe('H1');
  });
});