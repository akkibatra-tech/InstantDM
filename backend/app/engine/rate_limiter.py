import time
import os
import redis.asyncio as aioredis

REDIS_URL = os.getenv("REDIS_URL", "redis://localhost:6379/0")

class RedisRateLimiter:
    """Redis Sliding-Window Rate Limiter for Meta Graph API compliance."""

    def __init__(self, redis_url: str = REDIS_URL):
        self.redis_url = redis_url

    async def is_allowed(self, page_id: str, max_requests: int = 150, window_seconds: int = 60) -> bool:
        """
        Enforce max dispatches per window per Instagram Page to prevent Meta spam blocks.
        """
        client = aioredis.from_url(self.redis_url)
        try:
            key = f"ratelimit:ig_page:{page_id}"
            now = time.time()
            clear_before = now - window_seconds

            async with client.pipeline(transaction=True) as pipe:
                pipe.zremrangebyscore(key, 0, clear_before)
                pipe.zcard(key)
                pipe.zadd(key, {str(now): now})
                pipe.expire(key, window_seconds + 1)
                results = await pipe.execute()

            request_count = results[1]
            return request_count < max_requests
        finally:
            await client.aclose()
