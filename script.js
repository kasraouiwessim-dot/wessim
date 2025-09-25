// Simple Dynamic Background
class DynamicBackground {
    constructor(canvasId) {
        this.canvas = document.getElementById(canvasId);
        this.ctx = this.canvas.getContext('2d');
        this.nodes = [];
        this.edges = [];
        this.particles = [];
        this.animationId = null;
        this.time = 0;
        
        this.init();
    }
    
    init() {
        this.resizeCanvas();
        this.generateGraph();
        this.generateParticles();
        this.animate();
        
        window.addEventListener('resize', () => this.resizeCanvas());
    }
    
    resizeCanvas() {
        this.canvas.width = window.innerWidth;
        this.canvas.height = window.innerHeight;
    }
    
    generateGraph() {
        // Disable static graph layer (keep only moving particles)
        this.nodes = [];
        this.edges = [];
    }

    generateParticles() {
        this.particles = [];
        const particleCount = 110;
        for (let i = 0; i < particleCount; i++) {
            const palette = ['#FF7A00', '#FF9442', '#FFB770'];
            const color = palette[Math.floor(Math.random() * palette.length)];
            this.particles.push({
                x: Math.random(),
                y: Math.random(),
                vx: (Math.random() - 0.5) * 0.0008,
                vy: (Math.random() - 0.5) * 0.0008,
                size: 1.8 + Math.random() * 2.7,
                color,
                visible: false, // Start invisible
                revealDelay: Math.random() * 2000 // Random delay 0-2s
            });
        }
        this.startTime = Date.now();
    }
    
    animate() {
        this.time += 0.008;
        
        this.ctx.clearRect(0, 0, this.canvas.width, this.canvas.height);
        
        // Particles layer (background)
        this.updateAndDrawParticles();

        // (Static graph disabled)
        
        this.animationId = requestAnimationFrame(() => this.animate());
    }
    
    updateAndDrawParticles() {
        const w = this.canvas.width;
        const h = this.canvas.height;
        const elapsed = Date.now() - this.startTime;
        
        // Update positions and reveal particles one by one
        this.particles.forEach(p => {
            p.x += p.vx;
            p.y += p.vy;
            // wrap around
            if (p.x < 0) p.x += 1; if (p.x > 1) p.x -= 1;
            if (p.y < 0) p.y += 1; if (p.y > 1) p.y -= 1;
            
            // Reveal particle when its time comes
            if (!p.visible && elapsed > p.revealDelay) {
                p.visible = true;
            }
        });

        // Optional light linking between close particles (only visible ones)
        const maxDist = Math.min(w, h) * 0.11;
        this.ctx.lineWidth = 1.0;
        this.ctx.strokeStyle = '#FF7A0026';
        for (let i = 0; i < this.particles.length; i++) {
            for (let j = i + 1; j < this.particles.length; j++) {
                const p1 = this.particles[i];
                const p2 = this.particles[j];
                if (!p1.visible || !p2.visible) continue;
                
                const dx = (p1.x - p2.x) * w;
                const dy = (p1.y - p2.y) * h;
                const d = Math.hypot(dx, dy);
                if (d < maxDist) {
                    this.ctx.beginPath();
                    this.ctx.moveTo(p1.x * w, p1.y * h);
                    this.ctx.lineTo(p2.x * w, p2.y * h);
                    this.ctx.stroke();
                }
            }
        }

        // Draw only visible particles
        this.particles.forEach(p => {
            if (!p.visible) return;
            
            const x = p.x * w;
            const y = p.y * h;
            const r = p.size;
            this.ctx.fillStyle = p.color + '55';
            this.ctx.beginPath();
            this.ctx.arc(x, y, r, 0, Math.PI * 2);
            this.ctx.fill();
        });
    }
    
