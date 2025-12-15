"""
TruthLens AI - Main Entry Point
Run this file to see the AI Arena in action!
"""

include models.graph_schema;
include walkers.prosecutor;
include walkers.defense;
include walkers.judge;
include utils.data_generator;
include walkers.orchestrator;

with entry {
    print("🚀 Starting TruthLens AI...\n");
    print("📊 Generating test data...");
    
    # Generate test data
    DataGenerator(num_sources=5, num_articles=10, num_claims=30) spawn root;
    
    print("\n" + "="*80);
    print("🎭 LAUNCHING THE ARENA - ARTICLE 0");
    print("="*80 + "\n");
    
    # Run debate on article 0
    ArenaOrchestrator(article_id="art_0") spawn root;
    
    print("\n" + "="*80);
    print("🎭 LAUNCHING THE ARENA - ARTICLE 2 (CLICKBAIT!)");
    print("="*80 + "\n");
    
    # Run debate on article 2  
    ArenaOrchestrator(article_id="art_2") spawn root;
    
    print("\n✅ Demo complete!");
    print("💡 TIP: Try changing article_id to 'art_1' to see the economy article debate\n");
}