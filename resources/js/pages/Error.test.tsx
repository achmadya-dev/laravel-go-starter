import { render, screen } from '@testing-library/react';
import { describe, expect, it } from 'vitest';
import ErrorPage from './Error';

describe('Error page', () => {
    it('renders the HTTP status code and message', () => {
        render(<ErrorPage error={{ status: 404, message: 'Page not found' }} />);

        expect(screen.getByText('404')).toBeInTheDocument();
        expect(screen.getByText('Page not found')).toBeInTheDocument();
    });
});
