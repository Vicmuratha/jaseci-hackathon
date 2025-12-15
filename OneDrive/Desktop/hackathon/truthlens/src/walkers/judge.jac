"""
TruthLens AI - Judge Agent
This agent weighs prosecution and defense arguments to deliver final verdict
"""

walker JudgeAgent {
    has article_id: str;
    has prosecutor_findings: dict;
    has defense_arguments: dict;
    has verdict: dict = {};
    
    can analyze with Article entry {
        # Only analyze the target article
        if here.article_id != self.article_id {
            disengage;
        }
        
        # Gather article and source information
        article_data = {
            "title": here.title,
            "url": here.url,
            "author": here.author,
            "source_credibility": 0.5,
            "source_name": "Unknown"
        };
        
        # Get source information using modern edge traversal
        for source in [->:PublishedBy:->] {
            if isinstance(source, Source) {
                article_data["source_credibility"] = source.credibility_score;
                article_data["source_name"] = source.name;
                break;
            }
        }
        
        # Get claim statistics
        claims = [];
        verified_claims = [];
        disputed_claims = [];
        false_claims = [];
        
        for claim in [->:Contains:->] {
            if isinstance(claim, Claim) {
                claims.append(claim);
                if claim.verification_status == "verified" {
                    verified_claims.append(claim);
                } elif claim.verification_status == "disputed" {
                    disputed_claims.append(claim);
                } elif claim.verification_status == "false" {
                    false_claims.append(claim);
                }
            }
        }
        
        article_data["claim_stats"] = {
            "total": len(claims),
            "verified": len(verified_claims),
            "disputed": len(disputed_claims),
            "false": len(false_claims)
        };
        
        # Call judge analysis
        self.verdict = self.deliver_verdict(
            article_data,
            self.prosecutor_findings,
            self.defense_arguments
        );
        
        # Update article with verdict
        here.credibility_score = self.verdict["final_score"] / 100.0;
        here.flags = self.verdict["flags"];
        here.analysis_complete = True;
    }
    
    def deliver_verdict(
        article_data: dict,
        prosecution: dict,
        defense: dict
    ) -> dict {
        # Build the prompt
        prompt = f"""You are an IMPARTIAL JUDGE presiding over a credibility trial. 
You've heard from the prosecutor and defense. Now deliver your verdict.

Article: {article_data['title']}
Source: {article_data.get('source_name', 'Unknown')}
Source Credibility History: {article_data.get('source_credibility', 0.5)}
Claim Statistics: {article_data['claim_stats']}

PROSECUTOR'S CASE:
{prosecution}

DEFENSE'S CASE:
{defense}

JUDGMENT CRITERIA (weighted):
1. Source Reputation (20%): Historical accuracy of this source
2. Claim Verification (30%): How many claims are verified vs disputed
3. Logical Consistency (20%): Does the article make sense internally?
4. Transparency (15%): Are sources cited? Is bias disclosed?
5. Correction History (15%): Does source fix errors promptly?

ANALYZE:
- Where is the prosecutor right? Where too harsh?
- Where is the defense right? Where too generous?
- What does the evidence actually show?
- What should a reasonable person believe?

Return a JSON response with this EXACT structure:
{{
    "final_score": <0-100 integer>,
    "verdict": "CREDIBLE/QUESTIONABLE/DISPUTED/FALSE",
    "confidence": <0-100 integer, how confident in this verdict>,
    "reasoning_chain": [
        "Step 1: Evaluated source reputation...",
        "Step 2: Analyzed claim verification...",
        "Step 3: Weighed prosecution and defense...",
        "Step 4: Considered supporting evidence...",
        "Conclusion: Based on the above..."
    ],
    "prosecutor_points_accepted": [
        "Valid concern from prosecutor"
    ],
    "defense_points_accepted": [
        "Valid defense argument"
    ],
    "flags": [
        "Issue 1 that users should know",
        "Issue 2 that users should know"
    ],
    "recommendation_to_reader": "What should someone do with this article?",
    "verdict_statement": "2-3 sentence official verdict explaining the score and what it means"
}}

Judge fairly. Be specific. Explain your reasoning clearly.""";
        
        # For now, return a mock response
        # TODO: Integrate with actual LLM API (OpenAI, Anthropic, etc.)
        return {
            "final_score": 65,
            "verdict": "QUESTIONABLE",
            "confidence": 70,
            "reasoning_chain": [
                "Analysis pending - LLM integration needed",
                "Mock data for demonstration",
                "Replace with actual API call"
            ],
            "prosecutor_points_accepted": ["Pending analysis"],
            "defense_points_accepted": ["Pending analysis"],
            "flags": ["Mock verdict - integrate LLM for actual analysis"],
            "recommendation_to_reader": "This is a mock verdict. Integrate LLM API for actual analysis.",
            "verdict_statement": "Mock verdict pending LLM integration."
        };
    }
}