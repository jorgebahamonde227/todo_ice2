import { render, screen } from '@testing-library/react';

import App from './App';

describe('App', () => {
  it('renders the MVP landing content', () => {
    render(<App />);

    expect(screen.getByRole('heading', { name: /ice task manager/i })).toBeInTheDocument();
    expect(
      screen.getByText(/prioriza tareas con impacto, confianza y facilidad/i)
    ).toBeInTheDocument();
    expect(screen.getByRole('button', { name: /nueva tarea/i })).toBeDisabled();
    expect(screen.getByRole('heading', { name: /base del mvp lista/i })).toBeInTheDocument();
  });
});
