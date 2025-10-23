import React from 'react';
import { render, screen } from '@testing-library/react';
import SampleComponent from './SampleComponent';

describe('SampleComponent', () => {
  test('renders title correctly', () => {
    const title = 'Test Title';
    render(<SampleComponent title={title} />);
    
    expect(screen.getByText(title)).toBeInTheDocument();
  });

  test('renders children correctly', () => {
    const children = 'Test Children';
    render(<SampleComponent title="Test">{children}</SampleComponent>);
    
    expect(screen.getByText(children)).toBeInTheDocument();
  });

  test('has correct class name on root element', () => {
    render(<SampleComponent title="Test" />);
    
    const component = screen.getByTestId('sample-component');
    expect(component).toHaveClass('sample-component');
  });
});