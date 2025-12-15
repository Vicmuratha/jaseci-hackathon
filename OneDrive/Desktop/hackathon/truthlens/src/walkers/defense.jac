"""
TruthLens AI - Defense Agent
This agent argues FOR the article's credibility and provides context
"""

walker DefenseAgent {
    has article_id: str;
    has prosecutor_findings: dict;
    has defense: dict = {};
    
    can analyze with Article entry {
        # Only analyze the target article
        if here.article_id != self.article_id {
            disengage;
        }
        
        # Gather article information
        article_data = {
            "title": here.title,
            "content": here.content,
            "author": here.author,
            "url": here.url,
            "source": None
        };
        
        # Get source information using modern edge traversal
        for source in [->:PublishedBy:->] {
            if isinstance(source, Source) {
                article_data["source"] = {
                    "name": source.name,
                    "credibility": source.credibility_score,
                    "total_articles": source.total_articles
                };
                break;
            }
        }
        
        # Get supporting articles via shared claims
        supporting_articles = [];
        for claim in [->:Contains:->] {
            if isinstance(claim, Claim) {
                supporting_articles.append(claim);
            }
        }
        
        article_data["supporting_evidence_count"] = len(supporting_articles);
        
        # Call defense analysis
        self.defense = self.defend_article(article_data, self.prosecutor_findings);
    }
    
    def defend_article(article_data: dict, prosecution: dict) -> dict {
        # Build the prompt
        prompt = f"""You are a DEFENSE ATTORNEY for this article. The prosecutor has 
made accusations. Your job is to provide context, find strengths, 
and argue for credibility where justified.

Article Information:
- Title: {article_data['title']}
- Content: {article_data['content'][:2000]}... (truncated)
- Source: {article_data['source']['name'] if article_data['source'] else 'Unknown'}
- Supporting Evidence: {article_data['supporting_evidence_count']} related articles

Prosecutor's Accusations:
{prosecution}

DEFEND BY:
1. **Providing Context**: Explain why certain claims may be justified
2. **Finding Strengths**: What does the article do well?
3. **Explaining Nuance**: Is the prosecutor being too harsh?
4. **Citing Supporting Evidence**: Other articles that corroborate claims
5. **Author/Source Credentials**: Positive track record
6. **Addressing Concerns**: Acknowledge valid points but explain why they don't invalidate the article

IMPORTANT: You must be HONEST. If the prosecutor is right, say so. 
But always provide context and explain the full picture.

Return a JSON response with this EXACT structure:
{{
    "defense_score": <0-10 integer, how defensible is this article?>,
    "strengths": [
        "Specific strength 1",
        "Specific strength 2",
        "Specific strength 3"
    ],
    "context_for_concerns": {{
        "prosecutor_concern_1": "why this may be acceptable",
        "prosecutor_concern_2": "context that changes interpretation"
    }},
    "supporting_evidence": [
        "Similar articles that corroborate this",
        "Expert consensus that aligns with claims"
    ],
    "legitimate_criticism_acknowledged": [
        "Where prosecutor is right"
    ],
    "recommendation": "DEFEND_STRONGLY/DEFEND_WITH_CAVEATS/CANNOT_DEFEND",
    "defense_statement": "2-3 sentence summary of why this article deserves consideration despite flaws"
}}

Steel-man the article. Give it the best possible defense while 
remaining honest about genuine problems.""";
        
        # For now, return a mock response
        # TODO: Integrate with actual LLM API (OpenAI, Anthropic, etc.)
        return {
            "defense_score": 6,
            "strengths": [
                "Analysis pending - LLM integration needed",
                "Mock data for demonstration",
                "Replace with actual API call"
            ],
            "context_for_concerns": {},
            "supporting_evidence": [],
            "legitimate_criticism_acknowledged": [],
            "recommendation": "DEFEND_WITH_CAVEATS",
            "defense_statement": "This is a mock defense response. Integrate LLM API for actual analysis."
        };
    }
}