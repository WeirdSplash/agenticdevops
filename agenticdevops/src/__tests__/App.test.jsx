import React from 'react';
import { render, screen } from '@testing-library/react';
import App from '../App';

describe('App Component', () => {
  test('renders title', () => {
    render(<App />);
    const titleElement = screen.getByText(/Agentic DevOps Challenge/i);
    expect(titleElement).toBeInTheDocument();
  });

  test('renders count button', () => {
    render(<App />);
    const button = screen.getByText(/Increment/i);
    expect(button).toBeInTheDocument();
  });
});
