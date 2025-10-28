import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders title and children correctly', () => {
    const title = 'Test Title';
    const children = 'Test Children';

    render(<MyComponent title={title}>{children}</MyComponent>);

    // Check if the title is rendered
    expect(screen.getByText(title)).toBeInTheDocument();

    // Check if the children are rendered
    expect(screen.getByText(children)).toBeInTheDocument();

    // Check if the component has the correct class
    const component = screen.getByTestId('my-component');
    expect(component).toHaveClass('my-component');
  });

  test('renders different content when props change', () => {
    const title = 'Another Title';
    const children = 'More Children';

    render(<MyComponent title={title}>{children}</MyComponent>);

    expect(screen.getByText(title)).toBeInTheDocument();
    expect(screen.getByText(children)).toBeInTheDocument();
  });
});