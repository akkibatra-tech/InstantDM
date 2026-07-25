import re
from typing import Dict, Any, List, Optional
from enum import Enum

class TriggerType(str, Enum):
    COMMENT_KEYWORD = "comment_keyword"
    ANY_COMMENT = "any_comment"
    STORY_REPLY = "story_reply"
    STORY_MENTION = "story_mention"
    DM_KEYWORD = "dm_keyword"
    WELCOME_MESSAGE = "welcome_message"

class MatchType(str, Enum):
    EXACT = "exact"
    CONTAINS = "contains"
    REGEX = "regex"

def replace_variables(template_text: str, context: Dict[str, Any]) -> str:
    """Interpolate dynamic variables like {{user.name}}, {{user.username}}, {{post.id}}."""
    result = template_text
    variable_map = {
        "user.name": context.get("user_name", "there"),
        "user.username": context.get("user_username", "friend"),
        "post.id": context.get("post_id", ""),
    }
    for var_key, var_val in variable_map.items():
        pattern_str = r"\{\{\s*" + re.escape(var_key) + r"\s*\}\}"
        pattern = re.compile(pattern_str, re.IGNORECASE)
        result = pattern.sub(str(var_val), result)
    return result

def match_keyword(input_text: str, keywords: List[str], match_type: MatchType = MatchType.CONTAINS) -> bool:
    """Evaluate if input text matches rule keywords."""
    clean_input = input_text.strip().lower()
    for kw in keywords:
        clean_kw = kw.strip().lower()
        if match_type == MatchType.EXACT and clean_input == clean_kw:
            return True
        elif match_type == MatchType.CONTAINS and clean_kw in clean_input:
            return True
        elif match_type == MatchType.REGEX and re.search(clean_kw, clean_input):
            return True
    return False

def evaluate_automation_rule(rule: Dict[str, Any], event_data: Dict[str, Any]) -> Optional[Dict[str, Any]]:
    """
    Extensible rule evaluator for modular monolith automation engine.
    Supports comment keywords, story mentions, DM triggers, variables, and conditions.
    """
    if not rule.get("is_active", True):
        return None

    trigger_type = rule.get("trigger_type")
    input_text = event_data.get("text", "")
    event_type = event_data.get("event_type")

    # 1. Trigger Type Matching
    matched = False
    if trigger_type == TriggerType.ANY_COMMENT and event_type == "comment":
        matched = True
    elif trigger_type == TriggerType.STORY_MENTION and event_type == "story_mention":
        matched = True
    elif trigger_type in [TriggerType.COMMENT_KEYWORD, TriggerType.DM_KEYWORD]:
        keywords = rule.get("keywords", [])
        match_type = MatchType(rule.get("match_type", "contains"))
        matched = match_keyword(input_text, keywords, match_type)

    if not matched:
        return None

    # 2. Condition Evaluation (e.g. Has Tag, Within Hours)
    conditions = rule.get("conditions", [])
    for cond in conditions:
        field = cond.get("field")
        val = cond.get("value")
        if field == "user_tag" and val not in event_data.get("user_tags", []):
            return None  # Condition failed

    # 3. Payload Assembly & Variable Interpolation
    response_payload = rule.get("response_payload", {})
    raw_message = response_payload.get("text") or rule.get("response_text") or "Thanks for reaching out!"
    final_message = replace_variables(raw_message, event_data)

    return {
        "automation_id": rule.get("id"),
        "action": "send_dm",
        "delay_seconds": rule.get("delay_seconds", 0),
        "message_text": final_message,
        "buttons": response_payload.get("buttons", []),
        "quick_replies": response_payload.get("quick_replies", []),
    }
