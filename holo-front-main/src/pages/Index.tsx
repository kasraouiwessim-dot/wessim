import React, { useState } from "react";
import { motion, useScroll, useTransform } from "framer-motion";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Textarea } from "@/components/ui/textarea";
import { Checkbox } from "@/components/ui/checkbox";
import { Label } from "@/components/ui/label";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";
import { Accordion, AccordionContent, AccordionItem, AccordionTrigger } from "@/components/ui/accordion";
import { 
  MessageSquare, 
  Shield, 
  Database, 
  Network, 
  Bot, 
  CheckCircle2, 
  Zap, 
  Target, 
  GitBranch,
  Mail,
  Phone,
  Calendar,
  ArrowRight,
  Play,
  Star,
  Users,
  BarChart3,
  Globe,
  Lock,
  ChevronDown
} from "lucide-react";
import { useToast } from "@/hooks/use-toast";

export default function Index() {
  const { toast } = useToast();
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [isNewsletterSubmitting, setIsNewsletterSubmitting] = useState(false);
  const [calendlyLoaded, setCalendlyLoaded] = useState(false);

  // Form submission handler
  const handleSubmit = async (e: React.FormEvent<HTMLFormElement>) => {
    e.preventDefault();
    setIsSubmitting(true);

    const formData = new FormData(e.currentTarget);
    const honeypot = formData.get("website");
    
    if (honeypot) {
      toast({
        title: "Erreur",
        description: "Spam détecté",
        variant: "destructive",
      });
      setIsSubmitting(false);
      return;
    }

    const data = {
      name: formData.get("name"),
      email: formData.get("email"),
      company: formData.get("company"),
      message: formData.get("message"),
    };

    if (import.meta.env.VITE_FORMSPREE_ID) {
      try {
        const response = await fetch(`https://formspree.io/f/${import.meta.env.VITE_FORMSPREE_ID}`, {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
          },
          body: JSON.stringify(data),
        });

        if (response.ok) {
          toast({
            title: "Message envoyé !",
            description: "Nous vous répondrons dans les plus brefs délais.",
          });
          (e.target as HTMLFormElement).reset();
        } else {
          throw new Error("Erreur d'envoi");
        }
      } catch (error) {
        toast({
          title: "Erreur",
          description: "Impossible d'envoyer le message. Veuillez réessayer.",
          variant: "destructive",
        });
      }
    } else {
      toast({
        title: "Configuration manquante",
        description: "VITE_FORMSPREE_ID n'est pas configuré. Message simulé envoyé.",
      });
    }

    setIsSubmitting(false);
  };

  // Newsletter submission handler
  const handleNewsletterSubmit = async (e: React.FormEvent<HTMLFormElement>) => {
    e.preventDefault();
    setIsNewsletterSubmitting(true);

    const formData = new FormData(e.currentTarget);
    const email = formData.get("email");

    if (import.meta.env.VITE_FORMSPREE_ID) {
      try {
        const response = await fetch(`https://formspree.io/f/${import.meta.env.VITE_FORMSPREE_ID}`, {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
          },
          body: JSON.stringify({ email, type: "newsletter" }),
        });

        if (response.ok) {
          toast({
            title: "Inscription réussie !",
            description: "Vous recevrez nos dernières actualités.",
          });
          (e.target as HTMLFormElement).reset();
        } else {
          throw new Error("Erreur d'inscription");
        }
      } catch (error) {
        toast({
          title: "Erreur",
          description: "Impossible de s'inscrire. Veuillez réessayer.",
          variant: "destructive",
        });
      }
    } else {
      toast({
        title: "Inscription simulée",
        description: "Vous êtes maintenant inscrit à notre newsletter !",
      });
    }

    setIsNewsletterSubmitting(false);
  };

  return (
    <div className="min-h-screen bg-white">
      {/* Header */}
      <header className="fixed top-0 left-0 right-0 z-50 bg-white/80 backdrop-blur-md border-b border-gray-100">
        <div className="container mx-auto px-4 py-4">
          <div className="flex items-center justify-between">
            <div className="flex items-center space-x-2">
              <img src="/logo2.png" alt="Holograph" className="h-8 w-auto" />
              <span className="text-xl font-bold text-gray-900">Holograph</span>
            </div>
            <nav className="hidden md:flex items-center space-x-8">
              <a href="#features" className="text-gray-600 hover:text-violet-600 transition-colors">Pourquoi Holograph</a>
              <a href="#how-it-works" className="text-gray-600 hover:text-violet-600 transition-colors">Comment ça marche</a>
              <a href="#demo" className="text-gray-600 hover:text-violet-600 transition-colors">Démo</a>
              <a href="#booking" className="text-gray-600 hover:text-violet-600 transition-colors">Contact</a>
            </nav>
            <Button asChild className="bg-violet-600 hover:bg-violet-700">
              <a href="#booking">Planifier une démo</a>
            </Button>
          </div>
        </div>
      </header>

      {/* Hero Section */}
      <section className="relative min-h-screen flex items-center justify-center overflow-hidden bg-gradient-to-br from-violet-50 via-white to-purple-50">
        {/* Animated background particles */}
        <div className="absolute inset-0">
          {[...Array(30)].map((_, i) => (
            <motion.div
              key={i}
              className="absolute w-1 h-1 bg-violet-400 rounded-full opacity-20"
              style={{
                left: `${Math.random() * 100}%`,
                top: `${Math.random() * 100}%`,
              }}
              animate={{
                y: [0, -20, 0],
                opacity: [0.2, 0.8, 0.2],
              }}
              transition={{
                duration: 3 + Math.random() * 2,
                repeat: Infinity,
                delay: Math.random() * 2,
              }}
            />
          ))}
        </div>

        {/* Animated lines */}
        <div className="absolute inset-0">
          {[...Array(8)].map((_, i) => (
            <motion.line
              key={i}
              x1={`${Math.random() * 100}%`}
              y1={`${Math.random() * 100}%`}
              x2={`${Math.random() * 100}%`}
              y2={`${Math.random() * 100}%`}
              stroke="url(#gradient)"
              strokeWidth="1"
              opacity="0.1"
              initial={{ pathLength: 0 }}
              animate={{ pathLength: 1 }}
              transition={{ duration: 2, delay: i * 0.2 }}
            />
          ))}
        </div>

        <div className="container mx-auto px-4 text-center relative z-10">
          <motion.div
            initial={{ opacity: 0, y: 30 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.8 }}
            className="max-w-4xl mx-auto"
          >
            <motion.div
              className="inline-flex items-center px-4 py-2 rounded-full bg-violet-100 text-violet-700 text-sm font-medium mb-8"
              initial={{ opacity: 0, scale: 0.8 }}
              animate={{ opacity: 1, scale: 1 }}
              transition={{ duration: 0.6, delay: 0.2 }}
            >
              🚀 Powered by Knowledge Graphs
            </motion.div>

            <h1 className="text-6xl md:text-8xl font-bold mb-8 leading-tight">
              <span className="bg-gradient-to-r from-violet-600 via-purple-600 to-violet-800 bg-clip-text text-transparent">
                Une nouvelle ère commence
              </span>
              <br />
              <span className="text-gray-900">
                l'ère du{" "}
                <span className="relative inline-block">
                  Graph RAG
                  <motion.div
                    className="absolute -bottom-2 left-0 right-0 h-1 bg-gradient-to-r from-violet-400 to-purple-400 rounded-full"
                    initial={{ scaleX: 0 }}
                    animate={{ scaleX: 1 }}
                    transition={{ duration: 1, delay: 1 }}
                  />
                </span>
              </span>
            </h1>

            <motion.blockquote
              className="text-xl md:text-2xl text-gray-600 mb-12 italic max-w-3xl mx-auto"
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.6, delay: 0.4 }}
            >
              "Le RAG avait ses limites. Le Graph RAG les dépasse."
              <br />
              <span className="text-sm text-gray-500 mt-2 block">Théo Maad, CEO d'Holograph</span>
            </motion.blockquote>

            <motion.div
              className="flex flex-col sm:flex-row gap-6 justify-center"
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.6, delay: 0.6 }}
            >
              <motion.div
                whileHover={{ scale: 1.05, boxShadow: "0 0 30px rgba(139, 92, 246, 0.4)" }}
                whileTap={{ scale: 0.95 }}
              >
                <Button size="lg" className="bg-violet-600 hover:bg-violet-700 text-white px-8 py-4 text-lg">
                  <a href="#demo">Découvrir Holograph</a>
                </Button>
              </motion.div>
              <motion.div
                whileHover={{ scale: 1.05 }}
                whileTap={{ scale: 0.95 }}
              >
                <Button size="lg" variant="outline" className="border-violet-600 text-violet-600 hover:bg-violet-50 px-8 py-4 text-lg">
                  <a href="#booking">Planifier une démo</a>
                </Button>
              </motion.div>
            </motion.div>
          </motion.div>
        </div>

        {/* Gradient definition for animated lines */}
        <svg className="absolute inset-0 w-full h-full pointer-events-none">
          <defs>
            <linearGradient id="gradient" x1="0%" y1="0%" x2="100%" y2="100%">
              <stop offset="0%" stopColor="#8B5CF6" stopOpacity="0.3" />
              <stop offset="100%" stopColor="#A855F7" stopOpacity="0.1" />
            </linearGradient>
          </defs>
        </svg>
      </section>

      {/* Why Holograph Section */}
      <section id="features" className="py-24 bg-gradient-to-b from-white via-violet-50/30 to-white relative overflow-hidden">
        <div className="container mx-auto px-4 relative z-10">
          <motion.div
            className="text-center mb-20"
            initial={{ opacity: 0, y: 30 }}
            whileInView={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.8 }}
            viewport={{ once: true }}
          >
            <motion.div
              className="inline-flex items-center px-4 py-2 rounded-full bg-violet-100 text-violet-700 text-sm font-medium mb-6"
              initial={{ opacity: 0, y: 20 }}
              whileInView={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.6 }}
              viewport={{ once: true }}
            >
              🌟 Pourquoi Holograph ?
            </motion.div>
            
            <h2 className="text-5xl md:text-6xl font-bold mb-6 bg-gradient-to-r from-violet-600 to-purple-600 bg-clip-text text-transparent">
              Why Holograph?
            </h2>
            
            <p className="text-xl md:text-2xl text-gray-600 max-w-3xl mx-auto leading-relaxed">
              Holograph transforme votre IA en un assistant fiable, traçable et précis, grâce à la puissance des graphes de connaissances.
            </p>
          </motion.div>

          <div className="grid grid-cols-1 lg:grid-cols-2 gap-12 max-w-6xl mx-auto mb-16">
            {/* Chatbot de meilleure qualité */}
            <motion.div
              className="group"
              initial={{ opacity: 0, x: -50 }}
              whileInView={{ opacity: 1, x: 0 }}
              transition={{ duration: 0.8 }}
              viewport={{ once: true }}
            >
              <div className="p-8 rounded-3xl bg-white/80 backdrop-blur-sm shadow-xl border border-violet-100 hover:border-violet-200 transition-all duration-500 group-hover:shadow-2xl group-hover:-translate-y-2">
                <div className="flex items-start space-x-6">
                  <div className="w-16 h-16 rounded-2xl bg-gradient-to-br from-violet-500 to-purple-600 flex items-center justify-center shadow-lg group-hover:scale-110 transition-all duration-300">
                    <MessageSquare className="h-8 w-8 text-white" />
                  </div>
                  <div className="flex-1">
                    <h3 className="text-2xl font-bold text-gray-900 mb-4">Chatbot de meilleure qualité</h3>
                    <p className="text-gray-600 leading-relaxed mb-6">
                      Holograph améliore l'expérience conversationnelle grâce à un graphe de connaissances structuré.
                      Résultat : des réponses plus cohérentes, plus précises et adaptées au contexte.
                    </p>
                    <ul className="space-y-3">
                      <li className="flex items-start">
                        <CheckCircle2 className="h-5 w-5 text-violet-500 mr-3 mt-0.5 flex-shrink-0" />
                        <span><strong>Moins d'hallucinations</strong> grâce à la structure du graphe</span>
                      </li>
                      <li className="flex items-start">
                        <CheckCircle2 className="h-5 w-5 text-violet-500 mr-3 mt-0.5 flex-shrink-0" />
                        <span><strong>Compréhension contextuelle améliorée</strong> : le graphe relie les concepts</span>
                      </li>
                      <li className="flex items-start">
                        <CheckCircle2 className="h-5 w-5 text-violet-500 mr-3 mt-0.5 flex-shrink-0" />
                        <span><strong>90% de précision et cohérence</strong> : réponses fiables et pertinentes</span>
                      </li>
                    </ul>
                  </div>
                </div>
              </div>
            </motion.div>

            {/* Traçabilité totale */}
            <motion.div
              className="group"
              initial={{ opacity: 0, x: 50 }}
              whileInView={{ opacity: 1, x: 0 }}
              transition={{ duration: 0.8, delay: 0.2 }}
              viewport={{ once: true }}
            >
              <div className="p-8 rounded-3xl bg-white/80 backdrop-blur-sm shadow-xl border border-violet-100 hover:border-violet-200 transition-all duration-500 group-hover:shadow-2xl group-hover:-translate-y-2">
                <div className="flex items-start space-x-6">
                  <div className="w-16 h-16 rounded-2xl bg-gradient-to-br from-violet-500 to-purple-600 flex items-center justify-center shadow-lg group-hover:scale-110 transition-all duration-300">
                    <Shield className="h-8 w-8 text-white" />
                  </div>
                  <div className="flex-1">
                    <h3 className="text-2xl font-bold text-gray-900 mb-4">Traçabilité totale</h3>
                    <p className="text-gray-600 leading-relaxed mb-6">
                      Chaque réponse est traçable et vérifiable dans le graphe.
                      Cela garantit la transparence et facilite la conformité.
                    </p>
                    <ul className="space-y-3">
                      <li className="flex items-start">
                        <CheckCircle2 className="h-5 w-5 text-violet-500 mr-3 mt-0.5 flex-shrink-0" />
                        <span><strong>Réponses reliées au graphe</strong> : chaque information peut être retracée</span>
                      </li>
                      <li className="flex items-start">
                        <CheckCircle2 className="h-5 w-5 text-violet-500 mr-3 mt-0.5 flex-shrink-0" />
                        <span><strong>Sources vérifiables et auditables</strong> : transparence totale</span>
                      </li>
                      <li className="flex items-start">
                        <CheckCircle2 className="h-5 w-5 text-violet-500 mr-3 mt-0.5 flex-shrink-0" />
                        <span><strong>Conforme aux standards</strong> : idéal pour les secteurs réglementés</span>
                      </li>
                    </ul>
                  </div>
                </div>
              </div>
            </motion.div>
          </div>

          {/* Avantages supplémentaires */}
          <motion.div
            className="grid grid-cols-1 md:grid-cols-3 gap-8 max-w-5xl mx-auto"
            initial={{ opacity: 0, y: 30 }}
            whileInView={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.8, delay: 0.4 }}
            viewport={{ once: true }}
          >
            {[
              { icon: Zap, title: "Intégration facile", desc: "Avec vos systèmes existants" },
              { icon: Target, title: "Performances optimisées", desc: "Recherche et génération rapides" },
              { icon: Network, title: "Évolutivité", desc: "Adapté aux grandes bases documentaires" }
            ].map((item, index) => (
              <motion.div
                key={index}
                className="text-center group"
                initial={{ opacity: 0, y: 30 }}
                whileInView={{ opacity: 1, y: 0 }}
                transition={{ duration: 0.6, delay: 0.6 + index * 0.1 }}
                viewport={{ once: true }}
              >
                <div className="p-6 rounded-2xl bg-white/60 backdrop-blur-sm border border-violet-100 hover:bg-white/80 transition-all duration-300 group-hover:shadow-lg group-hover:-translate-y-1">
                  <div className="w-12 h-12 rounded-xl bg-gradient-to-br from-violet-400 to-purple-500 flex items-center justify-center mx-auto mb-4 group-hover:scale-110 transition-transform duration-300">
                    <item.icon className="h-6 w-6 text-white" />
                  </div>
                  <h4 className="font-semibold text-gray-900 mb-2">{item.title}</h4>
                  <p className="text-sm text-gray-600">{item.desc}</p>
                </div>
              </motion.div>
            ))}
          </motion.div>
        </div>
      </section>

      {/* Comment ça marche */}
      <section id="how-it-works" className="py-24 bg-gradient-to-b from-white via-violet-50/20 to-white relative overflow-hidden">
        <div className="container mx-auto px-4 relative z-10">
          <motion.div
            className="text-center mb-20"
            initial={{ opacity: 0, y: 30 }}
            whileInView={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.8 }}
            viewport={{ once: true }}
          >
            <motion.div
              className="inline-flex items-center px-4 py-2 rounded-full bg-violet-100 text-violet-700 text-sm font-medium mb-6"
              initial={{ opacity: 0, y: 20 }}
              whileInView={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.6 }}
              viewport={{ once: true }}
            >
              🔄 Comment ça marche ?
            </motion.div>
            
            <h2 className="text-5xl md:text-6xl font-bold mb-6 bg-gradient-to-r from-violet-600 to-purple-600 bg-clip-text text-transparent">
              De vos documents au chatbot fiable
            </h2>
            
            <p className="text-xl md:text-2xl text-gray-600 max-w-3xl mx-auto leading-relaxed">
              Un processus en 3 étapes pour transformer vos données en intelligence conversationnelle
            </p>
          </motion.div>

          {/* Pipeline visuel */}
          <div className="max-w-6xl mx-auto">
            <div className="grid grid-cols-1 lg:grid-cols-3 gap-12 mb-20">
              {[
                { 
                  icon: Database, 
                  title: "Ingestion & Normalisation", 
                  desc: "Vos documents sont ingérés, analysés et structurés pour créer une base de connaissances cohérente et traçable.",
                  step: "1"
                },
                { 
                  icon: Network, 
                  title: "Graphe de Connaissances", 
                  desc: "Les entités et relations sont extraites pour former un graphe de connaissances navigable et contextualisé.",
                  step: "2"
                },
                { 
                  icon: MessageSquare, 
                  title: "Réponse GraphRAG", 
                  desc: "Le LLM génère des réponses fiables et sourcées en s'appuyant sur le graphe de connaissances.",
                  step: "3"
                }
              ].map((step, index) => (
                <motion.div
                  key={index}
                  className="text-center group relative"
                  initial={{ opacity: 0, y: 40 }}
                  whileInView={{ opacity: 1, y: 0 }}
                  transition={{ duration: 0.8, delay: index * 0.2 }}
                  viewport={{ once: true }}
                >
                  {/* Flèche de connexion */}
                  {index < 2 && (
                    <div className="hidden lg:block absolute top-1/2 -right-6 w-12 h-0.5 bg-gradient-to-r from-violet-400 to-purple-400 transform -translate-y-1/2 z-0" />
                  )}
                  
                  <div className="relative z-10">
                    <div className="relative mb-8">
                      <div className="w-24 h-24 mx-auto rounded-3xl bg-gradient-to-br from-violet-500 to-purple-600 flex items-center justify-center shadow-2xl group-hover:scale-110 transition-all duration-300">
                        <step.icon className="h-12 w-12 text-white" />
                      </div>
                      <div className="absolute -top-2 -right-2 w-8 h-8 bg-violet-400 rounded-full flex items-center justify-center text-white text-sm font-bold">
                        {step.step}
                      </div>
                    </div>
                    <h3 className="text-2xl font-bold text-gray-900 mb-4">{step.title}</h3>
                    <p className="text-gray-600 leading-relaxed">{step.desc}</p>
                  </div>
                </motion.div>
              ))}
            </div>

            {/* Pipeline technique détaillé */}
            <motion.div
              className="mt-20 p-8 rounded-3xl bg-white/60 backdrop-blur-sm border border-violet-100"
              initial={{ opacity: 0, y: 30 }}
              whileInView={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.8, delay: 0.4 }}
              viewport={{ once: true }}
            >
              <div className="text-center mb-8">
                <h3 className="text-2xl font-bold text-gray-900 mb-2">Pipeline technique détaillé</h3>
                <p className="text-gray-600">Les 5 étapes sous-jacentes pour les experts techniques</p>
              </div>
              
              <div className="grid grid-cols-1 md:grid-cols-5 gap-4">
                {[
                  { icon: MessageSquare, title: "Query", desc: "Interface utilisateur" },
                  { icon: Target, title: "Vector Retrieval", desc: "Embeddings + nearest neighbors" },
                  { icon: GitBranch, title: "Hybrid Search", desc: "Vecteurs + fulltext" },
                  { icon: Network, title: "Knowledge Graph", desc: "Entités, relations, Cypher" },
                  { icon: Bot, title: "LLM Generator", desc: "Modèle contraint par contexte" }
                ].map((step, index) => (
                  <motion.div
                    key={index}
                    className="text-center p-4 rounded-2xl bg-white/80 hover:bg-white transition-all duration-300 group"
                    initial={{ opacity: 0, y: 20 }}
                    whileInView={{ opacity: 1, y: 0 }}
                    transition={{ duration: 0.4, delay: 0.5 + index * 0.1 }}
                    viewport={{ once: true }}
                    whileHover={{ y: -4, scale: 1.02 }}
                  >
                    <div className="w-12 h-12 mx-auto rounded-xl bg-gradient-to-br from-violet-400 to-purple-500 flex items-center justify-center mb-3 group-hover:scale-110 transition-transform duration-300">
                      <step.icon className="h-6 w-6 text-white" />
                    </div>
                    <h4 className="font-semibold text-gray-900 mb-1">{step.title}</h4>
                    <p className="text-xs text-gray-600">{step.desc}</p>
                  </motion.div>
                ))}
              </div>
            </motion.div>
          </div>
        </div>
      </section>

      {/* Contact & Booking Section */}
      <section id="booking" className="py-24 bg-gradient-to-b from-white to-violet-50/30">
        <div className="container mx-auto px-4">
          <div className="grid grid-cols-1 lg:grid-cols-2 gap-16 max-w-6xl mx-auto">
            {/* Contact Form */}
            <motion.div
              initial={{ opacity: 0, x: -50 }}
              whileInView={{ opacity: 1, x: 0 }}
              transition={{ duration: 0.8 }}
              viewport={{ once: true }}
            >
              <div className="mb-8">
                <h2 className="text-4xl font-bold text-gray-900 mb-4">Contactez-nous</h2>
                <p className="text-lg text-gray-600">
                  Prêt à transformer votre IA ? Parlons de votre projet.
                </p>
              </div>

              <form onSubmit={handleSubmit} className="space-y-6">
                <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                  <div>
                    <Label htmlFor="name">Nom *</Label>
                    <Input
                      id="name"
                      name="name"
                      required
                      className="mt-1"
                      placeholder="Votre nom"
                    />
                  </div>
                  <div>
                    <Label htmlFor="email">Email *</Label>
                    <Input
                      id="email"
                      name="email"
                      type="email"
                      required
                      className="mt-1"
                      placeholder="votre@email.com"
                    />
                  </div>
                </div>

                <div>
                  <Label htmlFor="company">Entreprise</Label>
                  <Input
                    id="company"
                    name="company"
                    className="mt-1"
                    placeholder="Nom de votre entreprise"
                  />
                </div>

                <div>
                  <Label htmlFor="message">Message *</Label>
                  <Textarea
                    id="message"
                    name="message"
                    required
                    className="mt-1"
                    rows={4}
                    placeholder="Décrivez votre projet..."
                  />
                </div>

                {/* Honeypot field */}
                <div className="hidden">
                  <Label htmlFor="website">Website</Label>
                  <Input id="website" name="website" />
                </div>

                <div className="flex items-start space-x-2">
                  <Checkbox id="consent" required />
                  <Label htmlFor="consent" className="text-sm text-gray-600">
                    J'accepte que Holograph traite mes données personnelles conformément à sa politique de confidentialité.
                  </Label>
                </div>

                <Button
                  type="submit"
                  disabled={isSubmitting}
                  className="w-full bg-violet-600 hover:bg-violet-700"
                >
                  {isSubmitting ? "Envoi en cours..." : "Envoyer le message"}
                </Button>
              </form>

              <div className="mt-8 pt-8 border-t border-gray-200">
                <div className="flex items-center space-x-4 text-gray-600">
                  <Mail className="h-5 w-5" />
                  <a href="mailto:hello@holograph.fr" className="hover:text-violet-600 transition-colors">
                    hello@holograph.fr
                  </a>
                </div>
                <div className="flex items-center space-x-4 text-gray-600 mt-2">
                  <Phone className="h-5 w-5" />
                  <a href="tel:+33783204378" className="hover:text-violet-600 transition-colors">
                    07 83 20 43 78
                  </a>
                </div>
              </div>
            </motion.div>

            {/* Calendly */}
            <motion.div
              initial={{ opacity: 0, x: 50 }}
              whileInView={{ opacity: 1, x: 0 }}
              transition={{ duration: 0.8, delay: 0.2 }}
              viewport={{ once: true }}
            >
              <div className="mb-8">
                <h2 className="text-4xl font-bold text-gray-900 mb-4">Planifiez une démo</h2>
                <p className="text-lg text-gray-600">
                  Découvrez Holograph en 30 minutes avec notre équipe.
                </p>
              </div>

              <div className="bg-white rounded-2xl shadow-xl border border-gray-100 overflow-hidden">
                {!calendlyLoaded && (
                  <div className="h-[640px] flex items-center justify-center bg-gray-50">
                    <div className="text-center">
                      <div className="w-8 h-8 border-4 border-violet-600 border-t-transparent rounded-full animate-spin mx-auto mb-4"></div>
                      <p className="text-gray-600">Chargement du calendrier...</p>
                    </div>
                  </div>
                )}
                <iframe
                  src="https://calendly.com/kasraouiwessim/30min"
                  width="100%"
                  height="640"
                  className={`transition-opacity duration-300 ${calendlyLoaded ? 'opacity-100' : 'opacity-0'}`}
                  onLoad={() => setCalendlyLoaded(true)}
                  title="Calendly Scheduling"
                />
              </div>
            </motion.div>
          </div>
        </div>
      </section>

      {/* Footer */}
      <footer className="bg-gray-900 text-white py-16">
        <div className="container mx-auto px-4">
          <div className="grid grid-cols-1 md:grid-cols-3 gap-8 mb-8">
            <div>
              <div className="flex items-center space-x-2 mb-4">
                <img src="/logo2.png" alt="Holograph" className="h-8 w-auto" />
                <span className="text-xl font-bold">Holograph</span>
              </div>
              <p className="text-gray-400 mb-4">
                Transformez votre IA avec la puissance des graphes de connaissances.
              </p>
            </div>

            <div>
              <h3 className="text-lg font-semibold mb-4">Entreprise</h3>
              <ul className="space-y-2 text-gray-400">
                <li><a href="#features" className="hover:text-white transition-colors">Fonctionnalités</a></li>
                <li><a href="#demo" className="hover:text-white transition-colors">Démo</a></li>
                <li><a href="#about" className="hover:text-white transition-colors">À propos</a></li>
                <li><a href="#news" className="hover:text-white transition-colors">Actualités</a></li>
                <li><a href="#booking" className="hover:text-white transition-colors">Contact</a></li>
                <li><a href="#privacy" className="hover:text-white transition-colors">Confidentialité</a></li>
              </ul>
            </div>

            <div>
              <h3 className="text-lg font-semibold mb-4">Technologies & Suivez-nous</h3>
              <div className="space-y-2 text-gray-400 mb-4">
                <p>GraphRAG • Knowledge Graphs • LLM</p>
              </div>
              <div className="flex space-x-4">
                <a href="#" className="hover:text-white transition-colors">LinkedIn</a>
                <a href="#" className="hover:text-white transition-colors">Twitter</a>
                <a href="mailto:hello@holograph.fr" className="hover:text-white transition-colors">Email</a>
              </div>
            </div>
          </div>

          <div className="border-t border-gray-800 pt-8 text-center text-gray-400">
            <p>&copy; 2024 Holograph. Tous droits réservés.</p>
          </div>
        </div>
      </footer>
    </div>
  );
}

