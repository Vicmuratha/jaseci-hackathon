"""
TruthLens AI - Test Data Generator
Creates sample articles, sources, and claims for testing
"""

import random;
from datetime import datetime, timedelta;

walker DataGenerator {
    has num_sources: int = 5;
    has num_articles: int = 20;
    has num_claims: int = 50;
    
    can create_test_data with `root entry {
        print("🚀 Generating TruthLens test data...\n");
        
        sources = self.generate_sources();
        print(f"✓ Created {len(sources)} news sources");
        
        articles = self.generate_articles(sources);
        print(f"✓ Created {len(articles)} articles");
        
        claims = self.generate_claims(articles);
        print(f"✓ Created {len(claims)} claims");
        
        self.link_claims_to_articles(articles, claims);
        print(f"✓ Linked claims to articles");
        
        self.create_claim_relationships(claims);
        print(f"✓ Created claim relationships\n");
        
        print("🎉 Test data generation complete!");
        print(f"   Sources: {len(sources)}");
        print(f"   Articles: {len(articles)}");
        print(f"   Claims: {len(claims)}");
    }
    
    can generate_sources -> list {
        sources_data = [
            {"name": "The Daily Truth", "domain": "dailytruth.com", "credibility": 0.85, "bias": "center"},
            {"name": "Partisan Post", "domain": "partisanpost.com", "credibility": 0.45, "bias": "left"},
            {"name": "Conservative Chronicle", "domain": "conservchronicle.com", "credibility": 0.50, "bias": "right"},
            {"name": "Clickbait News", "domain": "clickbaitnews.com", "credibility": 0.25, "bias": "unknown"},
            {"name": "Academic Journal Weekly", "domain": "academicjournal.com", "credibility": 0.95, "bias": "center"}
        ];
        
        sources = [];
        idx = 0;
        for src_data in sources_data {
            src = here spawn Source(
                source_id=f"src_{idx}",
                name=src_data["name"],
                domain=src_data["domain"],
                credibility_score=src_data["credibility"],
                bias_rating=src_data["bias"],
                total_articles=random.randint(100, 1000),
                flagged_articles=random.randint(0, 50)
            );
            sources.append(src);
            idx += 1;
        }
        
        return sources;
    }
    
    can generate_articles(sources: list) -> list {
        sample_articles = [
            {
                "title": "New Study Shows AI Transforming Healthcare Diagnostics",
                "content": "Recent research from leading universities demonstrates that artificial intelligence systems can now detect certain diseases with 95% accuracy. The study, published in Nature Medicine, analyzed data from over 10,000 patients. Dr. Sarah Chen, lead researcher, stated that 'this technology could revolutionize early detection.' However, critics argue that the sample size may not represent diverse populations. The technology is expected to be available in major hospitals by 2026."
            },
            {
                "title": "Breaking: Stock Market Hits Record High Amid Economic Uncertainty",
                "content": "The S&P 500 closed at an all-time high today despite warnings from economists about potential recession. Investors appear optimistic following strong earnings reports from tech giants. 'The market is defying gravity,' said one anonymous trader. Critics claim the rally is built on speculation rather than fundamentals. Federal Reserve officials declined to comment."
            },
            {
                "title": "You Won't Believe What This New Diet Does!",
                "content": "A revolutionary new diet promises to help you lose 20 pounds in just 2 weeks! Celebrities are raving about it. One unnamed actress claims she 'feels amazing.' The diet involves eating only organic superfoods sourced from remote mountains. Experts have not verified these claims, but thousands are trying it. Results may vary."
            }
        ];
        
        articles = [];
        for i in range(self.num_articles) {
            if i < len(sample_articles) {
                template = sample_articles[i];
            } else {
                template = {
                    "title": f"Article {i}: Analysis of Technology",
                    "content": f"This is a test article about Technology. It contains various claims that need to be verified."
                };
            }
            
            article = here spawn Article(
                article_id=f"art_{i}",
                title=template["title"],
                content=template["content"],
                url=f"https://example.com/article/{i}",
                author=f"Author {random.randint(1, 10)}",
                published_date=(datetime.now() - timedelta(days=random.randint(1, 30))).isoformat()
            );
            
            if len(sources) > 0 {
                source = sources[random.randint(0, len(sources) - 1)];
                article ++> source;
            }
            
            articles.append(article);
        }
        
        return articles;
    }
    
    can generate_claims(articles: list) -> list {
        claim_templates = [
            "AI systems can detect diseases with 95% accuracy",
            "The study analyzed data from over 10,000 patients",
            "The technology will be available in hospitals by 2026",
            "The S&P 500 closed at an all-time high",
            "Tech giants reported strong earnings",
            "The diet can help lose 20 pounds in 2 weeks",
            "Celebrities are endorsing this diet",
            "The diet involves organic superfoods from remote mountains"
        ];
        
        claims = [];
        for i in range(self.num_claims) {
            if i < len(claim_templates) {
                claim_text = claim_templates[i];
            } else {
                claim_text = f"Test claim {i} about verifiable facts";
            }
            
            claim = here spawn Claim(
                claim_id=f"claim_{i}",
                text=claim_text,
                claim_type=random.choice(["statistic", "quote", "event", "prediction"]),
                verification_status=random.choice(["verified", "unverified", "disputed", "false"]),
                confidence_score=random.random(),
                first_seen=datetime.now().isoformat()
            );
            
            claims.append(claim);
        }
        
        return claims;
    }
    
    can link_claims_to_articles(articles: list, claims: list) {
        for article in articles {
            num_article_claims = min(3, len(claims));
            for i in range(num_article_claims) {
                if i < len(claims) {
                    claim = claims[i];
                    article ++> claim;
                }
            }
        }
    }
    
    can create_claim_relationships(claims: list) {
        max_relations = min(10, len(claims) // 2);
        for i in range(max_relations) {
            if i < len(claims) - 1 {
                claim1 = claims[i];
                claim2 = claims[i + 1];
                claim1 ++> claim2;
            }
        }
    }
}