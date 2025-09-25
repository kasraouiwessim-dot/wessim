# Holograph GraphRAG Backend

API backend pour la plateforme Holograph GraphRAG.

## 🚀 Démarrage rapide

### 1. Installation des dépendances
```bash
cd backend
npm install
```

### 2. Configuration
```bash
cp env.example .env
# Éditez .env avec vos configurations
```

### 3. Démarrage du serveur
```bash
# Développement
npm run dev

# Production
npm start
```

## 📡 Endpoints API

### Health Check
- `GET /api/health` - Statut du serveur

### GraphRAG
- `POST /api/query` - Requête GraphRAG
- `POST /api/text2cypher` - Conversion texte vers Cypher
- `POST /api/agents/simulate` - Simulation d'agents

## 🔧 Configuration

Variables d'environnement requises :
- `PORT` - Port du serveur (défaut: 3001)
- `FRONTEND_URL` - URL du frontend
- `NEO4J_URI` - URI de la base Neo4j
- `NEO4J_USER` - Utilisateur Neo4j
- `NEO4J_PASSWORD` - Mot de passe Neo4j
- `OPENAI_API_KEY` - Clé API OpenAI

## 🛠️ Technologies

- Express.js
- Neo4j Driver
- OpenAI API
- Rate Limiting
- CORS
- Helmet (sécurité)

