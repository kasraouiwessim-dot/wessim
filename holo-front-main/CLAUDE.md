# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is the **Holograph Frontend** - a modern React SPA built with Lovable for the GraphRAG B2B platform. It serves as the user-facing interface for Holograph's knowledge graph technology, providing a professional landing page and future integration points for interactive GraphRAG features.

## Core Architecture

### Technology Stack
- **Vite** - Build tool with hot module replacement and optimized bundling
- **React 18** with TypeScript for type-safe component development
- **shadcn/ui** - Complete design system with 50+ pre-built components
- **Tailwind CSS** - Utility-first CSS with custom theme configuration
- **React Query** - Server state management and API integration
- **React Router** - Client-side routing and navigation

### Key Design Patterns
- **Component-first architecture** using shadcn/ui primitives
- **TypeScript strict mode** for compile-time error prevention
- **Responsive-first design** with Tailwind breakpoints
- **Modern React patterns** with hooks and functional components

## Development Commands

### Essential Commands
```bash
# Development server (runs on port 8080)
npm run dev

# Production build
npm run build

# Development build (for debugging)
npm run build:dev

# Lint code for errors and style issues
npm run lint

# Preview production build locally
npm run preview
```

### Dependency Management
```bash
# Install all dependencies
npm install

# Add new dependency
npm install <package-name>

# Update dependencies
npm update
```

## Project Structure

### Source Organization
```
src/
├── pages/           # Main application pages
│   ├── Index.tsx    # Landing page with GraphRAG value proposition
│   └── NotFound.tsx # 404 error page
├── components/ui/   # Complete shadcn/ui component library
├── hooks/           # Custom React hooks (mobile detection, toast)
├── lib/             # Utility functions and configurations
└── App.tsx          # Root application component with providers
```

### Key Configuration Files
- `vite.config.ts` - Vite configuration with path aliases and plugins
- `tailwind.config.ts` - Custom theme colors and design tokens
- `components.json` - shadcn/ui configuration for component generation
- `tsconfig.json` - TypeScript compiler configuration

## Component Architecture

### shadcn/ui Integration
This project uses the complete shadcn/ui component library providing:
- **Form Components**: Input, Select, Checkbox, Radio, Switch
- **Feedback Components**: Alert, Toast, Progress, Skeleton
- **Layout Components**: Card, Sheet, Dialog, Popover, Tooltip
- **Navigation Components**: Tabs, Menubar, Breadcrumb, Pagination
- **Data Display**: Table, Badge, Avatar, Calendar, Chart

### Custom Components
- All custom components should extend shadcn/ui primitives
- Use the established design tokens from Tailwind config
- Follow the component patterns established in `/src/components/ui/`

## API Integration Patterns

### Backend Connection
The frontend is designed to integrate with the Holograph FastAPI backend:
- **Backend URL**: `http://localhost:8000`
- **Authentication**: JWT token-based auth
- **API Endpoints**: GraphRAG operations, entity search, Q&A

### Recommended Integration
```typescript
// Use React Query for API calls
import { useQuery, useMutation } from '@tanstack/react-query';

// Example API integration pattern
const useGraphRagQuery = (question: string) => {
  return useQuery({
    queryKey: ['graphrag', question],
    queryFn: () => fetch('/api/v1/graphrag/question', {
      method: 'POST',
      headers: { 'Authorization': `Bearer ${token}` },
      body: JSON.stringify({ question })
    }).then(res => res.json())
  });
};
```

## Current Features

### Landing Page (Index.tsx)
- **Hero Section**: GraphRAG value proposition with key statistics
- **Features**: Comparison with traditional RAG highlighting quality and traceability
- **Target Industries**: Finance, Industry, Health, Startups
- **Demo Section**: Placeholder for future interactive GraphRAG demo
- **Professional Design**: Modern gradient backgrounds and responsive layout

### Design System
- **Color Scheme**: Primary/secondary/accent colors with semantic variants
- **Typography**: Responsive text scaling with proper hierarchy
- **Components**: Consistent spacing, shadows, and hover states
- **Accessibility**: Proper ARIA labels and keyboard navigation

## Development Guidelines

### Adding New Features
1. **Create components** in appropriate directories following existing patterns
2. **Use TypeScript** with proper type definitions for all props and state
3. **Leverage shadcn/ui** components instead of building custom UI elements
4. **Follow responsive design** principles with mobile-first approach

### Integration with Backend
1. **Set up API client** using React Query for caching and error handling
2. **Implement authentication** flow with JWT token management
3. **Add error boundaries** for graceful error handling
4. **Use loading states** and skeleton components during API calls

### Code Quality
- **ESLint configuration** enforces React best practices and TypeScript rules
- **Prettier integration** for consistent code formatting
- **Type safety** required for all components and API interactions
- **Component testing** recommended using React Testing Library

## Deployment & Build

### Lovable Integration
This project is integrated with Lovable platform:
- **Live URL**: Available through Lovable project dashboard
- **Auto-deployment**: Changes pushed to main branch auto-deploy
- **Custom domains**: Can be configured through Lovable settings

### Production Build
```bash
# Create optimized production build
npm run build

# Outputs to /dist directory
# Includes tree-shaking, minification, and asset optimization
```

## Future Development Roadmap

### Immediate Next Steps
1. **Authentication Integration** - Connect to FastAPI JWT auth system
2. **Interactive Chat** - Implement Q&A interface with GraphRAG backend
3. **Graph Visualization** - Add interactive knowledge graph display
4. **Entity Search** - Build entity exploration interface

### Advanced Features
1. **Real-time Updates** - WebSocket integration for live graph updates
2. **Document Upload** - File upload interface for new documents
3. **Analytics Dashboard** - Usage metrics and graph statistics
4. **Multi-tenancy** - Support for multiple client organizations

This frontend provides a solid foundation for Holograph's GraphRAG platform with modern tooling, professional design, and clear integration paths for backend functionality.