    drawEdge(edge) {
        const fromNode = this.nodes.find(n => n.id === edge.from);
        const toNode = this.nodes.find(n => n.id === edge.to);
        
        if (!fromNode || !toNode) return;
        
        const fromX = fromNode.x * this.canvas.width;
        const fromY = fromNode.y * this.canvas.height;
        const toX = toNode.x * this.canvas.width;
        const toY = toNode.y * this.canvas.height;
        
        this.ctx.strokeStyle = edge.color + (edge.active ? '30' : '15');
        this.ctx.lineWidth = edge.active ? 1.2 : 0.8;
        this.ctx.beginPath();
        
        if (edge.active) {
            // Smooth curved lines
            const controlX = (fromX + toX) / 2 + (toY - fromY) * 0.1;
            const controlY = (fromY + toY) / 2 - (toX - fromX) * 0.1;
            this.ctx.moveTo(fromX, fromY);
            this.ctx.quadraticCurveTo(controlX, controlY, toX, toY);
        } else {
            this.ctx.moveTo(fromX, fromY);
            this.ctx.lineTo(toX, toY);
        }
        
        this.ctx.stroke();
    }
    
    drawNode(node) {
        const x = node.x * this.canvas.width;
        const y = node.y * this.canvas.height;
        const radius = node.size * (1 + Math.sin(this.time * 1.5) * 0.2);
        
        if (node.active) {
            // Glow effect
            this.ctx.fillStyle = node.color + '10';
            this.ctx.beginPath();
            this.ctx.arc(x, y, radius * 2, 0, Math.PI * 2);
            this.ctx.fill();
        }
        
        // Main node
        this.ctx.fillStyle = node.color + (node.active ? '60' : '30');
        this.ctx.beginPath();
        this.ctx.arc(x, y, radius, 0, Math.PI * 2);
        this.ctx.fill();
        
        // Border
        this.ctx.strokeStyle = node.color;
        this.ctx.lineWidth = 1;
        this.ctx.stroke();
    }
    
    destroy() {
        if (this.animationId) {
            cancelAnimationFrame(this.animationId);
        }
    }
}

// Initialize
document.addEventListener('DOMContentLoaded', function() {
    new DynamicBackground('heroCanvas');
    new DynamicBackground('whyCanvas');
    // Navbar fade on scroll
    const navbar = document.querySelector('.navbar');
    const onScroll = () => {
        if (window.scrollY > 10) navbar.classList.add('scrolled');
        else navbar.classList.remove('scrolled');
    };
    window.addEventListener('scroll', onScroll);
    onScroll();

    // Reveal hero content after particles finish appearing
    const intro = document.getElementById('intro');
    if (intro) {
                setTimeout(() => {
            intro.remove();
            const heroContent = document.querySelector('.hero-content');
            if (heroContent) {
                heroContent.classList.add('reveal');
                // Activate text animations
                const heroLine = document.querySelector('.hero-line');
                const heroHighlight = document.querySelector('.hero-highlight');
                if (heroLine) heroLine.style.animationPlayState = 'running';
                if (heroHighlight) heroHighlight.style.animationPlayState = 'running';
            }
        }, 2500); // Wait for all particles to appear
    }

    // Why Holograph reveal animations
    (function(){
        // all elements we want to stagger/reveal (headline, paragraphs, glitch spans...)
        const nodes = document.querySelectorAll('.why-holograph [data-delay]');
        nodes.forEach(el => {
            const raw = el.getAttribute('data-delay') || "0";
            // if user specified seconds as number like "0.4" -> convert to "0.4s"
            const delay = raw.toString().trim().endsWith('s') ? raw : (parseFloat(raw) + 's');
            el.style.setProperty('--delay', delay);

            // for glitch pseudo-elements: set data-text attribute to match textContent (keeps pseudo layers accurate)
            if (el.classList.contains('glitch') || el.classList.contains('glitch-slice')) {
                // use trimmed text, but keep inner HTML for strong/emph? fallback: use textContent
                el.setAttribute('data-text', el.textContent.trim());
            }
        });

        // optional: progressive reveal for elements without data-delay (fallback)
        const defaultReveal = document.querySelectorAll('.why-holograph .line:not([data-delay])');
        defaultReveal.forEach((el, i) => {
            el.style.setProperty('--delay', (0.2 + i * 0.08) + 's');
        });
    })();

});

// Cleanup on page unload
window.addEventListener('beforeunload', () => {
    // Cleanup handled by destroy method
});