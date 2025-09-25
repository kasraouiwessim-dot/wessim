import { useLocation } from "react-router-dom";
import { useEffect } from "react";

const NotFound = () => {
  const location = useLocation();

  useEffect(() => {
    console.error("404 Error: User attempted to access non-existent route:", location.pathname);
  }, [location.pathname]);

  return (
    <div className="flex min-h-screen items-center justify-center bg-gradient-to-br from-background via-secondary/40 to-accent/50">
      <div className="text-center px-6 py-10 rounded-2xl border bg-background/70 backdrop-blur max-w-md">
        <h1 className="mb-2 text-7xl font-extrabold text-primary">404</h1>
        <p className="mb-6 text-lg text-muted-foreground">Cette page n’existe pas.</p>
        <a href="/" className="inline-flex items-center px-4 py-2 rounded-md bg-primary text-primary-foreground hover:opacity-90 transition">
          Revenir à l’accueil
        </a>
      </div>
    </div>
  );
};

export default NotFound;
