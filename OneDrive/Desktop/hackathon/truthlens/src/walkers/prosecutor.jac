"""
TruthLens AI - Arena Orchestrator
Coordinates the AI debate between Prosecutor, Defense, and Judge
"""

walker ArenaOrchestrator {
    has article_id: str;
    has debate_record: dict = {};
    
    can run_debate with `root entry {
        print(f"\n⚖️  STARTING CREDIBILITY TRIAL FOR ARTICLE: {self.article_id}\n");
        
        # Find the article using modern Jac traversal
        article_node = None;
        for node in [-->](`?Article) {
            if node.article_id == self.article_id {
                article_node = node;
                break;
            }
        }
        
        if not article_node {
            print("❌ Article not found!");
            return;
        }
        
        print("=" * 80);
        print("🔴 PROSECUTION PHASE");
        print("=" * 80);
        
        # Run prosecutor
        prosecutor = spawn ProsecutorAgent(article_id=self.article_id) spawn here;
        article_node spawn prosecutor;
        
        print(f"\nProsecution Findings:");
        print(f"  Suspicion Score: {prosecutor.findings.get('suspicion_score', 'N/A')}/10");
        print(f"  Recommendation: {prosecutor.findings.get('recommendation', 'N/A')}");
        print(f"\n  Statement: {prosecutor.findings.get('prosecution_statement', 'N/A')}");
        
        if prosecutor.findings.get('primary_concerns') {
            print(f"\n  Primary Concerns:");
            for concern in prosecutor.findings['primary_concerns'] {
                print(f"    - {concern}");
            }
        }
        
        print("\n" + "=" * 80);
        print("🔵 DEFENSE PHASE");
        print("=" * 80);
        
        # Run defense
        defense = spawn DefenseAgent(
            article_id=self.article_id,
            prosecutor_findings=prosecutor.findings
        ) spawn here;
        article_node spawn defense;
        
        print(f"\nDefense Arguments:");
        print(f"  Defense Score: {defense.defense.get('defense_score', 'N/A')}/10");
        print(f"  Recommendation: {defense.defense.get('recommendation', 'N/A')}");
        print(f"\n  Statement: {defense.defense.get('defense_statement', 'N/A')}");
        
        if defense.defense.get('strengths') {
            print(f"\n  Strengths Identified:");
            for strength in defense.defense['strengths'] {
                print(f"    + {strength}");
            }
        }
        
        print("\n" + "=" * 80);
        print("⚖️  JUDGMENT PHASE");
        print("=" * 80);
        
        # Run judge
        judge = spawn JudgeAgent(
            article_id=self.article_id,
            prosecutor_findings=prosecutor.findings,
            defense_arguments=defense.defense
        ) spawn here;
        article_node spawn judge;
        
        print(f"\n⚖️  FINAL VERDICT:");
        print(f"  Score: {judge.verdict.get('final_score', 'N/A')}/100");
        print(f"  Verdict: {judge.verdict.get('verdict', 'N/A')}");
        print(f"  Confidence: {judge.verdict.get('confidence', 'N/A')}%");
        print(f"\n  {judge.verdict.get('verdict_statement', 'N/A')}");
        
        if judge.verdict.get('flags') {
            print(f"\n  ⚠️  Flags for Readers:");
            for flag in judge.verdict['flags'] {
                print(f"    - {flag}");
            }
        }
        
        if judge.verdict.get('reasoning_chain') {
            print(f"\n  📋 Reasoning Chain:");
            for step in judge.verdict['reasoning_chain'] {
                print(f"    {step}");
            }
        }
        
        print("\n" + "=" * 80);
        print("✅ TRIAL COMPLETE\n");
        
        # Store debate record with simple timestamp
        timestamp = "2024-11-25T00:00:00";
        
        self.debate_record = {
            "article_id": self.article_id,
            "prosecution": prosecutor.findings,
            "defense": defense.defense,
            "verdict": judge.verdict,
            "timestamp": timestamp
        };
        
        # Create debate record node
        debate_id = f"debate_{self.article_id}_1234567890";
        debate_node = DebateRecord(
            debate_id=debate_id,
            article_id=self.article_id,
            timestamp=timestamp,
            prosecutor_argument=prosecutor.findings.get('prosecution_statement', ''),
            defense_argument=defense.defense.get('defense_statement', ''),
            investigator_findings="Not implemented yet",
            judge_verdict=judge.verdict.get('verdict_statement', ''),
            final_score=judge.verdict.get('final_score', 0),
            reasoning=str(judge.verdict.get('reasoning_chain', []))
        ) spawn here;
        
        here ++> debate_node;
        article_node ++> debate_node;
    }
}