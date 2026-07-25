from app.engine.rule_evaluator import (
    evaluate_automation_rule,
    replace_variables,
    match_keyword,
    MatchType,
    TriggerType,
)

def test_variable_replacement():
    template = "Hey {{user.name}}! Your requested link for post {{post.id}} is ready."
    context = {"user_name": "Sarah", "post_id": "reel_9988"}
    result = replace_variables(template, context)
    assert result == "Hey Sarah! Your requested link for post reel_9988 is ready."

def test_keyword_matching():
    keywords = ["DEMO", "PRICE"]
    assert match_keyword("I want a DEMO please", keywords, MatchType.CONTAINS) is True
    assert match_keyword("What is the PRICE?", keywords, MatchType.CONTAINS) is True
    assert match_keyword("Just saying hello", keywords, MatchType.CONTAINS) is False

def test_rule_evaluator_comment_trigger():
    rule = {
        "id": "rule-101",
        "is_active": True,
        "trigger_type": TriggerType.COMMENT_KEYWORD,
        "keywords": ["FIT"],
        "match_type": MatchType.CONTAINS,
        "response_payload": {
            "text": "Hi {{user.name}}, here is your link: https://idm.link/fit"
        },
    }
    event_data = {
        "event_type": "comment",
        "text": "Please send me FIT guide!",
        "user_name": "Alex",
    }
    evaluated = evaluate_automation_rule(rule, event_data)
    assert evaluated is not None
    assert evaluated["automation_id"] == "rule-101"
    assert "https://idm.link/fit" in evaluated["message_text"]
    assert "Alex" in evaluated["message_text"]
