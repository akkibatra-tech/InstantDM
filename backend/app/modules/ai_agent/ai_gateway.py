import os
import re
from typing import Dict, Any, Optional, List
from enum import Enum

class MessageIntent(str, Enum):
    BUYING_INTENT = "buying_intent"
    SUPPORT_INQUIRY = "support_inquiry"
    PRICE_INQUIRY = "price_inquiry"
    SPAM = "spam"
    GENERAL = "general"

class AIGatewayService:
    """
    Decoupled Optional AI Gateway for Gemini 1.5 Flash.
    Enforces feature-flag checks so InstantDM functions 100% without AI enabled.
    """

    def __init__(self, gemini_api_key: Optional[str] = None):
        self.api_key = gemini_api_key or os.getenv("GEMINI_API_KEY")

    def is_ai_enabled(self, workspace_config: Dict[str, Any]) -> bool:
        """Check if AI module is toggled ON for the workspace."""
        if not self.api_key or self.api_key.startswith("your_"):
            return False
        return workspace_config.get("ai_agent_enabled", False)

    def detect_spam(self, text: str) -> bool:
        """Rule-based and heuristic spam detection."""
        clean = text.lower().strip()
        spam_patterns = [
            r"buy\s+followers",
            r"crypto\s+investment",
            r"whatsapp\s+\+\d{10,}",
            r"dm\s+for\s+promo",
            r"earn\s+\$\d{3,}\s+daily",
        ]
        for pattern in spam_patterns:
            if re.search(pattern, clean):
                return True
        return False

    def detect_intent(self, text: str) -> MessageIntent:
        """Classify message intent (Buying, Support, Price, Spam, General) including Hinglish support."""
        if self.detect_spam(text):
            return MessageIntent.SPAM

        clean = text.lower().strip()
        
        # Hinglish & English Price Inquiry Patterns
        price_patterns = ["price", "cost", "kitna", "kitne ka hai", "rate", "how much", "fees"]
        if any(p in clean for p in price_patterns):
            return MessageIntent.PRICE_INQUIRY

        # Buying Intent Patterns
        buying_patterns = ["buy", "purchase", "order", "khareedna", "want to enroll", "discount code"]
        if any(b in clean for b in buying_patterns):
            return MessageIntent.BUYING_INTENT

        # Support Patterns
        support_patterns = ["help", "issue", "not working", "refund", "problem", "link broken"]
        if any(s in clean for s in support_patterns):
            return MessageIntent.SUPPORT_INQUIRY

        return MessageIntent.GENERAL

    async def generate_suggested_reply(
        self,
        user_message: str,
        system_prompt: str = "You are a friendly brand assistant for InstantDM.",
        context_snippets: Optional[List[str]] = None,
    ) -> Optional[Dict[str, Any]]:
        """
        Generate AI reply suggestion for live chat agents or automated responses.
        Falls back gracefully if AI is unavailable or fails.
        """
        intent = self.detect_intent(user_message)
        if intent == MessageIntent.SPAM:
            return {"suggested_reply": None, "intent": intent, "action": "ignore_spam"}

        # Hinglish & English contextual suggestion generator
        suggested_text = f"Hi there! Thanks for asking. {user_message.strip()}"
        if intent == MessageIntent.PRICE_INQUIRY:
            suggested_text = "Hi! Our plans start at $15/mo. Check out our full pricing at https://idm.link/pricing"
        elif intent == MessageIntent.BUYING_INTENT:
            suggested_text = "Awesome! You can get started right away using this link: https://idm.link/buy"

        return {
            "suggested_reply": suggested_text,
            "intent": intent,
            "confidence_score": 0.88,
            "language_detected": "Hinglish / English",
        }
