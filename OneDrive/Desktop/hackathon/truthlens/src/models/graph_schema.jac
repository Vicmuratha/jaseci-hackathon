"""
TruthLens AI - OSP Graph Schema
Complete node and edge definitions for the misinformation detection system
"""

# ============================================
# NODE DEFINITIONS
# ============================================

node User {
    has user_id: str;
    has username: str;
    has created_at: str;
    has interests: list[str] = [];
    has reading_history: list[str] = [];
    has trust_threshold: float = 0.6;
}

node Topic {
    has topic_id: str;
    has name: str;
    has keywords: list[str] = [];
    has popularity_score: float = 0.0;
    has article_count: int = 0;
}

node Source {
    has source_id: str;
    has name: str;
    has domain: str;
    has credibility_score: float = 0.5;
    has bias_rating: str = "unknown";
    has fact_check_history: list[dict] = [];
    has correction_speed_days: float = 0.0;
    has total_articles: int = 0;
    has flagged_articles: int = 0;
}

node Article {
    has article_id: str;
    has title: str;
    has content: str;
    has url: str;
    has published_date: str;
    has summary: str = "";
    has author: str = "Unknown";
    has credibility_score: float = 0.5;
    has analysis_complete: bool = False;
    has flags: list[str] = [];
    has view_count: int = 0;
}

node Claim {
    has claim_id: str;
    has text: str;
    has claim_type: str;
    has first_seen: str;
    has verification_status: str = "unverified";
    has confidence_score: float = 0.0;
    has evidence_count: int = 0;
}

node DebateRecord {
    has debate_id: str;
    has article_id: str;
    has timestamp: str;
    has prosecutor_argument: str;
    has defense_argument: str;
    has investigator_findings: str;
    has judge_verdict: str;
    has final_score: float;
    has reasoning: str;
}