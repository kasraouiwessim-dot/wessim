const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const morgan = require('morgan');
const rateLimit = require('express-rate-limit');
require('dotenv').config();

const app = express();
const PORT = process.env.PORT || 3001;

// Middleware
app.use(helmet());
app.use(cors({
  origin: process.env.FRONTEND_URL || 'http://localhost:5174',
  credentials: true
}));
app.use(morgan('combined'));
app.use(express.json({ limit: '10mb' }));
app.use(express.urlencoded({ extended: true }));

// Rate limiting
const limiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: 100, // limit each IP to 100 requests per windowMs
  message: 'Trop de requêtes depuis cette IP, réessayez plus tard.'
});
app.use('/api/', limiter);

// Routes
app.get('/api/health', (req, res) => {
  res.json({ 
    status: 'OK', 
    timestamp: new Date().toISOString(),
    service: 'Holograph GraphRAG API'
  });
});

// GraphRAG endpoints
app.post('/api/query', async (req, res) => {
  try {
    const { question, context } = req.body;
    
    if (!question) {
      return res.status(400).json({ error: 'Question requise' });
    }

    // Simulation d'une réponse GraphRAG
    const response = {
      answer: `Réponse simulée pour: "${question}"`,
      sources: [
        { id: 'doc1', title: 'Document 1', relevance: 0.95 },
        { id: 'doc2', title: 'Document 2', relevance: 0.87 }
      ],
      confidence: 0.92,
      entities: ['entité1', 'entité2'],
      cypher: `MATCH (n) WHERE n.text CONTAINS '${question}' RETURN n LIMIT 10`,
      timestamp: new Date().toISOString()
    };

    res.json(response);
  } catch (error) {
    console.error('Erreur query:', error);
    res.status(500).json({ error: 'Erreur interne du serveur' });
  }
});

// Text2Cypher endpoint
app.post('/api/text2cypher', async (req, res) => {
  try {
    const { text } = req.body;
    
    if (!text) {
      return res.status(400).json({ error: 'Texte requis' });
    }

    // Simulation de génération Cypher
    const cypher = generateCypher(text);
    
    res.json({ 
      cypher,
      explanation: 'Requête générée automatiquement',
      timestamp: new Date().toISOString()
    });
  } catch (error) {
    console.error('Erreur text2cypher:', error);
    res.status(500).json({ error: 'Erreur interne du serveur' });
  }
});

// Agent simulation endpoint
app.post('/api/agents/simulate', async (req, res) => {
  try {
    const { query } = req.body;
    
    const logs = [
      'Démarrage des agents...',
      'Retriever agent: cherche entités...',
      'Router agent: sélectionne le channel local...',
      'Critic agent: évalue la confiance = 0.93',
      'Generator: génère la réponse finale...',
      'Réponse prête — score de confiance: 93%'
    ];

    // Simulation avec délais
    const responses = [];
    logs.forEach((log, index) => {
      setTimeout(() => {
        responses.push({ log, timestamp: new Date().toISOString() });
      }, index * 500);
    });

    res.json({ 
      logs: responses,
      status: 'simulation_started'
    });
  } catch (error) {
    console.error('Erreur agents:', error);
    res.status(500).json({ error: 'Erreur interne du serveur' });
  }
});

// Helper function to generate Cypher
function generateCypher(text) {
  if (!text || text.trim() === "") return "-- Aucune requête fournie --";

  if (/employ/i.test(text) || /employé|employes|employés/i.test(text)) {
    const projectMatch = text.match(/projet.*?(OpenAI|openai|Open Ai|OpenAI)/i);
    if (projectMatch) {
      return `MATCH (e:Employee)-[:TRAVAILLE_SUR]->(p:Project {name:"OpenAI"})\nRETURN e.name, e.title, p.name`;
    }
    return `MATCH (e:Employee)-[:TRAVAILLE_SUR]->(p:Project)\nRETURN e.name, p.name`;
  }

  return `// Traduction automatique (exemple):\nMATCH (n) WHERE n.name CONTAINS '...'\nRETURN n LIMIT 25`;
}

// Error handling
app.use((err, req, res, next) => {
  console.error(err.stack);
  res.status(500).json({ error: 'Quelque chose s\'est mal passé!' });
});

// 404 handler
app.use('*', (req, res) => {
  res.status(404).json({ error: 'Endpoint non trouvé' });
});

app.listen(PORT, () => {
  console.log(`🚀 Serveur Holograph GraphRAG démarré sur le port ${PORT}`);
  console.log(`📊 Health check: http://localhost:${PORT}/api/health`);
  console.log(`🔗 Frontend URL: ${process.env.FRONTEND_URL || 'http://localhost:5174'}`);
});

