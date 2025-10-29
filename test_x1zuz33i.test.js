import React from 'react';
import { render, screen } from '@testing-library/react';
import SampleComponent from './SampleComponent';

describe('SampleComponent', () => {
  test('renders title and children correctly', () => {
    const title = 'Test Title';
    const children = 'Test Children Content';
    
    render(<SampleComponent title={title}>{children}</SampleComponent>);
    
    // Check that the title is rendered
    expect(screen.getByText(title)).toBeInTheDocument();
    
    // Check that the children content is rendered
    expect(screen.getByText(children)).toBeInTheDocument();
  });

  test('applies the correct class name', () => {
    render(<SampleComponent title="Test">Content</SampleComponent>);
    
    const component = screen.getByRole('generic', { name: /test/i });
    expect(component).toHaveClass('sample-component');
  });

  test('handles empty children gracefully', () => {
    render(<SampleComponent title="Empty Test"></SampleComponent>);
    
    expect(screen.getByText('Empty Test')).toBeInTheDocument();
  });
});