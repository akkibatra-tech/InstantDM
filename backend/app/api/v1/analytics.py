from fastapi import APIRouter
from typing import Dict, Any, List

router = APIRouter(prefix="/analytics", tags=["Analytics & Growth Engine"])

@router.get("/overview")
async def get_analytics_overview():
    """Retrieve aggregate KPI counters for the active workspace."""
    return {
        "dms_sent": 1420,
        "comments_processed": 1890,
        "reply_rate": 94.2,  # %
        "open_rate": 88.5,   # %
        "conversion_rate": 32.4, # %
        "leads_captured": 412,
        "active_automations": 3,
    }

@router.get("/top-keywords")
async def get_top_keywords():
    """Top performing keyword triggers."""
    return {
        "keywords": [
            {"keyword": "FIT", "triggers_count": 840, "conversion_rate": 36.5},
            {"keyword": "DEMO", "triggers_count": 420, "conversion_rate": 28.1},
            {"keyword": "PRICE", "triggers_count": 160, "conversion_rate": 19.4},
        ]
    }

@router.get("/top-posts")
async def get_top_posts():
    """Top performing Reels and posts."""
    return {
        "posts": [
            {
                "post_id": "reel_998877",
                "caption": "Comment FIT to get my free 30-day workout guide!",
                "comments_count": 840,
                "dms_sent": 840,
                "conversions": 306,
            },
            {
                "post_id": "post_112233",
                "caption": "Drop DEMO below for immediate access to our software.",
                "comments_count": 420,
                "dms_sent": 420,
                "conversions": 118,
            },
        ]
    }

@router.get("/timeseries")
async def get_analytics_timeseries():
    """Daily time-series metrics for chart rendering."""
    return {
        "dates": ["Jul 19", "Jul 20", "Jul 21", "Jul 22", "Jul 23", "Jul 24", "Jul 25"],
        "dms_sent": [120, 180, 240, 310, 290, 350, 420],
        "leads_captured": [30, 45, 62, 85, 78, 92, 110],
    }
